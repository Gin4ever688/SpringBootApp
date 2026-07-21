package com.example.springbootapp.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.springbootapp.entity.SystemMenu;

public interface SystemMenuService extends IService<SystemMenu> {

    Page<SystemMenu> page(Page<SystemMenu> page, String name, String type);

    boolean removeWithChildren(Integer id);

}
