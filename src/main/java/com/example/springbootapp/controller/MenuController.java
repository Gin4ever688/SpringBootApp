package com.example.springbootapp.controller;

import cn.dev33.satoken.annotation.SaCheckPermission;
import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.springbootapp.common.ErrorCode;
import com.example.springbootapp.common.Result;
import com.example.springbootapp.dto.req.MenuCreateReq;
import com.example.springbootapp.dto.req.MenuUpdateReq;
import com.example.springbootapp.dto.resp.PageResp;
import com.example.springbootapp.entity.SystemMenu;
import com.example.springbootapp.mapper.PermissionMapper;
import com.example.springbootapp.service.SystemMenuService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;

import java.util.*;
import java.util.stream.Collectors;

@SecurityRequirement(name = "token")
@Tag(name = "menu management", description = "system menu CRUD")
@RestController
@RequestMapping("/menu")
public class MenuController {

    private final SystemMenuService systemMenuService;
    private final PermissionMapper permissionMapper;

    public MenuController(SystemMenuService systemMenuService, PermissionMapper permissionMapper) {
        this.systemMenuService = systemMenuService;
        this.permissionMapper = permissionMapper;
    }

    /** ---------- navigation (for frontend sidebar, no @SaCheckPermission) ---------- */

    @Operation(summary = "navigation menu", description = "returns menus filtered by current user's permissions")
    @GetMapping("/nav")
    public Result<List<SystemMenu>> nav() {
        List<String> codes = StpUtil.getPermissionList();
        List<Integer> allowedPermIds = permissionMapper.getPermissionIdsByCodes(codes);
        List<SystemMenu> allMenus = systemMenuService.list();

        // Step 1: keep menus where permissionId is null (public) OR user has that permission
        Set<Integer> allowedIds = new HashSet<>();
        for (SystemMenu m : allMenus) {
            if (m.getPermissionId() == null || allowedPermIds.contains(m.getPermissionId())) {
                allowedIds.add(m.getId());
            }
        }

        // Step 2: include parent directories so the tree structure is preserved
        boolean found;
        do {
            found = false;
            for (SystemMenu m : allMenus) {
                if (m.getParentId() != null && allowedIds.contains(m.getId()) && !allowedIds.contains(m.getParentId())) {
                    allowedIds.add(m.getParentId());
                    found = true;
                }
            }
        } while (found);

        // Step 3: filter and sort
        List<SystemMenu> result = allMenus.stream()
            .filter(m -> allowedIds.contains(m.getId()))
            .sorted(Comparator.comparingInt(m -> m.getSort() != null ? m.getSort() : Integer.MAX_VALUE))
            .collect(Collectors.toList());

        return Result.success(result);
    }

    /** ---------- management CRUD (require specific permissions) ---------- */

    @SaCheckPermission("system:menu:query")
    @Operation(summary = "paged query", description = "supports name/type filter")
    @GetMapping
    public Result<PageResp<SystemMenu>> list(
            @Parameter(description = "page number") @RequestParam(defaultValue = "1") int page,
            @Parameter(description = "page size") @RequestParam(defaultValue = "10") int size,
            @Parameter(description = "menu name (fuzzy)") @RequestParam(required = false) String name,
            @Parameter(description = "menu type (exact)") @RequestParam(required = false) String type) {
        Page<SystemMenu> pageResult = systemMenuService.page(new Page<>(page, size), name, type);
        return Result.success(PageResp.of(pageResult));
    }

    @SaCheckPermission("system:menu:query")
    @Operation(summary = "get by id")
    @GetMapping("/{id}")
    public Result<SystemMenu> getById(@Parameter(description = "menu id") @PathVariable Integer id) {
        SystemMenu menu = systemMenuService.getById(id);
        if (menu == null) {
            return Result.error(ErrorCode.NOT_FOUND, "menu not found");
        }
        return Result.success(menu);
    }

    @SaCheckPermission("system:menu:query")
    @Operation(summary = "list all menus", description = "returns all menus without pagination")
    @GetMapping("/all")
    public Result<List<SystemMenu>> listAll() {
        return Result.success(systemMenuService.list());
    }

    @SaCheckPermission("system:menu:create")
    @Operation(summary = "create menu")
    @PostMapping
    public Result<SystemMenu> create(@Valid @RequestBody MenuCreateReq req) {
        SystemMenu menu = new SystemMenu();
        menu.setName(req.getName());
        menu.setParentId(req.getParentId());
        menu.setPermissionId(req.getPermissionId());
        menu.setType(req.getType());
        menu.setUri(req.getUri());
        menu.setIcon(req.getIcon());
        menu.setSort(req.getSort());
        menu.setCreatedBy(req.getCreatedBy());
        systemMenuService.save(menu);
        return Result.success(menu);
    }

    @SaCheckPermission("system:menu:update")
    @Operation(summary = "update menu")
    @PutMapping("/{id}")
    public Result<Boolean> update(@Parameter(description = "menu id") @PathVariable Integer id, @RequestBody MenuUpdateReq req) {
        SystemMenu menu = new SystemMenu();
        menu.setId(id);
        menu.setName(req.getName());
        menu.setParentId(req.getParentId());
        menu.setPermissionId(req.getPermissionId());
        menu.setType(req.getType());
        menu.setUri(req.getUri());
        menu.setIcon(req.getIcon());
        menu.setRemark(req.getRemark());
        menu.setDisabled(req.getDisabled());
        menu.setSort(req.getSort());
        boolean updated = systemMenuService.updateById(menu);
        if (!updated) {
            return Result.error(ErrorCode.NOT_FOUND, "menu not found");
        }
        return Result.success(true);
    }

    @SaCheckPermission("system:menu:delete")
    @Operation(summary = "delete menu (logical)")
    @DeleteMapping("/{id}")
    public Result<Boolean> delete(@Parameter(description = "menu id") @PathVariable Integer id) {
        boolean removed = systemMenuService.removeWithChildren(id);
        if (!removed) {
            return Result.error(ErrorCode.NOT_FOUND, "menu not found");
        }
        return Result.success(true);
    }
}