package com.example.springbootapp.service.impl;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.springbootapp.entity.SystemRole;
import com.example.springbootapp.mapper.SystemRoleMapper;
import com.example.springbootapp.service.SystemRoleService;
import org.springframework.stereotype.Service;

@Service
public class SystemRoleServiceImpl extends ServiceImpl<SystemRoleMapper, SystemRole> implements SystemRoleService {

    @Override
    public Page<SystemRole> page(Page<SystemRole> page, String name) {
        long total = baseMapper.selectCountByCondition(name);
        page.setTotal(total);
        if (total > 0 && page.getSize() > 0) {
            long offset = (page.getCurrent() - 1) * page.getSize();
            page.setRecords(baseMapper.selectPageList(offset, page.getSize(), name));
        }
        return page;
    }
}