package com.example.springbootapp.controller;

import cn.dev33.satoken.annotation.SaCheckPermission;
import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.springbootapp.common.ErrorCode;
import com.example.springbootapp.common.Result;
import com.example.springbootapp.dto.req.AssignRolesReq;
import com.example.springbootapp.dto.req.PasswordResetReq;
import com.example.springbootapp.dto.req.UserCreateReq;
import com.example.springbootapp.dto.req.UserUpdateReq;
import com.example.springbootapp.dto.resp.PageResp;
import com.example.springbootapp.dto.resp.OnlineUserResp;
import com.example.springbootapp.entity.SystemRole;
import com.example.springbootapp.entity.SystemUser;
import com.example.springbootapp.entity.SystemUserRole;
import com.example.springbootapp.mapper.SystemUserRoleMapper;
import com.example.springbootapp.service.SystemRoleService;
import com.example.springbootapp.service.SystemUserService;
import com.example.springbootapp.util.PasswordUtil;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;
@SecurityRequirement(name = "token")
@Tag(name = "user management")
@RestController
@RequestMapping("/user")
public class UserController {

    private final SystemUserService userService;
    private final SystemUserRoleMapper userRoleMapper;
    private final SystemRoleService roleService;
    private final StringRedisTemplate stringRedisTemplate;

    public UserController(SystemUserService userService,
                          SystemUserRoleMapper userRoleMapper,
                          SystemRoleService roleService,
                          StringRedisTemplate stringRedisTemplate) {
        this.userService = userService;
        this.userRoleMapper = userRoleMapper;
        this.roleService = roleService;
        this.stringRedisTemplate = stringRedisTemplate;
    }

    // ---- user CRUD ---- //

    @SaCheckPermission("system:user:query")
    @Operation(summary = "paged query with username/realName filter")
    @GetMapping
    public Result<PageResp<SystemUser>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) String username,
            @RequestParam(required = false) String realName) {
        Page<SystemUser> pageResult = userService.page(new Page<>(page, size), username, realName);
        return Result.success(PageResp.of(pageResult));
    }

    @SaCheckPermission("system:user:query")
    @Operation(summary = "get by id")
    @GetMapping("/{id}")
    public Result<SystemUser> getById(@PathVariable Integer id) {
        SystemUser user = userService.getById(id);
        if (user == null) return Result.error(ErrorCode.NOT_FOUND, "user not found");
        // populate role names
        List<Integer> roleIds = userRoleMapper.selectList(
                Wrappers.<SystemUserRole>lambdaQuery()
                        .eq(SystemUserRole::getUserId, id)
        ).stream().map(SystemUserRole::getRoleId).collect(Collectors.toList());
        if (!roleIds.isEmpty()) {
            user.setRoleNames(roleService.listByIds(roleIds).stream()
                    .map(SystemRole::getName)
                    .collect(Collectors.joining(", ")));
        }
        user.setPassword(null);
        user.setSalt(null);
        return Result.success(user);
    }

    @SaCheckPermission("system:user:create")
    @Operation(summary = "create user")
    @PostMapping
    public Result<SystemUser> create(@Valid @RequestBody UserCreateReq req) {
        if (userService.lambdaQuery().eq(SystemUser::getUsername, req.getUsername()).count() > 0) {
            return Result.error(ErrorCode.USER_EXISTS, "username already exists");
        }
        String salt = PasswordUtil.generateSalt();
        String encrypted = PasswordUtil.encryptPassword(req.getPassword(), salt);
        SystemUser user = new SystemUser();
        user.setUsername(req.getUsername());
        user.setPassword(encrypted);
        user.setSalt(salt);
        user.setRealName(req.getRealName());
        user.setEmpNo(req.getEmpNo());
        user.setBirthday(req.getBirthday());
        user.setGender(req.getGender());
        user.setEmail(req.getEmail());
        user.setMobile(req.getMobile());
        user.setAvatar(req.getAvatar());
        user.setCreatedBy(req.getCreatedBy());
        userService.save(user);
        user.setPassword(null);
        user.setSalt(null);
        return Result.success(user);
    }

    @SaCheckPermission("system:user:update")
    @Operation(summary = "update user (excludes password)")
    @PutMapping("/{id}")
    public Result<Boolean> update(@PathVariable Integer id, @RequestBody UserUpdateReq req) {
        SystemUser user = new SystemUser();
        user.setId(id);
        user.setRealName(req.getRealName());
        user.setEmpNo(req.getEmpNo());
        user.setBirthday(req.getBirthday());
        user.setGender(req.getGender());
        user.setEmail(req.getEmail());
        user.setMobile(req.getMobile());
        user.setAvatar(req.getAvatar());
        boolean updated = userService.updateById(user);
        if (!updated) return Result.error(ErrorCode.NOT_FOUND, "user not found");
        return Result.success(true);
    }

    @SaCheckPermission("system:user:delete")
    @Operation(summary = "delete user (logical)")
    @DeleteMapping("/{id}")
    public Result<Boolean> delete(@PathVariable Integer id) {
        boolean removed = userService.removeById(id);
        if (!removed) return Result.error(ErrorCode.NOT_FOUND, "user not found");
        return Result.success(true);
    }

    @SaCheckPermission("system:user:password:reset")
    @Operation(summary = "reset user password (admin only)")
    @PutMapping("/{id}/password")
    public Result<String> resetPassword(@PathVariable Integer id,
                                        @Valid @RequestBody PasswordResetReq req) {
        if (userService.getById(id) == null) {
            return Result.error(ErrorCode.NOT_FOUND, "user not found");
        }
        userService.adminResetPassword(id, req.getPassword());
        StpUtil.logout(id);
        return Result.success("password reset, user needs to re-login");
    }

    // ---- role assignment ---- //

    @SaCheckPermission("system:role:config")
    @Operation(summary = "list roles assigned to a user")
    @GetMapping("/{userId}/roles")
    public Result<List<SystemRole>> getUserRoles(@PathVariable Integer userId) {
        List<Integer> roleIds = userRoleMapper.selectList(
                Wrappers.<SystemUserRole>lambdaQuery()
                        .eq(SystemUserRole::getUserId, userId)
        ).stream().map(SystemUserRole::getRoleId).collect(Collectors.toList());
        if (roleIds.isEmpty()) return Result.success(List.of());
        return Result.success(roleService.listByIds(roleIds));
    }

    @SaCheckPermission("system:role:config")
    @Operation(summary = "replace all roles for a user")
    @PutMapping("/{userId}/roles")
    @Transactional(rollbackFor = Exception.class)
    public Result<String> assignRoles(@PathVariable Integer userId,
                                      @Valid @RequestBody AssignRolesReq req) {
        if (userService.getById(userId) == null) {
            return Result.error(ErrorCode.NOT_FOUND, "user not found");
        }
        // Delete all existing role assignments (logical delete)
        userRoleMapper.delete(
                Wrappers.<SystemUserRole>lambdaQuery()
                        .eq(SystemUserRole::getUserId, userId)
        );
        // Insert new role assignments
        for (Integer roleId : req.getRoleIds()) {
            if (roleService.getById(roleId) == null) continue;
            SystemUserRole ur = new SystemUserRole();
            ur.setUserId(userId);
            ur.setRoleId(roleId);
            ur.setCreatedBy(StpUtil.getLoginIdAsInt());
            userRoleMapper.insert(ur);
        }
        return Result.success("roles updated");
    }

    // ---- online / kickout ---- //

    @SaCheckPermission("system:user:password:reset")
    @Operation(summary = "list currently online users")
    @GetMapping("/online")
    public Result<List<OnlineUserResp>> online() {
        Set<String> tokenKeys = stringRedisTemplate.keys("token:login:token:*");
        List<OnlineUserResp> result = new ArrayList<>();

        String prefix = "token:login:token:";
        for (String key : tokenKeys) {
            try {
                String token = key.substring(prefix.length());
                String loginIdStr = stringRedisTemplate.opsForValue().get(key);
                if (loginIdStr == null) continue;
                int userId = Integer.parseInt(loginIdStr);

                SystemUser user = userService.getById(userId);
                if (user == null) continue;

                Long ttl = stringRedisTemplate.getExpire(key, TimeUnit.SECONDS);

                OnlineUserResp resp = new OnlineUserResp();
                resp.setId(user.getId());
                resp.setUsername(user.getUsername());
                resp.setRealName(user.getRealName());
                resp.setToken(token);
                resp.setTokenTimeout(ttl != null ? ttl : 0L);
                result.add(resp);
            } catch (Exception e) {
                // skip tokens that expired between search and access
            }
        }

        return Result.success(result);
    }

    @SaCheckPermission("system:user:password:reset")
    @Operation(summary = "kick user offline by userId")
    @PostMapping("/{id}/kickout")
    public Result<String> kickout(@PathVariable Integer id) {
        if (userService.getById(id) == null) {
            return Result.error(ErrorCode.NOT_FOUND, "user not found");
        }
        StpUtil.kickout(id);
        return Result.success("user has been kicked offline");
    }
}