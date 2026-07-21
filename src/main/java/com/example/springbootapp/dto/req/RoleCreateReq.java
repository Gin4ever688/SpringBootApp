package com.example.springbootapp.dto.req;

import jakarta.validation.constraints.NotBlank;

public class RoleCreateReq {

    @NotBlank(message = "code is required")
    private String code;

    @NotBlank(message = "name is required")
    private String name;

    private String remark;
    private Integer createdBy;

    public String getCode() { return code; } public void setCode(String code) { this.code = code; }
    public String getName() { return name; } public void setName(String name) { this.name = name; }
    public String getRemark() { return remark; } public void setRemark(String remark) { this.remark = remark; }
    public Integer getCreatedBy() { return createdBy; } public void setCreatedBy(Integer createdBy) { this.createdBy = createdBy; }
}