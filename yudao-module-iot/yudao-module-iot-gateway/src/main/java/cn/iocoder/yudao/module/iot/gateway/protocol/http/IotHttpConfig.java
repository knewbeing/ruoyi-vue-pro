package cn.iocoder.yudao.module.iot.gateway.protocol.http;

import lombok.Data;

/**
 * IoT HTTP 协议配置
 *
 * @author 芋道源码
 */
@Data
public class IotHttpConfig {

    /**
     * 监听地址，未配置时使用 Vert.x 默认地址。
     */
    private String host;

}
