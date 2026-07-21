package com.example.springbootapp.controller;

import cn.dev33.satoken.stp.StpUtil;
import cn.dev33.satoken.util.SaResult;
import com.example.springbootapp.common.ErrorCode;
import com.example.springbootapp.common.Result;
import com.example.springbootapp.dto.req.LoginReq;
import com.example.springbootapp.dto.req.AccountDeactivateReq;
import com.example.springbootapp.dto.resp.AuthInfoResp;
import com.example.springbootapp.util.LoginAttemptService;
import com.example.springbootapp.dto.req.PasswordChangeReq;
import com.example.springbootapp.dto.req.RegisterReq;
import com.example.springbootapp.entity.SystemUser;
import com.example.springbootapp.service.SystemUserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;

@Tag(name = "auth", description = "login / register / logout / password / cancel")
@RestController
@RequestMapping("/auth")
public class AuthController {

    private final SystemUserService systemUserService;
    private final LoginAttemptService loginAttemptService;

    public AuthController(SystemUserService systemUserService, LoginAttemptService loginAttemptService) {
        this.systemUserService = systemUserService;
        this.loginAttemptService = loginAttemptService;
    }

    @Operation(summary = "login", description = "returns token on success")
    @PostMapping("/login")
    public Result<String> login(@Valid @RequestBody LoginReq req) {
        if (loginAttemptService.isBlocked(req.getUsername())) {
            return Result.error(429, "too many attempts, please try again later");
        }
        SystemUser user = systemUserService.login(req.getUsername(), req.getPassword());
        if (user == null) {
            loginAttemptService.recordFailed(req.getUsername());
            return Result.error(ErrorCode.INVALID_CREDENTIALS);
        }
        loginAttemptService.clear(req.getUsername());
        StpUtil.login(user.getId());
        return Result.success(StpUtil.getTokenValue());
    }

    @Operation(summary = "register", description = "creates a new user")
    @PostMapping("/register")
    public Result<SystemUser> register(@Valid @RequestBody RegisterReq req) {
        try {
            SystemUser user = systemUserService.register(req.getUsername(), req.getPassword(), req.getRealName(), req.getBirthday(), req.getGender(), req.getEmail(), req.getMobile());
            user.setPassword(null);
            user.setSalt(null);
            return Result.success(user);
        } catch (RuntimeException e) {
            return Result.error(ErrorCode.USER_EXISTS, e.getMessage());
        }
    }

    @Operation(summary = "change password", description = "requires login, verifies current password first")
    @PutMapping("/password")
    public Result<String> changePassword(@Valid @RequestBody PasswordChangeReq req) {
        if (!StpUtil.isLogin()) {
            return Result.error(ErrorCode.UNAUTHORIZED);
        }
        Integer userId = StpUtil.getLoginIdAsInt();
        try {
            systemUserService.changePassword(userId, req.getCurrentPassword(), req.getNewPassword());
            StpUtil.logout();
            return Result.success("password changed, please login again");
        } catch (RuntimeException e) {
            if ("current password is incorrect".equals(e.getMessage())) {
                return Result.error(ErrorCode.INVALID_CREDENTIALS, e.getMessage());
            }
            return Result.error(ErrorCode.INTERNAL_ERROR, e.getMessage());
        }
    }

    @Operation(summary = "deactivate account", description = "verify password then logically delete and logout")
    @PostMapping("/deactivateAccount")
    public Result<String> deactivateAccount(@Valid @RequestBody AccountDeactivateReq req) {
        if (!StpUtil.isLogin()) {
            return Result.error(ErrorCode.UNAUTHORIZED);
        }
        String password = req.getPassword();
        Integer userId = StpUtil.getLoginIdAsInt();
        try {
            systemUserService.deactivateAccount(userId, password);
            StpUtil.logout();
            return Result.success("account cancelled");
        } catch (RuntimeException e) {
            if ("current password is incorrect".equals(e.getMessage())) {
                return Result.error(ErrorCode.INVALID_CREDENTIALS, e.getMessage());
            }
            return Result.error(ErrorCode.NOT_FOUND, e.getMessage());
        }
    }

    @Operation(summary = "user info + permissions", description = "returns user info, permissions and roles for frontend")
    @GetMapping("/info")
    public Result<AuthInfoResp> info() {
        if (!StpUtil.isLogin()) {
            return Result.error(ErrorCode.UNAUTHORIZED);
        }
        Integer userId = StpUtil.getLoginIdAsInt();
        SystemUser user = systemUserService.getById(userId);
        if (user == null) {
            return Result.error(ErrorCode.UNAUTHORIZED);
        }
        AuthInfoResp resp = new AuthInfoResp();
        resp.setId(user.getId());
        resp.setUsername(user.getUsername());
        resp.setRealName(user.getRealName());
        resp.setAvatar(user.getAvatar());
        resp.setPermissions(StpUtil.getPermissionList());
        resp.setRoles(StpUtil.getRoleList());
        return Result.success(resp);
    }

    @Operation(summary = "logout", description = "invalidate current token")
    @GetMapping("/logout")
    public Result<String> logout() {
        StpUtil.logout();
        return Result.success("logout ok");
    }

    @Operation(summary = "token info", description = "returns token info (requires login)")
    @GetMapping("tokenInfo")
    public Result<Object> tokenInfo() {
        if (!StpUtil.isLogin()) {
            return Result.error(ErrorCode.UNAUTHORIZED);
        }
        return Result.success(StpUtil.getTokenInfo());
    }

    @Operation(summary = "check login status", description = "returns login status")
    @GetMapping("isLogin")
    public SaResult isLogin() {
        return SaResult.ok("login status: " + StpUtil.isLogin());
    }
}