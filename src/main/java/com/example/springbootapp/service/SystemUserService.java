package com.example.springbootapp.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.springbootapp.entity.SystemUser;
import java.time.LocalDate;

public interface SystemUserService extends IService<SystemUser> {

    SystemUser register(String username, String password, String realName,
                        LocalDate birthday, String gender, String email, String mobile);

    SystemUser login(String username, String password);

    void changePassword(Integer userId, String currentPassword, String newPassword);

    void deactivateAccount(Integer userId, String password);

    void adminResetPassword(Integer userId, String newPassword);

    Page<SystemUser> page(Page<SystemUser> page, String username, String realName);
}