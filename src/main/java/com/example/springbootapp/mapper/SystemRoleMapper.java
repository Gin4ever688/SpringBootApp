package com.example.springbootapp.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.springbootapp.entity.SystemRole;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import java.util.List;

public interface SystemRoleMapper extends BaseMapper<SystemRole> {

    @Select("<script>"
            + "SELECT * FROM system_role "
            + "<where>"
            + "  deleted = 0"
            + "  <if test='name != null and name != \"\"'> AND name LIKE CONCAT('%', #{name}, '%')</if>"
            + "</where>"
            + "ORDER BY id ASC "
            + "LIMIT #{limit} OFFSET #{offset}"
            + "</script>")
    List<SystemRole> selectPageList(@Param("offset") long offset, @Param("limit") long limit,
                                    @Param("name") String name);

    @Select("<script>"
            + "SELECT COUNT(*) FROM system_role "
            + "<where>"
            + "  deleted = 0"
            + "  <if test='name != null and name != \"\"'> AND name LIKE CONCAT('%', #{name}, '%')</if>"
            + "</where>"
            + "</script>")
    long selectCountByCondition(@Param("name") String name);
}