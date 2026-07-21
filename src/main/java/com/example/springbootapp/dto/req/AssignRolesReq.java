package com.example.springbootapp.dto.req;

import jakarta.validation.constraints.NotEmpty;
import java.util.List;

public class AssignRolesReq {

    @NotEmpty(message = "roleIds must not be empty")
    private List<Integer> roleIds;

    public List<Integer> getRoleIds() { return roleIds; }
    public void setRoleIds(List<Integer> roleIds) { this.roleIds = roleIds; }
}