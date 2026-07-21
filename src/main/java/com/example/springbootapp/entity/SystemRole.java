package com.example.springbootapp.entity;

import com.baomidou.mybatisplus.annotation.*;
import java.time.LocalDateTime;
import java.util.List;

@TableName("system_role")
public class SystemRole {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String code;
    private String name;
    private String remark;
    private Boolean fixed;

    @TableField("created_by")
    private Integer createdBy;

    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField("updated_by")
    private Integer updatedBy;

    @TableField(value = "updated_at", fill = FieldFill.UPDATE)
    private LocalDateTime updatedAt;

    @TableField(exist = false)
    private List<SystemPermission> permissions;

    @TableLogic
    private Boolean deleted;

    public Integer getId() { return id; } public void setId(Integer id) { this.id = id; }
    public String getCode() { return code; } public void setCode(String code) { this.code = code; }
    public String getName() { return name; } public void setName(String name) { this.name = name; }
    public String getRemark() { return remark; } public void setRemark(String remark) { this.remark = remark; }
    public Boolean getFixed() { return fixed; } public void setFixed(Boolean fixed) { this.fixed = fixed; }
    public Integer getCreatedBy() { return createdBy; } public void setCreatedBy(Integer createdBy) { this.createdBy = createdBy; }
    public LocalDateTime getCreatedAt() { return createdAt; } public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
    public Integer getUpdatedBy() { return updatedBy; } public void setUpdatedBy(Integer updatedBy) { this.updatedBy = updatedBy; }
    public LocalDateTime getUpdatedAt() { return updatedAt; } public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }
    public List<SystemPermission> getPermissions() { return permissions; } public void setPermissions(List<SystemPermission> permissions) { this.permissions = permissions; }
    public Boolean getDeleted() { return deleted; } public void setDeleted(Boolean deleted) { this.deleted = deleted; }
}
