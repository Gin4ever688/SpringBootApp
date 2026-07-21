package com.example.springbootapp.entity;

import com.baomidou.mybatisplus.annotation.*;
import java.time.LocalDate;
import java.time.LocalDateTime;

@TableName("system_user")
public class SystemUser {

    @TableId(type = IdType.AUTO)
    private Integer id;
    private String username;
    @TableField("real_name")
    private String realName;
    @TableField("emp_no")
    private String empNo;
    private LocalDate birthday;
    private String gender;
    private String email;
    @TableField("email_digest")
    private String emailDigest;
    private String mobile;
    @TableField("mobile_digest")
    private String mobileDigest;
    private String avatar;
    private String password;
    private String salt;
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
    private String roleNames;

    @TableLogic
    private Boolean deleted;

    public Integer getId() { return id; } public void setId(Integer id) { this.id = id; }
    public String getUsername() { return username; } public void setUsername(String username) { this.username = username; }
    public String getRealName() { return realName; } public void setRealName(String realName) { this.realName = realName; }
    public String getEmpNo() { return empNo; } public void setEmpNo(String empNo) { this.empNo = empNo; }
    public LocalDate getBirthday() { return birthday; } public void setBirthday(LocalDate birthday) { this.birthday = birthday; }
    public String getGender() { return gender; } public void setGender(String gender) { this.gender = gender; }
    public String getEmail() { return email; } public void setEmail(String email) { this.email = email; }
    public String getEmailDigest() { return emailDigest; } public void setEmailDigest(String emailDigest) { this.emailDigest = emailDigest; }
    public String getMobile() { return mobile; } public void setMobile(String mobile) { this.mobile = mobile; }
    public String getMobileDigest() { return mobileDigest; } public void setMobileDigest(String mobileDigest) { this.mobileDigest = mobileDigest; }
    public String getAvatar() { return avatar; } public void setAvatar(String avatar) { this.avatar = avatar; }
    public String getPassword() { return password; } public void setPassword(String password) { this.password = password; }
    public String getSalt() { return salt; } public void setSalt(String salt) { this.salt = salt; }
    public Boolean getFixed() { return fixed; } public void setFixed(Boolean fixed) { this.fixed = fixed; }
    public Integer getCreatedBy() { return createdBy; } public void setCreatedBy(Integer createdBy) { this.createdBy = createdBy; }
    public LocalDateTime getCreatedAt() { return createdAt; } public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
    public Integer getUpdatedBy() { return updatedBy; } public void setUpdatedBy(Integer updatedBy) { this.updatedBy = updatedBy; }
    public LocalDateTime getUpdatedAt() { return updatedAt; } public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }
    public String getRoleNames() { return roleNames; } public void setRoleNames(String roleNames) { this.roleNames = roleNames; }
    public Boolean getDeleted() { return deleted; } public void setDeleted(Boolean deleted) { this.deleted = deleted; }
}
