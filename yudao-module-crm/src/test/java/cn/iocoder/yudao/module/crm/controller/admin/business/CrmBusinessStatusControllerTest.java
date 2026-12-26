package cn.iocoder.yudao.module.crm.controller.admin.business;

import cn.iocoder.yudao.framework.security.core.LoginUser;
import cn.iocoder.yudao.framework.security.core.util.SecurityFrameworkUtils;
import cn.iocoder.yudao.framework.test.core.ut.BaseMockitoUnitTest;
import cn.iocoder.yudao.module.crm.controller.admin.business.vo.status.CrmBusinessStatusRespVO;
import cn.iocoder.yudao.module.crm.dal.dataobject.business.CrmBusinessStatusTypeDO;
import cn.iocoder.yudao.module.crm.service.business.CrmBusinessStatusService;
import cn.iocoder.yudao.module.system.api.user.AdminUserApi;
import cn.iocoder.yudao.module.system.api.user.dto.AdminUserRespDTO;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.security.core.context.SecurityContextHolder;

import java.util.ArrayList;
import java.util.List;

import static cn.iocoder.yudao.framework.common.util.collection.CollectionUtils.convertList;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

/**
 * {@link CrmBusinessStatusController} 的单元测试类
 *
 * @author 芋道源码
 */
public class CrmBusinessStatusControllerTest extends BaseMockitoUnitTest {

    @InjectMocks
    private CrmBusinessStatusController controller;

    @Mock
    private CrmBusinessStatusService businessStatusService;
    @Mock
    private AdminUserApi adminUserApi;

    @AfterEach
    public void tearDown() {
        SecurityContextHolder.clearContext();
    }

    @Test
    public void testGetBusinessStatusTypeSimpleList_filterByLoginUserDept() {
        // mock 数据：未跨租户访问，按登录用户的部门过滤
        SecurityFrameworkUtils.setLoginUser(new LoginUser().setId(1L).setTenantId(1L), new MockHttpServletRequest());
        when(adminUserApi.getUser(1L)).thenReturn(new AdminUserRespDTO().setId(1L).setDeptId(100L));
        when(businessStatusService.getBusinessStatusTypeList()).thenReturn(mockStatusTypes());

        // 调用
        List<CrmBusinessStatusRespVO> result = controller.getBusinessStatusTypeSimpleList().getCheckedData();
        // 断言：保留本部门、不限部门的状态组
        assertEquals(List.of(1L, 3L), convertList(result, CrmBusinessStatusRespVO::getId));
    }

    @Test
    public void testGetBusinessStatusTypeSimpleList_visitOtherTenant() {
        // mock 数据：跨租户访问时，登录用户不在被访问租户中，查不到用户
        SecurityFrameworkUtils.setLoginUser(new LoginUser().setId(1L).setTenantId(1L).setVisitTenantId(121L),
                new MockHttpServletRequest());
        when(businessStatusService.getBusinessStatusTypeList()).thenReturn(mockStatusTypes());

        // 调用
        List<CrmBusinessStatusRespVO> result = controller.getBusinessStatusTypeSimpleList().getCheckedData();
        // 断言：与数据权限插件保持一致，不按部门过滤，也不查询登录用户
        assertEquals(List.of(1L, 2L, 3L), convertList(result, CrmBusinessStatusRespVO::getId));
        verifyNoInteractions(adminUserApi);
    }

    private static List<CrmBusinessStatusTypeDO> mockStatusTypes() {
        return new ArrayList<>(List.of(
                new CrmBusinessStatusTypeDO().setId(1L).setName("本部门").setDeptIds(List.of(100L)),
                new CrmBusinessStatusTypeDO().setId(2L).setName("其他部门").setDeptIds(List.of(200L)),
                new CrmBusinessStatusTypeDO().setId(3L).setName("不限部门")));
    }

}
