/**
 * EMQX 协议实现包
 * <p>
 * 网关作为 MQTT Client 连接 EMQX Broker 收发设备消息，并提供 HTTP Hook 给 EMQX 回调认证、ACL 和客户端事件
 * <p>
 * 设备通过 MQTT 协议连接 EMQX Broker，相关测试复用 mqtt 包下的单测。
 */
package cn.iocoder.yudao.module.iot.gateway.protocol.emqx;
