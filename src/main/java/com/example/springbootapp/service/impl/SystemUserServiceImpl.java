package com.example.springbootapp.service.impl;

import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.springbootapp.entity.SystemRole;
import com.example.springbootapp.entity.SystemUser;
import com.example.springbootapp.entity.SystemUserRole;
import com.example.springbootapp.mapper.SystemUserMapper;
import com.example.springbootapp.mapper.SystemUserRoleMapper;
import com.example.springbootapp.service.SystemRoleService;
import com.example.springbootapp.service.SystemUserService;
import com.example.springbootapp.util.PasswordUtil;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.time.LocalDate;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

@Service
public class SystemUserServiceImpl extends ServiceImpl<SystemUserMapper, SystemUser> implements SystemUserService {

    private final SystemUserRoleMapper userRoleMapper;
    private final SystemRoleService roleService;

    public SystemUserServiceImpl(SystemUserRoleMapper userRoleMapper, SystemRoleService roleService) {
        this.userRoleMapper = userRoleMapper;
        this.roleService = roleService;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public SystemUser register(String username, String password, String realName,
                               LocalDate birthday, String gender, String email, String mobile) {
        if (lambdaQuery().eq(SystemUser::getUsername, username).count() > 0) {
            throw new RuntimeException("username already exists");
        }
        if (mobile != null && !mobile.isBlank()
                && lambdaQuery().eq(SystemUser::getMobile, mobile).count() > 0) {
            throw new RuntimeException("mobile already exists");
        }
        String salt = PasswordUtil.generateSalt();
        String encryptedPassword = PasswordUtil.encryptPassword(password, salt);
        SystemUser user = new SystemUser();
        user.setUsername(username);
        user.setPassword(encryptedPassword);
        user.setSalt(salt);
        user.setRealName(realName);
        user.setBirthday(birthday);
        user.setGender(gender);
        user.setEmail(email);
        user.setMobile(mobile);
        user.setFixed(false);
        user.setDeleted(false);
        save(user);

        SystemUserRole ur = new SystemUserRole();
        ur.setUserId(user.getId());
        ur.setRoleId(4);
        ur.setCreatedBy(user.getId());
        userRoleMapper.insert(ur);
        return user;
    }

    @Override
    @Transactional(readOnly = true)
    public SystemUser login(String username, String password) {
        SystemUser user = lambdaQuery().eq(SystemUser::getUsername, username).one();
        if (user == null) return null;
        if (PasswordUtil.verifyPassword(password, user.getSalt(), user.getPassword())) {
            return user;
        }
        return null;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void changePassword(Integer userId, String currentPassword, String newPassword) {
        SystemUser user = getById(userId);
        if (user == null) throw new RuntimeException("user not found");
        if (!PasswordUtil.verifyPassword(currentPassword, user.getSalt(), user.getPassword())) {
            throw new RuntimeException("current password is incorrect");
        }
        String newEncrypted = PasswordUtil.encryptPassword(newPassword, user.getSalt());
        lambdaUpdate().eq(SystemUser::getId, userId).set(SystemUser::getPassword, newEncrypted).update();
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void adminResetPassword(Integer userId, String newPassword) {
        SystemUser user = getById(userId);
        if (user == null) throw new RuntimeException("user not found");
        String encrypted = PasswordUtil.encryptPassword(newPassword, user.getSalt());
        lambdaUpdate().eq(SystemUser::getId, userId).set(SystemUser::getPassword, encrypted).update();
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void deactivateAccount(Integer userId, String password) {
        SystemUser user = getById(userId);
        if (user == null) throw new RuntimeException("user not found");
        if (!PasswordUtil.verifyPassword(password, user.getSalt(), user.getPassword())) {
            throw new RuntimeException("current password is incorrect");
        }
        if (!removeById(userId)) throw new RuntimeException("cancel account failed");
        userRoleMapper.update(null, Wrappers.<SystemUserRole>lambdaUpdate()
                .eq(SystemUserRole::getUserId, userId)
                .set(SystemUserRole::getDeleted, true));
    }

    @Override
    public Page<SystemUser> page(Page<SystemUser> page, String username, String realName) {
        long total = baseMapper.selectCountByCondition(username, realName);
        page.setTotal(total);
        if (total > 0 && page.getSize() > 0) {
            long offset = (page.getCurrent() - 1) * page.getSize();
            List<SystemUser> users = baseMapper.selectPageList(offset, page.getSize(), username, realName);
            if (!users.isEmpty()) {
                for (SystemUser u : users) {
                    List<Integer> roleIds = userRoleMapper.selectList(
                            Wrappers.<SystemUserRole>lambdaQuery()
                                    .eq(SystemUserRole::getUserId, u.getId())
                    ).stream().map(SystemUserRole::getRoleId).collect(Collectors.toList());
                    if (!roleIds.isEmpty()) {
                        u.setRoleNames(roleService.listByIds(roleIds).stream()
                                .filter(Objects::nonNull)
                                .map(SystemRole::getName)
                                .collect(Collectors.joining(", ")));
                    }
                }
            }
            page.setRecords(users);
        }
        return page;
    }
}