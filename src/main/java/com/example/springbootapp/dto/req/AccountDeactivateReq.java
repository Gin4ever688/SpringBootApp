package com.example.springbootapp.dto.req;

import jakarta.validation.constraints.NotBlank;

public class AccountDeactivateReq {

    @NotBlank(message = "password is required")
    private String password;

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}