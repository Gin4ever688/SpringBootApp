package com.example.springbootapp.controller;

import cn.dev33.satoken.annotation.SaCheckPermission;
import com.example.springbootapp.common.Result;
import com.example.springbootapp.entity.SystemPermission;
import com.example.springbootapp.mapper.PermissionMapper;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@SecurityRequirement(name = "token")
@Tag(name = "permission management")
@RestController
@RequestMapping("/permission")
public class PermissionController {

    private final PermissionMapper permissionMapper;

    public PermissionController(PermissionMapper permissionMapper) {
        this.permissionMapper = permissionMapper;
    }

    @SaCheckPermission("system:role:config")
    @Operation(summary = "list all permissions")
    @GetMapping
    public Result<List<SystemPermission>> list() {
        return Result.success(permissionMapper.getAllPermissions());
    }
}