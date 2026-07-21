package com.example.springbootapp.dto.resp;

import io.swagger.v3.oas.annotations.media.Schema;

@Schema(description = "online user info")
public class OnlineUserResp {

    @Schema(description = "user ID")
    private Integer id;

    @Schema(description = "username")
    private String username;

    @Schema(description = "real name")
    private String realName;

    @Schema(description = "active token value")
    private String token;

    @Schema(description = "remaining TTL in seconds")
    private Long tokenTimeout;

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getRealName() { return realName; }
    public void setRealName(String realName) { this.realName = realName; }

    public String getToken() { return token; }
    public void setToken(String token) { this.token = token; }

    public Long getTokenTimeout() { return tokenTimeout; }
    public void setTokenTimeout(Long tokenTimeout) { this.tokenTimeout = tokenTimeout; }
}
