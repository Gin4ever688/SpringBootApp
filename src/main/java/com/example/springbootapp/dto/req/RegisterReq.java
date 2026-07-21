package com.example.springbootapp.dto.req;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import java.time.LocalDate;

public class RegisterReq {

    @NotBlank(message = "username is required")
    private String username;

    @NotBlank(message = "password is required")
    private String password;

    @Size(max = 50, message = "realName too long")
    private String realName;

    private LocalDate birthday;

    private String gender;

    @Email(message = "invalid email format")
    private String email;

    @Pattern(regexp = "^1[3-9]\\d{9}$", message = "invalid mobile format")
    private String mobile;

    public String getUsername() { return username; } public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; } public void setPassword(String password) { this.password = password; }
    public String getRealName() { return realName; } public void setRealName(String realName) { this.realName = realName; }
    public LocalDate getBirthday() { return birthday; } public void setBirthday(LocalDate birthday) { this.birthday = birthday; }
    public String getGender() { return gender; } public void setGender(String gender) { this.gender = gender; }
    public String getEmail() { return email; } public void setEmail(String email) { this.email = email; }
    public String getMobile() { return mobile; } public void setMobile(String mobile) { this.mobile = mobile; }
}