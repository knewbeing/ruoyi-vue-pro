package cn.iocoder.yudao.module.iot.gateway.protocol.http;

import cn.hutool.core.util.ReflectUtil;
import cn.hutool.extra.spring.SpringUtil;
import cn.iocoder.yudao.module.iot.core.biz.IotDeviceCommonApi;
import cn.iocoder.yudao.module.iot.core.messagebus.core.IotMessageBus;
import cn.iocoder.yudao.module.iot.gateway.config.IotGatewayProperties;
import cn.iocoder.yudao.module.iot.gateway.service.auth.IotDeviceTokenService;
import cn.iocoder.yudao.module.iot.gateway.service.device.message.IotDeviceMessageService;
import io.vertx.core.http.HttpServer;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.MockedStatic;

import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.ServerSocket;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;

import static org.junit.jupiter.api.Assertions.*;
import static org.junit.jupiter.api.Assumptions.assumeTrue;
import static org.mockito.Mockito.*;

class IotHttpProtocolTest {

    private MockedStatic<SpringUtil> springUtil;
    private IotMessageBus messageBus;
    private IotHttpProtocol protocol;

    @BeforeEach
    void setUp() {
        messageBus = mock(IotMessageBus.class);
        IotDeviceTokenService tokenService = mock(IotDeviceTokenService.class);
        IotDeviceCommonApi deviceApi = mock(IotDeviceCommonApi.class);
        IotDeviceMessageService messageService = mock(IotDeviceMessageService.class);
        springUtil = mockStatic(SpringUtil.class);
        springUtil.when(() -> SpringUtil.getBean(IotDeviceTokenService.class)).thenReturn(tokenService);
        springUtil.when(() -> SpringUtil.getBean(IotDeviceCommonApi.class)).thenReturn(deviceApi);
        springUtil.when(() -> SpringUtil.getBean(IotDeviceMessageService.class)).thenReturn(messageService);
        springUtil.when(() -> SpringUtil.getBean(IotGatewayProperties.class)).thenReturn(new IotGatewayProperties());
        springUtil.when(() -> SpringUtil.getBean(IotMessageBus.class)).thenReturn(messageBus);
    }

    @AfterEach
    void tearDown() {
        if (protocol != null) {
            protocol.stop();
        }
        springUtil.close();
    }

    @Test
    void startsOnConfiguredAddress() throws Exception {
        protocol = createProtocol(0, "127.0.0.1");
        protocol.start();

        assertTrue(protocol.isRunning());
        HttpServer server = assertInstanceOf(HttpServer.class, ReflectUtil.getFieldValue(protocol, "httpServer"));
        HttpRequest request = HttpRequest.newBuilder(URI.create("http://127.0.0.1:" + server.actualPort() + "/missing"))
                .GET().build();
        assertEquals(404, HttpClient.newHttpClient().send(request, HttpResponse.BodyHandlers.discarding()).statusCode());
    }

    @Test
    void occupiedPortFailsWithoutRegisteringSubscriber() throws Exception {
        try (ServerSocket socket = new ServerSocket(0, 1, InetAddress.getByName("127.0.0.1"))) {
            protocol = createProtocol(socket.getLocalPort(), "127.0.0.1");

            assertThrows(RuntimeException.class, protocol::start);
            assertFalse(protocol.isRunning());
            verify(messageBus, never()).register(any());
        }
    }

    @Test
    void blankAddressIsRejected() {
        protocol = createProtocol(0, " ");
        assertThrows(IllegalArgumentException.class, protocol::start);
        assertFalse(protocol.isRunning());
    }

    @Test
    void cannotBindAddressNotPresentOnHost() throws Exception {
        String address = "203.0.113.254";
        assumeTrue(NetworkInterface.getByInetAddress(InetAddress.getByName(address)) == null);
        protocol = createProtocol(0, address);
        assertThrows(RuntimeException.class, protocol::start);
        assertFalse(protocol.isRunning());
    }

    private static IotHttpProtocol createProtocol(int port, String host) {
        IotHttpConfig http = new IotHttpConfig().setHost(host);
        return new IotHttpProtocol(new IotGatewayProperties.ProtocolProperties()
                .setId("http-test").setPort(port).setHttp(http));
    }

}
