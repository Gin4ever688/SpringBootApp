package com.example.springbootapp.dto.req;

import java.time.LocalDate;

public class UserUpdateReq {
    private String realName;
    private String empNo;
    private LocalDate birthday;
    private String gender;
    private String email;
    private String mobile;
    private String avatar;

    public String getRealName() { return realName; } public void setRealName(String realName) { this.realName = realName; }
    public String getEmpNo() { return empNo; } public void setEmpNo(String empNo) { this.empNo = empNo; }
    public LocalDate getBirthday() { return birthday; } public void setBirthday(LocalDate birthday) { this.birthday = birthday; }
    public String getGender() { return gender; } public void setGender(String gender) { this.gender = gender; }
    public String getEmail() { return email; } public void setEmail(String email) { this.email = email; }
    public String getMobile() { return mobile; } public void setMobile(String mobile) { this.mobile = mobile; }
    public String getAvatar() { return avatar; } public void setAvatar(String avatar) { this.avatar = avatar; }
}