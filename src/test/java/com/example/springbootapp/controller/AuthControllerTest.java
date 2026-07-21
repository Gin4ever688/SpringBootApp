package com.example.springbootapp.controller;

import com.example.springbootapp.common.Result;
import com.example.springbootapp.dto.req.LoginReq;
import com.example.springbootapp.dto.req.RegisterReq;
import com.example.springbootapp.entity.SystemUser;
import com.example.springbootapp.service.SystemUserService;
import com.example.springbootapp.util.LoginAttemptService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.LocalDate;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class AuthControllerTest {

    @Mock
    private SystemUserService systemUserService;

    @Mock
    private LoginAttemptService loginAttemptService;

    private AuthController authController;

    @BeforeEach
    void setUp() {
        authController = new AuthController(systemUserService, loginAttemptService);
    }

    @Test
    void login_invalidCredentials_shouldReturn401() {
        when(loginAttemptService.isBlocked(anyString())).thenReturn(false);
        LoginReq req = new LoginReq();
        req.setUsername("wrong");
        req.setPassword("wrong");
        when(systemUserService.login(anyString(), anyString())).thenReturn(null);

        Result<String> result = authController.login(req);

        assertEquals(401, result.getCode());
    }

    @Test
    void register_success_shouldReturnUser() {
        RegisterReq req = new RegisterReq();
        req.setUsername("newuser");
        req.setPassword("123456");
        req.setRealName("New User");

        SystemUser user = new SystemUser();
        user.setId(999);
        user.setUsername("newuser");
        when(systemUserService.register(
                anyString(), anyString(), anyString(),
                nullable(LocalDate.class), nullable(String.class),
                nullable(String.class), nullable(String.class)
        )).thenReturn(user);

        Result<SystemUser> result = authController.register(req);

        assertEquals(200, result.getCode());
        assertEquals("newuser", result.getData().getUsername());
    }

    @Test
    void register_duplicateUsername_shouldReturn400() {
        RegisterReq req = new RegisterReq();
        req.setUsername("existing");
        req.setPassword("123456");
        when(systemUserService.register(
                anyString(), anyString(), anyString(),
                nullable(LocalDate.class), nullable(String.class),
                nullable(String.class), nullable(String.class)
        )).thenThrow(new RuntimeException("username already exists"));

        Result<SystemUser> result = authController.register(req);

        assertEquals(400, result.getCode());
    }
}