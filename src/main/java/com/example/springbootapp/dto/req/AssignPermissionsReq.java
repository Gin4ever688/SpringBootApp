package com.example.springbootapp.dto.req;

import java.util.List;

public class AssignPermissionsReq {

    private List<Integer> permissionIds;

    public List<Integer> getPermissionIds() { return permissionIds; }
    public void setPermissionIds(List<Integer> permissionIds) { this.permissionIds = permissionIds; }
}