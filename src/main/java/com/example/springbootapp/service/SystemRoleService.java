package com.example.springbootapp.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.springbootapp.entity.SystemRole;

public interface SystemRoleService extends IService<SystemRole> {
    Page<SystemRole> page(Page<SystemRole> page, String name);
}