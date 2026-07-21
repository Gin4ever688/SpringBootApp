package com.example.springbootapp.dto.req;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public class MenuCreateReq {

    @NotBlank(message = "name is required")
    private String name;

    private Integer parentId;
    private Integer permissionId;
    private String type;
    private String uri;
    private String icon;
    private Integer sort;

    @NotNull(message = "createdBy is required")
    private Integer createdBy;

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public Integer getParentId() { return parentId; }
    public void setParentId(Integer parentId) { this.parentId = parentId; }
    public Integer getPermissionId() { return permissionId; }
    public void setPermissionId(Integer permissionId) { this.permissionId = permissionId; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    public String getUri() { return uri; }
    public void setUri(String uri) { this.uri = uri; }
    public String getIcon() { return icon; }
    public void setIcon(String icon) { this.icon = icon; }
    public Integer getSort() { return sort; }
    public void setSort(Integer sort) { this.sort = sort; }
    public Integer getCreatedBy() { return createdBy; }
    public void setCreatedBy(Integer createdBy) { this.createdBy = createdBy; }
}