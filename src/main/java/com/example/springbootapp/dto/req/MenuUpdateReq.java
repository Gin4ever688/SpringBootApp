package com.example.springbootapp.dto.req;

public class MenuUpdateReq {

    private String name;
    private Integer parentId;
    private Integer permissionId;
    private String type;
    private String uri;
    private String icon;
    private String remark;
    private Boolean disabled;
    private Integer sort;
    private Integer updatedBy;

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
    public String getRemark() { return remark; }
    public void setRemark(String remark) { this.remark = remark; }
    public Boolean getDisabled() { return disabled; }
    public void setDisabled(Boolean disabled) { this.disabled = disabled; }
    public Integer getSort() { return sort; }
    public void setSort(Integer sort) { this.sort = sort; }
    public Integer getUpdatedBy() { return updatedBy; }
    public void setUpdatedBy(Integer updatedBy) { this.updatedBy = updatedBy; }
}