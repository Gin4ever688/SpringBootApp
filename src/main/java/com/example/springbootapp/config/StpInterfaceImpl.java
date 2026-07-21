package com.example.springbootapp.config;

import cn.dev33.satoken.stp.StpInterface;
import com.example.springbootapp.mapper.PermissionMapper;
import org.springframework.stereotype.Component;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

@Component
public class StpInterfaceImpl implements StpInterface {

    private final PermissionMapper permissionMapper;

    /** default permissions for all logged-in users */
    private static final List<String> DEFAULT_PERMS = Arrays.asList("system:index", "system:about");

    public StpInterfaceImpl(PermissionMapper permissionMapper) {
        this.permissionMapper = permissionMapper;
    }

    @Override
    public List<String> getPermissionList(Object loginId, String loginType) {
        int userId = Integer.parseInt(loginId.toString());
        List<String> roleCodes = permissionMapper.getRoleCodesByUserId(userId);

        List<String> permissions;
        if (roleCodes.contains("admin")) {
            permissions = permissionMapper.getAllPermissionCodes();
        } else {
            List<Integer> roleIds = permissionMapper.getRoleIdsByUserId(userId);
            if (roleIds.isEmpty()) {
                permissions = Collections.emptyList();
            } else {
                permissions = permissionMapper.getPermissionCodesByRoleIds(roleIds);
            }
        }

        // merge default permissions and deduplicate
        Set<String> result = new HashSet<>(permissions);
        result.addAll(DEFAULT_PERMS);
        return new ArrayList<>(result);
    }

    @Override
    public List<String> getRoleList(Object loginId, String loginType) {
        int userId = Integer.parseInt(loginId.toString());
        return permissionMapper.getRoleCodesByUserId(userId);
    }
}