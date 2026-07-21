package com.example.springbootapp.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.springbootapp.entity.SystemUser;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import java.util.List;

public interface SystemUserMapper extends BaseMapper<SystemUser> {

    @Select("<script>"
            + "SELECT id, username, real_name AS realName, emp_no, birthday, gender, email, "
            + "email_digest, mobile, mobile_digest, avatar, fixed, "
            + "created_by, created_at, updated_by, updated_at, deleted "
            + "FROM system_user "
            + "<where>"
            + "  deleted = 0"
            + "  <if test='username != null and username != \"\"'> AND username LIKE CONCAT('%', #{username}, '%')</if>"
            + "  <if test='realName != null and realName != \"\"'> AND real_name LIKE CONCAT('%', #{realName}, '%')</if>"
            + "</where>"
            + "ORDER BY id ASC "
            + "LIMIT #{limit} OFFSET #{offset}"
            + "</script>")
    List<SystemUser> selectPageList(@Param("offset") long offset, @Param("limit") long limit,
                                    @Param("username") String username, @Param("realName") String realName);

    @Select("<script>"
            + "SELECT COUNT(*) FROM system_user "
            + "<where>"
            + "  deleted = 0"
            + "  <if test='username != null and username != \"\"'> AND username LIKE CONCAT('%', #{username}, '%')</if>"
            + "  <if test='realName != null and realName != \"\"'> AND real_name LIKE CONCAT('%', #{realName}, '%')</if>"
            + "</where>"
            + "</script>")
    long selectCountByCondition(@Param("username") String username, @Param("realName") String realName);
}