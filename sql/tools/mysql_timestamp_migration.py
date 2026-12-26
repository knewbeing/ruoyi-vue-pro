"""Generate MySQL 2038 migration SQL from a single database's schema-only dump."""

import argparse
import re
import sys


TABLE = re.compile(r'^CREATE TABLE(?: IF NOT EXISTS)? (`(?:[^`]|``)+`) \($', re.IGNORECASE)
TIMESTAMP = re.compile(r'^(\s+`(?:[^`]|``)+`\s+)timestamp(?=[(\s,]|$)', re.IGNORECASE)


def generate(source, time_zone):
    statements = []
    table = None
    columns = []
    total = 0
    seen = set()
    for line in source:
        line = line.rstrip('\r\n')
        match = TABLE.fullmatch(line)
        if match:
            table = match[1]
            if table in seen:
                raise ValueError(f'duplicate table in dump: {table}')
            seen.add(table)
        elif re.match(r'^(?:CREATE\s+TABLE|USE)\b', line, re.IGNORECASE):
            raise ValueError('expected an unqualified single-database mysqldump --no-data')
        elif table and line.startswith(')'):
            if columns:
                statements.append(f'ALTER TABLE {table}\n' + ',\n'.join(columns) + ';')
                total += len(columns)
                columns = []
            table = None
        elif table and TIMESTAMP.match(line):
            definition = TIMESTAMP.sub(r'\1datetime', line, count=1).strip().removesuffix(',')
            columns.append(f'  MODIFY COLUMN {definition}')
    if table or not seen:
        raise ValueError('dump contains no complete CREATE TABLE definitions')
    if statements:
        statements.insert(0, f"SET SESSION time_zone = '{time_zone}';")
    return statements, total


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--time-zone', required=True, help='existing MySQL session zone (SYSTEM or an offset)')
    args = parser.parse_args()
    if not re.fullmatch(r'SYSTEM|[+-](?:0\d|1[0-4]):[0-5]\d', args.time_zone):
        parser.error('time zone must be SYSTEM or an offset such as +00:00')
    try:
        statements, total = generate(sys.stdin, args.time_zone)
    except ValueError as error:
        parser.error(str(error))
    print(f'{total} TIMESTAMP columns in {max(0, len(statements) - 1)} tables', file=sys.stderr)
    if statements:
        print('\n'.join(statements))


if __name__ == '__main__':
    main()
