package com.example.springbootapp.service.impl;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.springbootapp.entity.SystemMenu;
import com.example.springbootapp.mapper.SystemMenuMapper;
import com.example.springbootapp.service.SystemMenuService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Service
public class SystemMenuServiceImpl extends ServiceImpl<SystemMenuMapper, SystemMenu> implements SystemMenuService {

    @Override
    public <E extends IPage<SystemMenu>> E page(E page) {
        long total = baseMapper.selectCount(Wrappers.emptyWrapper());
        page.setTotal(total);
        if (total > 0 && page.getSize() > 0) {
            long offset = (page.getCurrent() - 1) * page.getSize();
            page.setRecords(baseMapper.selectPageList(offset, page.getSize(), null, null));
        }
        return page;
    }

    @Override
    public Page<SystemMenu> page(Page<SystemMenu> page, String name, String type) {
        long total = baseMapper.selectCountByCondition(name, type);
        page.setTotal(total);
        if (total > 0 && page.getSize() > 0) {
            long offset = (page.getCurrent() - 1) * page.getSize();
            page.setRecords(baseMapper.selectPageList(offset, page.getSize(), name, type));
        }
        return page;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean removeWithChildren(Integer id) {
        SystemMenu menu = getById(id);
        if (menu == null) return false;
        List<SystemMenu> children = lambdaQuery().eq(SystemMenu::getParentId, id).list();
        for (SystemMenu child : children) {
            removeWithChildren(child.getId());
        }
        return removeById(id);
    }
}