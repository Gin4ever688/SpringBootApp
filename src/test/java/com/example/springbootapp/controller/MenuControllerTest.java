package com.example.springbootapp.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.springbootapp.common.Result;
import com.example.springbootapp.dto.req.MenuCreateReq;
import com.example.springbootapp.dto.req.MenuUpdateReq;
import com.example.springbootapp.dto.resp.PageResp;
import com.example.springbootapp.entity.SystemMenu;
import com.example.springbootapp.mapper.PermissionMapper;
import com.example.springbootapp.service.SystemMenuService;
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
class MenuControllerTest {

    @Mock
    private SystemMenuService systemMenuService;

    @Mock
    private PermissionMapper permissionMapper;

    private MenuController menuController;

    @BeforeEach
    void setUp() {
        menuController = new MenuController(systemMenuService, permissionMapper);
    }

    @Test
    void list_shouldReturnPagedResult() {
        Page<SystemMenu> page = new Page<>(1, 10);
        SystemMenu menu = new SystemMenu();
        menu.setId(1);
        menu.setName("test");
        page.setRecords(List.of(menu));
        page.setTotal(1);
        when(systemMenuService.page(any(Page.class), nullable(String.class), nullable(String.class))).thenReturn(page);

        Result<PageResp<SystemMenu>> result = menuController.list(1, 10, null, null);

        assertEquals(200, result.getCode());
        assertEquals(1, result.getData().getList().size());
        assertEquals("test", result.getData().getList().get(0).getName());
    }

    @Test
    void getById_existing_shouldReturnMenu() {
        SystemMenu menu = new SystemMenu();
        menu.setId(1);
        menu.setName("test");
        when(systemMenuService.getById(1)).thenReturn(menu);

        Result<SystemMenu> result = menuController.getById(1);

        assertEquals(200, result.getCode());
        assertEquals("test", result.getData().getName());
    }

    @Test
    void getById_notFound_shouldReturn404() {
        when(systemMenuService.getById(999)).thenReturn(null);

        Result<SystemMenu> result = menuController.getById(999);

        assertEquals(404, result.getCode());
    }

    @Test
    void create_shouldReturnSuccess() {
        MenuCreateReq req = new MenuCreateReq();
        req.setName("new-menu");
        req.setCreatedBy(1);
        when(systemMenuService.save(any())).thenReturn(true);

        Result<SystemMenu> result = menuController.create(req);

        assertEquals(200, result.getCode());
        assertEquals("new-menu", result.getData().getName());
    }

    @Test
    void update_shouldReturnSuccess() {
        MenuUpdateReq req = new MenuUpdateReq();
        req.setName("updated-name");
        when(systemMenuService.updateById(any())).thenReturn(true);

        Result<Boolean> result = menuController.update(1, req);

        assertEquals(200, result.getCode());
        assertTrue(result.getData());
    }

    @Test
    void delete_shouldReturnSuccess() {
        when(systemMenuService.removeWithChildren(1)).thenReturn(true);

        Result<Boolean> result = menuController.delete(1);

        assertEquals(200, result.getCode());
        assertTrue(result.getData());
    }
}