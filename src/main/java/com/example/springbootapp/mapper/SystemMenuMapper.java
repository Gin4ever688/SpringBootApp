package com.example.springbootapp.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.springbootapp.entity.SystemMenu;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface SystemMenuMapper extends BaseMapper<SystemMenu> {

    @Select("<script>"
            + "SELECT * FROM system_menu "
            + "<where>"
            + "  deleted = 0"
            + "  <if test='name != null and name != \"\"'> AND name LIKE CONCAT('%', #{name}, '%')</if>"
            + "  <if test='type != null and type != \"\"'> AND type = #{type}</if>"
            + "</where>"
            + "ORDER BY sort ASC "
            + "LIMIT #{limit} OFFSET #{offset}"
            + "</script>")
    List<SystemMenu> selectPageList(@Param("offset") long offset, @Param("limit") long limit,
                                    @Param("name") String name, @Param("type") String type);

    @Select("<script>"
            + "SELECT COUNT(*) FROM system_menu "
            + "<where>"
            + "  deleted = 0"
            + "  <if test='name != null and name != \"\"'> AND name LIKE CONCAT('%', #{name}, '%')</if>"
            + "  <if test='type != null and type != \"\"'> AND type = #{type}</if>"
            + "</where>"
            + "</script>")
    long selectCountByCondition(@Param("name") String name, @Param("type") String type);
}