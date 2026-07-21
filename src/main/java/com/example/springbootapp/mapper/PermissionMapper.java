package com.example.springbootapp.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import com.example.springbootapp.entity.SystemPermission;
import java.util.List;

@Mapper
public interface PermissionMapper {

    @Select("SELECT sr.code FROM system_user_role sur "
            + "JOIN system_role sr ON sur.role_id = sr.id "
            + "WHERE sur.user_id = #{userId} AND sur.deleted = 0 AND sr.deleted = 0")
    List<String> getRoleCodesByUserId(@Param("userId") int userId);

    @Select("SELECT rp.role_id FROM system_user_role rp WHERE rp.user_id = #{userId} AND rp.deleted = 0")
    List<Integer> getRoleIdsByUserId(@Param("userId") int userId);

    @Select("<script>"
            + "SELECT DISTINCT p.code FROM system_role_permission rp "
            + "JOIN system_permission p ON rp.permission_id = p.id "
            + "WHERE rp.deleted = 0 AND p.deleted = 0 AND p.code IS NOT NULL AND p.code != '' "
            + "AND rp.role_id IN "
            + "<foreach collection='roleIds' item='id' open='(' separator=',' close=')'>#{id}</foreach>"
            + "</script>")
    List<String> getPermissionCodesByRoleIds(@Param("roleIds") List<Integer> roleIds);


    @Select("<script>"
            + "SELECT id FROM system_permission WHERE code IN "
            + "<foreach collection='codes' item='code' open='(' separator=',' close=')'>#{code}</foreach>"
            + " AND deleted = 0"
            + "</script>")
    List<Integer> getPermissionIdsByCodes(@Param("codes") List<String> codes);


    @Select("SELECT * FROM system_permission WHERE deleted = 0 ORDER BY id ASC")
    List<SystemPermission> getAllPermissions();

    @Select("<script>"
            + "SELECT * FROM system_permission WHERE deleted = 0 AND id IN "
            + "<foreach collection='ids' item='id' open='(' separator=',' close=')'>#{id}</foreach>"
            + " ORDER BY id ASC"
            + "</script>")
    List<SystemPermission> getPermissionsByIds(@Param("ids") List<Integer> ids);
    @Select("SELECT code FROM system_permission WHERE deleted = 0 AND code IS NOT NULL AND code != ''")
    List<String> getAllPermissionCodes();
}