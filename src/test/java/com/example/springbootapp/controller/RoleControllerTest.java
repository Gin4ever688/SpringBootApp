package com.example.springbootapp.controller;

import com.example.springbootapp.common.Result;
import com.example.springbootapp.dto.req.RoleCreateReq;
import com.example.springbootapp.entity.SystemRole;
import com.example.springbootapp.mapper.PermissionMapper;
import com.example.springbootapp.mapper.SystemRolePermissionMapper;
import com.example.springbootapp.service.SystemRoleService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class RoleControllerTest {

    @Mock
    private SystemRoleService roleService;
    @Mock
    private SystemRolePermissionMapper rolePermissionMapper;
    @Mock
    private PermissionMapper permissionMapper;

    private RoleController roleController;

    @BeforeEach
    void setUp() {
        roleController = new RoleController(roleService, rolePermissionMapper, permissionMapper);
    }

    @Test
    void getById_existing_shouldReturnRole() {
        SystemRole role = new SystemRole();
        role.setId(1);
        role.setName("admin");
        when(roleService.getById(1)).thenReturn(role);
        when(rolePermissionMapper.selectList(any())).thenReturn(List.of());

        Result<SystemRole> result = roleController.getById(1);

        assertEquals(200, result.getCode());
        assertEquals("admin", result.getData().getName());
    }

    @Test
    void getById_notFound_shouldReturn404() {
        when(roleService.getById(999)).thenReturn(null);

        Result<SystemRole> result = roleController.getById(999);

        assertEquals(404, result.getCode());
    }

    @Test
    void create_shouldReturnRole() {
        RoleCreateReq req = new RoleCreateReq();
        req.setCode("test-role");
        req.setName("Test Role");
        req.setCreatedBy(1);

        Result<SystemRole> result = roleController.create(req);

        assertEquals(200, result.getCode());
        assertEquals("test-role", result.getData().getCode());
        assertEquals("Test Role", result.getData().getName());
    }

    @Test
    void delete_shouldReturnSuccess() {
        when(roleService.removeById(1)).thenReturn(true);

        Result<Boolean> result = roleController.delete(1);

        assertEquals(200, result.getCode());
        assertTrue(result.getData());
    }
}