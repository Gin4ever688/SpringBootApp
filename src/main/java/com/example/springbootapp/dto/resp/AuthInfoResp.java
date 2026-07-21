package com.example.springbootapp.dto.resp;

import java.util.List;

public class AuthInfoResp {

    private Integer id;
    private String username;
    private String realName;
    private String avatar;
    private List<String> permissions;
    private List<String> roles;

    public Integer getId() { return id; } public void setId(Integer id) { this.id = id; }
    public String getUsername() { return username; } public void setUsername(String username) { this.username = username; }
    public String getRealName() { return realName; } public void setRealName(String realName) { this.realName = realName; }
    public String getAvatar() { return avatar; } public void setAvatar(String avatar) { this.avatar = avatar; }
    public List<String> getPermissions() { return permissions; } public void setPermissions(List<String> permissions) { this.permissions = permissions; }
    public List<String> getRoles() { return roles; } public void setRoles(List<String> roles) { this.roles = roles; }
}