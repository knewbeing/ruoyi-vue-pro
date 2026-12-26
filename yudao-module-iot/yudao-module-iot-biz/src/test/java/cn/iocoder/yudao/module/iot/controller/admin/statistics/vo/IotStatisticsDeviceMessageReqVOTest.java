package cn.iocoder.yudao.module.iot.controller.admin.statistics.vo;

import jakarta.validation.Validation;
import jakarta.validation.Validator;
import org.junit.jupiter.api.Test;

import java.time.LocalDateTime;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class IotStatisticsDeviceMessageReqVOTest {

    private final Validator validator = Validation.buildDefaultValidatorFactory().getValidator();

    @Test
    void requiresDateRange() {
        IotStatisticsDeviceMessageReqVO request = new IotStatisticsDeviceMessageReqVO().setInterval(1);
        assertEquals(1, validator.validate(request).size());

        request.setTimes(new LocalDateTime[]{LocalDateTime.now(), LocalDateTime.now()});
        assertTrue(validator.validate(request).isEmpty());
    }

}
