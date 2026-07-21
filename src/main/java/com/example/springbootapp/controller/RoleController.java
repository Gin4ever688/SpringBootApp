package com.example.springbootapp.controller;

import cn.dev33.satoken.annotation.SaCheckPermission;
import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.springbootapp.common.ErrorCode;
import com.example.springbootapp.common.Result;
import com.example.springbootapp.dto.req.AssignPermissionsReq;
import com.example.springbootapp.dto.req.RoleCreateReq;
import com.example.springbootapp.dto.req.RoleUpdateReq;
import com.example.springbootapp.dto.resp.PageResp;
import com.example.springbootapp.entity.SystemRole;
import com.example.springbootapp.entity.SystemRolePermission;
import com.example.springbootapp.mapper.PermissionMapper;
import com.example.springbootapp.mapper.SystemRolePermissionMapper;
import com.example.springbootapp.service.SystemRoleService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.stream.Collectors;

@SecurityRequirement(name = "token")
@Tag(name = "role management")
@RestController
@RequestMapping("/role")
public class RoleController {

    private final SystemRoleService roleService;
    private final SystemRolePermissionMapper rolePermissionMapper;
    private final PermissionMapper permissionMapper;

    public RoleController(SystemRoleService roleService,
                          SystemRolePermissionMapper rolePermissionMapper,
                          PermissionMapper permissionMapper) {
        this.roleService = roleService;
        this.rolePermissionMapper = rolePermissionMapper;
        this.permissionMapper = permissionMapper;
    }

    @SaCheckPermission("system:role:query")
    @Operation(summary = "paged query with name filter")
    @GetMapping
    public Result<PageResp<SystemRole>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) String name) {
        Page<SystemRole> pageResult = roleService.page(new Page<>(page, size), name);
        // populate permissions for each role in the list
        for (SystemRole role : pageResult.getRecords()) {
            List<Integer> permIds = rolePermissionMapper.selectList(
                    Wrappers.<SystemRolePermission>lambdaQuery()
                            .eq(SystemRolePermission::getRoleId, role.getId())
            ).stream().map(SystemRolePermission::getPermissionId).collect(Collectors.toList());
            if (!permIds.isEmpty()) {
                role.setPermissions(permissionMapper.getPermissionsByIds(permIds));
            } else {
                role.setPermissions(List.of());
            }
        }
        return Result.success(PageResp.of(pageResult));
    }

    @SaCheckPermission("system:role:query")
    @Operation(summary = "get by id (includes permissions)")
    @GetMapping("/{id}")
    public Result<SystemRole> getById(@PathVariable Integer id) {
        SystemRole role = roleService.getById(id);
        if (role == null) return Result.error(ErrorCode.NOT_FOUND, "role not found");
        List<Integer> permIds = rolePermissionMapper.selectList(
                Wrappers.<SystemRolePermission>lambdaQuery()
                        .eq(SystemRolePermission::getRoleId, id)
        ).stream().map(SystemRolePermission::getPermissionId).collect(Collectors.toList());
        if (!permIds.isEmpty()) {
            role.setPermissions(permissionMapper.getPermissionsByIds(permIds));
        } else {
            role.setPermissions(List.of());
        }
        return Result.success(role);
    }

    @SaCheckPermission("system:role:create")
    @Operation(summary = "create role")
    @PostMapping
    public Result<SystemRole> create(@Valid @RequestBody RoleCreateReq req) {
        SystemRole role = new SystemRole();
        role.setCode(req.getCode());
        role.setName(req.getName());
        role.setRemark(req.getRemark());
        role.setCreatedBy(req.getCreatedBy());
        roleService.save(role);
        return Result.success(role);
    }

    @SaCheckPermission("system:role:update")
    @Operation(summary = "update role")
    @PutMapping("/{id}")
    public Result<Boolean> update(@PathVariable Integer id, @RequestBody RoleUpdateReq req) {
        SystemRole role = new SystemRole();
        role.setId(id);
        role.setCode(req.getCode());
        role.setName(req.getName());
        role.setRemark(req.getRemark());
        boolean updated = roleService.updateById(role);
        if (!updated) return Result.error(ErrorCode.NOT_FOUND, "role not found");
        return Result.success(true);
    }

    @SaCheckPermission("system:role:delete")
    @Operation(summary = "delete role")
    @DeleteMapping("/{id}")
    public Result<Boolean> delete(@PathVariable Integer id) {
        boolean removed = roleService.removeById(id);
        if (!removed) return Result.error(ErrorCode.NOT_FOUND, "role not found");
        return Result.success(true);
    }

    @SaCheckPermission("system:role:config")
    @Operation(summary = "replace all permissions for a role")
    @PutMapping("/{id}/permissions")
    public Result<String> assignPermissions(@PathVariable Integer id,
                                            @RequestBody AssignPermissionsReq req) {
        if (roleService.getById(id) == null) {
            return Result.error(ErrorCode.NOT_FOUND, "role not found");
        }
        // delete existing role-permission mappings
        rolePermissionMapper.delete(
                Wrappers.<SystemRolePermission>lambdaQuery()
                        .eq(SystemRolePermission::getRoleId, id)
        );
        // insert new ones
        if (req.getPermissionIds() != null) {
            for (Integer permId : req.getPermissionIds()) {
                SystemRolePermission rp = new SystemRolePermission();
                rp.setRoleId(id);
                rp.setPermissionId(permId);
                rp.setCreatedBy(StpUtil.getLoginIdAsInt());
                rolePermissionMapper.insert(rp);
            }
        }
        return Result.success("permissions updated");
    }
}