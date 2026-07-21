/*
 Navicat Premium Dump SQL

 Source Server         : my-test
 Source Server Type    : MySQL
 Source Server Version : 80409 (8.4.9)
 Source Host           : localhost:3307
 Source Schema         : test

 Target Server Type    : MySQL
 Target Server Version : 80409 (8.4.9)
 File Encoding         : 65001

 Date: 21/07/2026 11:21:49
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for system_config
-- ----------------------------
DROP TABLE IF EXISTS `system_config`;
CREATE TABLE `system_config`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `permission_id` int NULL DEFAULT NULL COMMENT '权限ID',
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '配置编码',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '配置名称',
  `value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '配置值',
  `value_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '值类型',
  `scopes` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '作用域',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `created_by` int NOT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1000 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统配置' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_config
-- ----------------------------
INSERT INTO `system_config` VALUES (1, NULL, 'DEFAULT_USER_GENDER', '默认用户性别', 'MALE', 'TEXT', ',ADMIN,', '系统自动创建：创建用户时的默认性别，MALE=男，FEMALE=女，UNKNOWN=未知', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_config` VALUES (2, NULL, 'DEFAULT_DATA_SCOPE', '默认数据作用域', 'ADMIN', 'TEXT', ',ADMIN,', '系统自动创建：创建字典时的默认类别', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_config` VALUES (3, NULL, 'DEFAULT_MENU_TYPE', '默认菜单类型', 'SYSTEM', 'TEXT', ',ADMIN,', '系统自动创建：创建菜单时的菜单类型默认值', 1, '2026-06-18 12:08:46', NULL, NULL, 0);

-- ----------------------------
-- Table structure for system_dict
-- ----------------------------
DROP TABLE IF EXISTS `system_dict`;
CREATE TABLE `system_dict`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '字典编码',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '字典名称',
  `scopes` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '作用域',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `created_by` int NOT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1000 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统字典' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_dict
-- ----------------------------
INSERT INTO `system_dict` VALUES (1, 'GENDERS', '性别', ',ADMIN,', '系统自动创建：系统人员的性别', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict` VALUES (2, 'MENU_TYPES', '菜单类型', ',ADMIN,', '系统自动创建：SYSTEM系统内菜单；EXTERNAL外部链接；IFRAME为网页嵌入', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict` VALUES (3, 'ICON_TYPES', '图标类型', ',ADMIN,', '系统自动创建：图标分为class和网络路径两种', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict` VALUES (4, 'DATA_SCOPES', '数据作用域', ',ADMIN,', '系统自动创建：按照不同应用给数据划分作用域', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict` VALUES (5, 'SYSTEM_CONFIG_VALUE_TYPES', '系统配置值类型', ',ADMIN,', '系统自动创建：在系统配置中，不同的值类型对应不同的输入方式', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict` VALUES (6, 'TRACE_LOG_STATUSES', '跟踪日志状态', ',ADMIN,', '系统自动创建：0=操作失败，1=操作成功，-1=操作未得到处理', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict` VALUES (7, 'TRACE_LOG_EXCEPTION_LEVEL', '跟踪日志异常等级', ',ADMIN,', '系统自动创建：0=低;5=中;10=高', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict` VALUES (8, 'SYSTEM_NOTICE_TYPES', '系统通知类型', ',ADMIN,', '系统自动创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);

-- ----------------------------
-- Table structure for system_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `system_dict_data`;
CREATE TABLE `system_dict_data`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `dict_id` int NOT NULL COMMENT '所属字典',
  `value` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '数据值',
  `label` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '数据标签',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '其它配置',
  `disabled` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否禁用',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `created_by` int NOT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1000 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统字典数据' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_dict_data
-- ----------------------------
INSERT INTO `system_dict_data` VALUES (1, 1, 'MALE', '男', 1, NULL, 0, NULL, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (2, 1, 'FEMALE', '女', 2, NULL, 0, NULL, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (3, 2, 'DIR', '目录', 1, NULL, 0, '该类型表示菜单是一个目录', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (4, 2, 'SYSTEM', '系统菜单', 2, NULL, 0, '该类型为系统内置的页面', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (5, 2, 'EXTERNAL', '外部链接', 3, NULL, 0, '该类型将直接跳转到指定的外部链接', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (6, 2, 'IFRAME', 'IFRAME嵌入', 4, NULL, 0, '该类型将外部链接通过IFRAME加载到系统中', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (7, 3, 'CLASS', 'CLASS', 1, NULL, 0, '图标将通过CLASS访问', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (8, 3, 'URI', '网络路径', 2, NULL, 0, '图标将通过img标签访问', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (9, 4, 'ADMIN', '管理后台', 1, NULL, 0, '', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (10, 4, 'WEBSITE', '网页站点', 1, NULL, 0, '', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (11, 4, 'APP', 'APP', 3, NULL, 0, '', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (12, 4, 'MP', '小程序', 4, NULL, 0, '', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (13, 5, 'TEXT', '文本', 1, NULL, 0, '中短文本，使用单行文本输入', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (14, 5, 'LONG_TEXT', '长文本', 2, NULL, 0, '长文本，使用文本域输入', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (15, 6, '1', '操作成功', 1, NULL, 0, '', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (16, 6, '0', '操作失败', 2, NULL, 0, '', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (17, 6, '-1', '未处理', 3, NULL, 0, '', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (18, 7, '0', '低', 1, NULL, 0, '', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (19, 7, '5', '中', 2, NULL, 0, '', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (20, 7, '10', '高', 3, NULL, 0, '', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (21, 8, 'FIXED_TOP', '顶部通知', 1, NULL, 0, '', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_dict_data` VALUES (22, 8, 'POP_UP', '弹窗通知', 2, NULL, 0, '', 1, '2026-06-18 12:08:46', NULL, NULL, 0);

-- ----------------------------
-- Table structure for system_icon
-- ----------------------------
DROP TABLE IF EXISTS `system_icon`;
CREATE TABLE `system_icon`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '图标名称',
  `value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图标CLASS',
  `created_by` int NOT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1135 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统图标' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_icon
-- ----------------------------
INSERT INTO `system_icon` VALUES (1000, 'KIT', 'iconfont icon-k', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1001, 'KIT', 'iconfont icon-k2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1002, 'AI,人工智能', 'iconfont icon-ai2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1003, 'AI,人工智能', 'iconfont icon-ai3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1004, 'AI,人工智能', 'iconfont icon-ai', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1005, '评论,评价', 'iconfont icon-comment', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1006, '消息', 'iconfont icon-message2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1007, '评论,评价', 'iconfont icon-comment2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1008, '反馈', 'iconfont icon-feedback', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1009, '消息', 'iconfont icon-message3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1010, '评论,评价', 'iconfont icon-comment3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1011, '反馈', 'iconfont icon-feedback2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1012, '消息', 'iconfont icon-message4', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1013, '文件夹', 'iconfont icon-dir1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1014, '文章', 'iconfont icon-article', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1015, '栏目', 'iconfont icon-category', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1016, '文章', 'iconfont icon-article2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1017, '素材,资源', 'iconfont icon-material2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1018, '素材,资源', 'iconfont icon-material', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1019, '统计,报告', 'iconfont icon-report', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1020, '素材,资源', 'iconfont icon-material3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1021, '文件夹', 'iconfont icon-dir2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1022, '模板', 'iconfont icon-template', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1023, '地区,位置', 'iconfont icon-location', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1024, '模板', 'iconfont icon-template2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1025, '统计,报告', 'iconfont icon-report2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1026, '树', 'iconfont icon-tree', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1027, '统计,报告', 'iconfont icon-report3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1028, '文件夹', 'iconfont icon-dir3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1029, '统计,报告', 'iconfont icon-report4', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1030, '知识', 'iconfont icon-knowledge', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1031, '统计,报告', 'iconfont icon-report5', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1032, '树', 'iconfont icon-tree2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1033, '统计,报告', 'iconfont icon-report6', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1034, '模板', 'iconfont icon-template3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1035, '树', 'iconfont icon-tree3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1036, '知识', 'iconfont icon-knowledge2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1037, '素材,资源', 'iconfont icon-material4', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1038, '模板', 'iconfont icon-template4', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1039, '模板', 'iconfont icon-template5', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1040, '租户', 'iconfont icon-tenant', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1041, '树', 'iconfont icon-tree4', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1042, '租户', 'iconfont icon-tenant2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1043, '统计,报告', 'iconfont icon-report7', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1044, '统计,报告', 'iconfont icon-report8', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1045, '地区,位置', 'iconfont icon-location2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1046, '文章', 'iconfont icon-article3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1047, '栏目', 'iconfont icon-category2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1048, '文件', 'iconfont icon-file2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1049, '租户', 'iconfont icon-tenant3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1050, '模板', 'iconfont icon-template6', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1051, '树', 'iconfont icon-tree5', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1052, '知识', 'iconfont icon-knowledge3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1053, '文章', 'iconfont icon-article5', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1054, '地区', 'iconfont icon-location3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1055, '知识', 'iconfont icon-knowledge4', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1056, '树', 'iconfont icon-tree6', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1057, '地区,位置', 'iconfont icon-location4', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1058, '树', 'iconfont icon-tree7', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1059, '租户', 'iconfont icon-tenant4', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1060, '文件', 'iconfont icon-file', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1061, '文件', 'iconfont icon-file1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1062, 'Word', 'iconfont icon-word', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1063, 'PDF', 'iconfont icon-pdf', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1064, 'Word', 'iconfont icon-word1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1065, 'Excel', 'iconfont icon-excel', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1066, 'PDF', 'iconfont icon-pdf1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1067, '文件,excel', 'iconfont icon-excel1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1068, '全屏', 'iconfont icon-exit-fullscreen2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1069, '退出全屏', 'iconfont icon-exit-fullscreen1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1070, '退出全屏', 'iconfont icon-exit-fullscreen', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1071, '菜单', 'iconfont icon-menu1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1072, '菜单,应用', 'iconfont icon-menu', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1073, '会员', 'iconfont icon-member', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1074, '会员', 'iconfont icon-member1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1075, '用户,名片', 'iconfont icon-user', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1076, '客户,用户', 'iconfont icon-user1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1077, '角色,用户', 'iconfont icon-role1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1078, '日志', 'iconfont icon-log2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1079, '日志', 'iconfont icon-log1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1080, '素材,资源', 'iconfont icon-icon', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1081, '运维中心', 'iconfont icon-maintenance', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1082, '设置,运维设置', 'iconfont icon-maintenance1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1083, '维修,运维', 'iconfont icon-maintenance2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1084, '首页', 'iconfont icon-home5', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1085, '首页', 'iconfont icon-home4', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1086, '首页', 'iconfont icon-home3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1087, '首页', 'iconfont icon-home', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1088, '首页', 'iconfont icon-home1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1089, '首页', 'iconfont icon-home2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1090, '权限,钥匙,安全', 'iconfont icon-permission', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1091, '设置', 'iconfont icon-settings1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1092, '监测,监控', 'iconfont icon-monitor', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1093, '接口', 'iconfont icon-interface', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1094, '笑脸,表情', 'iconfont icon-emoji', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1095, '数据接口', 'iconfont icon-interface2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1096, '监测,监控', 'iconfont icon-maintenance4', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1097, '时钟,闹钟', 'iconfont icon-task', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1098, '老师', 'iconfont icon-teacher', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1099, '预约', 'iconfont icon-yuyue1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1100, '班级', 'iconfont icon-class', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1101, '部门', 'iconfont icon-department', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1102, '合同', 'iconfont icon-contract', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1103, '客户', 'iconfont icon-customer1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1104, '消息', 'iconfont icon-message', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1105, '商品', 'iconfont icon-goods', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1106, '成绩', 'iconfont icon-score', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1107, '课程', 'iconfont icon-course1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1108, '班级,培训', 'iconfont icon-course2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1109, '管理', 'iconfont icon-store', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1110, '地址', 'iconfont icon-address3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1111, '合同', 'iconfont icon-contract1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1112, '合同', 'iconfont icon-contract2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1113, '角色', 'iconfont icon-role', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1114, '老师', 'iconfont icon-teacher1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1115, '店铺', 'iconfont icon-store2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1116, '岗位', 'iconfont icon-position1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1117, '日志', 'iconfont icon-login-log', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1118, '岗位', 'iconfont icon-position', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1119, '用户,组', 'iconfont icon-user-group', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1120, '学生', 'iconfont icon-student2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1121, '学生', 'iconfont icon-student1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1122, '商品', 'iconfont icon-goods1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1123, '位置,定位,地址', 'iconfont icon-address2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1124, '课程', 'iconfont icon-course3', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1125, '合同', 'iconfont icon-contract4', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1126, '订单', 'iconfont icon-order', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1127, '店铺', 'iconfont icon-store1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1128, '数据字典', 'iconfont icon-dict', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1129, '设置', 'iconfont icon-settings', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1130, '学生', 'iconfont icon-student', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1131, '消息,通知', 'iconfont icon-notice', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1132, '地址管理', 'iconfont icon-address1', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1133, '操作日志', 'iconfont icon-log', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_icon` VALUES (1134, '成绩管理', 'iconfont icon-score2', 1, '2026-06-18 12:08:46', NULL, NULL, 0);

-- ----------------------------
-- Table structure for system_login_log
-- ----------------------------
DROP TABLE IF EXISTS `system_login_log`;
CREATE TABLE `system_login_log`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int NULL DEFAULT NULL COMMENT '登录用户ID',
  `login_username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '登录用户名',
  `ip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '登录IP',
  `location` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '登录地区',
  `client_info` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '客户端',
  `os_info` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作系统',
  `platform` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '登录平台',
  `system_version` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '系统版本',
  `server_ip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '服务器IP',
  `success` tinyint(1) NULL DEFAULT NULL COMMENT '是否登录成功',
  `reason` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '失败原因',
  `login_time` datetime NOT NULL COMMENT '登录时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '登录日志' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_login_log
-- ----------------------------

-- ----------------------------
-- Table structure for system_menu
-- ----------------------------
DROP TABLE IF EXISTS `system_menu`;
CREATE TABLE `system_menu`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `parent_id` int NULL DEFAULT NULL COMMENT '上一级菜单',
  `permission_id` int NULL DEFAULT NULL COMMENT '权限ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单类型',
  `uri` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单访问路径',
  `icon` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图标',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `disabled` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否禁用',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `created_by` int NOT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1008 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统菜单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_menu
-- ----------------------------
INSERT INTO `system_menu` VALUES (1, NULL, 47, '首页', 'SYSTEM', '/index', 'icon-home', '系统初始化创建', 0, 1, 1, '2026-06-18 12:08:46', NULL, '2026-06-25 17:51:40', 0);
INSERT INTO `system_menu` VALUES (2, NULL, NULL, '系统管理', 'DIR', '', 'icon-settings', '系统初始化创建', 0, 2, 1, '2026-06-18 12:08:46', NULL, '2026-06-25 17:53:20', 0);
INSERT INTO `system_menu` VALUES (3, 2, 1, '用户管理', 'SYSTEM', '/system/user', 'icon-user', '系统初始化创建', 0, 1, 1, '2026-06-18 12:08:46', NULL, '2026-06-25 17:47:50', 0);
INSERT INTO `system_menu` VALUES (4, 2, 7, '角色管理', 'SYSTEM', '/system/role', 'iconfont icon-role1', '系统初始化创建', 0, 2, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (5, 2, 12, '菜单管理', 'SYSTEM', '/system/menu', 'iconfont icon-menu1', '系统初始化创建', 0, 3, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (6, NULL, NULL, '系统运维', 'DIR', '', 'iconfont icon-maintenance', '系统初始化创建', 0, 3, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (7, 6, 25, '系统配置', 'SYSTEM', '/system/config', 'iconfont icon-maintenance2', '系统初始化创建', 0, 1, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (8, 6, 21, '系统图标', 'SYSTEM', '/system/icon', 'iconfont icon-emoji', '系统初始化创建', 0, 2, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (9, 6, 29, '字典管理', 'SYSTEM', '/system/dict', 'iconfont icon-course1', '系统初始化创建', 0, 3, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (10, 6, 38, '系统通知', 'SYSTEM', '/system/notice', 'iconfont icon-notice', '系统初始化创建', 0, 4, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (11, 6, NULL, '日志管理', 'DIR', '', 'iconfont icon-log2', '系统初始化创建', 0, 6, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (12, 11, 42, '登录日志', 'SYSTEM', '/system/login-log', 'iconfont icon-login-log', '系统初始化创建', 0, 1, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (13, 11, 43, '操作日志', 'SYSTEM', '/system/trace-log', 'iconfont icon-log', '系统初始化创建', 0, 2, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (14, NULL, 44, '系统设置', 'SYSTEM', '/system/settings', 'iconfont icon-settings1', '系统初始化创建', 0, 4, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (15, 6, 46, '数据库监控', 'EXTERNAL', 'http://localhost:10010/druid/login.html', 'iconfont icon-monitor', '系统初始化创建', 0, 5, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (1000, NULL, NULL, '组件演示', 'SYSTEM', '/components', 'iconfont icon-course3', '系统初始化创建', 0, 200, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (1001, NULL, NULL, '官方文档', 'IFRAME', 'https://www.yuque.com/u21334242/eva', 'iconfont icon-excel', '系统初始化创建', 0, 201, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (1002, NULL, NULL, '接口文档', 'EXTERNAL', 'http://localhost:8080/swagger-ui/index.html', 'iconfont icon-excel', '系统初始化创建', 0, 202, 1, '2026-06-18 12:08:46', NULL, '2026-06-26 11:49:39', 0);
INSERT INTO `system_menu` VALUES (1003, NULL, NULL, 'GoldPanKit', 'IFRAME', 'http://www.goldpankit.com/', 'iconfont icon-k', '系统初始化创建', 0, 203, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (1004, NULL, NULL, 'KIMI', 'IFRAME', 'https://kimi.moonshot.cn/', 'iconfont icon-ai', '系统初始化创建', 0, 204, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu` VALUES (1006, NULL, NULL, '测试菜单', 'SYSTEM', '/system/test', 'icon-smile', NULL, 0, 205, 1, '2026-06-26 21:51:48', NULL, '2026-07-01 10:11:19', 0);
INSERT INTO `system_menu` VALUES (1007, NULL, 48, '关于', 'SYSTEM', '/about', 'icon-about', '系统初始化创建', 0, 206, 1, '2026-06-27 13:28:19', NULL, NULL, 0);

-- ----------------------------
-- Table structure for system_menu_func
-- ----------------------------
DROP TABLE IF EXISTS `system_menu_func`;
CREATE TABLE `system_menu_func`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `menu_id` int NOT NULL COMMENT '菜单ID',
  `permission_id` int NULL DEFAULT NULL COMMENT '权限ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '功能名称',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '功能备注',
  `created_by` int NOT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1000 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统菜单功能' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_menu_func
-- ----------------------------
INSERT INTO `system_menu_func` VALUES (1, 3, 2, '创建用户', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (2, 3, 3, '删除用户', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (3, 3, 4, '修改用户', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (5, 3, 6, '重置用户密码', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (6, 4, 8, '创建角色', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (7, 4, 9, '删除角色', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (8, 4, 10, '修改角色', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (9, 4, 11, '配置权限', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (10, 5, 13, '创建菜单', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (11, 5, 15, '删除菜单', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (12, 5, 14, '修改菜单', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (13, 5, 16, '菜单排序', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (14, 5, 17, '菜单功能管理', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (15, 5, 18, '创建菜单功能', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (16, 5, 19, '删除菜单功能', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (17, 5, 20, '修改菜单功能', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (18, 7, 26, '创建配置', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (19, 7, 27, '删除配置', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (20, 7, 28, '修改配置', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (22, 8, 22, '创建系统图标', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (23, 8, 23, '删除系统图标', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (24, 8, 24, '修改系统图标', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (25, 9, 30, '新建字典', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (26, 9, 31, '删除字典', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (27, 9, 32, '修改字典', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (28, 9, 33, '管理数据', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (29, 9, 34, '新增数据', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (30, 9, 35, '删除数据', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (31, 9, 36, '修改数据', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (32, 9, 37, '数据排序', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (33, 10, 39, '新建系统通知', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (34, 10, 40, '删除系统通知', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (35, 10, 41, '修改系统通知', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_menu_func` VALUES (36, 14, 45, '修改主题', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);

-- ----------------------------
-- Table structure for system_notice
-- ----------------------------
DROP TABLE IF EXISTS `system_notice`;
CREATE TABLE `system_notice`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '标题',
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '类型',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '内容',
  `scopes` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '作用域',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `disabled` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否禁用',
  `created_by` int NOT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统通知' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_notice
-- ----------------------------

-- ----------------------------
-- Table structure for system_permission
-- ----------------------------
DROP TABLE IF EXISTS `system_permission`;
CREATE TABLE `system_permission`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '权限CODE',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '权限名称',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '权限备注',
  `created_by` int NOT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1000 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统权限' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_permission
-- ----------------------------
INSERT INTO `system_permission` VALUES (1, 'system:user:query', '用户管理', '系统初始化创建', 1, '2026-06-18 12:08:46', 1, NULL, 0);
INSERT INTO `system_permission` VALUES (2, 'system:user:create', '创建用户', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (3, 'system:user:update', '修改用户', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (4, 'system:user:delete', '删除用户', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (6, 'system:user:password:reset', '重置用户密码', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (7, 'system:role:query', '角色管理', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (8, 'system:role:create', '创建角色', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (9, 'system:role:update', '修改角色', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (10, 'system:role:delete', '删除角色', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (11, 'system:role:config', '配置权限', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (12, 'system:menu:query', '菜单管理', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (13, 'system:menu:create', '创建菜单', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (14, 'system:menu:update', '修改菜单', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (15, 'system:menu:delete', '删除菜单', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (16, 'system:menu:sort', '菜单排序', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (17, 'system:menu:func:query', '菜单功能管理', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (18, 'system:menu:func:create', '新建菜单功能', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (19, 'system:menu:func:delete', '删除菜单功能', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (20, 'system:menu:func:update', '修改菜单功能', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (21, 'system:icon:query', '系统图标管理', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (22, 'system:icon:create', '创建系统图标', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (23, 'system:icon:delete', '删除系统图标', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (24, 'system:icon:update', '修改系统图标', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (25, 'system:config:query', '系统配置', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (26, 'system:config:create', '创建配置', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (27, 'system:config:delete', '删除配置', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (28, 'system:config:update', '修改配置', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (29, 'system:dict:query', '字典管理', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (30, 'system:dict:create', '创建字典', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (31, 'system:dict:delete', '删除字典', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (32, 'system:dict:update', '修改字典', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (33, 'system:dict:data:query', '管理数据', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (34, 'system:dict:data:create', '新增数据', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (35, 'system:dict:data:delete', '删除数据', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (36, 'system:dict:data:update', '修改数据', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (37, 'system:dict:data:sort', '数据排序', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (38, 'system:notice:query', '系统通知管理', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (39, 'system:notice:create', '新增系统通知', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (40, 'system:notice:delete', '删除系统通知', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (41, 'system:notice:update', '修改系统通知', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (42, 'system:loginLog:query', '登录日志', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (43, 'system:traceLog:query', '操作日志', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (44, 'system:settings:page', '系统设置', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (45, 'system:settings:theme', '主题设置', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (46, 'system:database:monitor', '数据库监控', '系统初始化创建', 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (47, 'system:index', '首页', '系统初始化创建', 1, '2026-06-27 00:14:11', NULL, NULL, 0);
INSERT INTO `system_permission` VALUES (48, 'system:about', '关于', '系统初始化创建', 1, '2026-06-27 00:15:26', NULL, NULL, 0);

-- ----------------------------
-- Table structure for system_role
-- ----------------------------
DROP TABLE IF EXISTS `system_role`;
CREATE TABLE `system_role`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色CODE',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '角色备注',
  `fixed` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否为固定角色',
  `created_by` int NOT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1000 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统角色' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_role
-- ----------------------------
INSERT INTO `system_role` VALUES (1, 'admin', '超级管理员', '系统初始化创建', 0, 1, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_role` VALUES (2, 'test', '测试员', '系统初始化创建', 0, 1, '2026-06-26 21:44:52', NULL, NULL, 0);
INSERT INTO `system_role` VALUES (3, 'vip', '会员', '系统初始化创建', 0, 1, '2026-06-26 22:57:41', NULL, NULL, 0);
INSERT INTO `system_role` VALUES (4, 'base', '基础账号', '系统初始化创建', 0, 1, '2026-06-27 00:16:36', NULL, '2026-06-29 17:52:58', 0);

-- ----------------------------
-- Table structure for system_role_permission
-- ----------------------------
DROP TABLE IF EXISTS `system_role_permission`;
CREATE TABLE `system_role_permission`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `role_id` int NOT NULL COMMENT '角色ID',
  `permission_id` int NOT NULL COMMENT '权限ID',
  `created_by` int NOT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1057 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色权限关联' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_role_permission
-- ----------------------------
INSERT INTO `system_role_permission` VALUES (1, 2, 12, 1, '2026-06-26 21:48:08', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (2, 2, 13, 1, '2026-06-26 21:49:23', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (3, 2, 14, 1, '2026-06-26 21:49:43', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (4, 2, 15, 1, '2026-06-26 21:49:58', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1000, 2, 1, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1001, 2, 2, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1002, 2, 3, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1003, 2, 4, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1004, 2, 6, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1005, 2, 7, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1006, 2, 8, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1007, 2, 9, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1008, 2, 10, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1009, 2, 11, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1010, 2, 12, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1011, 2, 13, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1012, 2, 14, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1013, 2, 15, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1014, 2, 16, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1015, 2, 17, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1016, 2, 18, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1017, 2, 19, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1018, 2, 20, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1019, 2, 21, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1020, 2, 22, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1021, 2, 23, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1022, 2, 24, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1023, 2, 25, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1024, 2, 26, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1025, 2, 27, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1026, 2, 28, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1027, 2, 29, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1028, 2, 30, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1029, 2, 31, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1030, 2, 32, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1031, 2, 33, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1032, 2, 34, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1033, 2, 35, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1034, 2, 36, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1035, 2, 37, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1036, 2, 38, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1037, 2, 39, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1038, 2, 40, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1039, 2, 41, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1040, 2, 42, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1041, 2, 43, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1042, 2, 44, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1043, 2, 45, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1044, 2, 46, 1, '2026-06-26 15:20:13', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1045, 2, 47, 1, '2026-06-27 00:25:03', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1046, 2, 48, 1, '2026-06-27 00:25:24', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1047, 4, 47, 1, '2026-06-27 13:21:09', NULL, NULL, 1);
INSERT INTO `system_role_permission` VALUES (1048, 4, 48, 1, '2026-06-27 13:21:30', NULL, NULL, 1);
INSERT INTO `system_role_permission` VALUES (1049, 3, 12, 1, '2026-06-27 13:32:14', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1050, 3, 47, 1, '2026-06-27 15:07:57', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1051, 3, 48, 1, '2026-06-27 15:08:15', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1052, 4, 47, 1000, '2026-06-29 17:52:13', NULL, NULL, 1);
INSERT INTO `system_role_permission` VALUES (1053, 4, 48, 1000, '2026-06-29 17:52:14', NULL, NULL, 1);
INSERT INTO `system_role_permission` VALUES (1054, 4, 1, 1000, '2026-06-29 17:52:14', NULL, NULL, 1);
INSERT INTO `system_role_permission` VALUES (1055, 4, 47, 1000, '2026-07-01 10:11:49', NULL, NULL, 0);
INSERT INTO `system_role_permission` VALUES (1056, 4, 48, 1000, '2026-07-01 10:11:49', NULL, NULL, 0);

-- ----------------------------
-- Table structure for system_settings
-- ----------------------------
DROP TABLE IF EXISTS `system_settings`;
CREATE TABLE `system_settings`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设置项编码',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设置项名称',
  `value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设置项值',
  `created_by` int NOT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统设置' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_settings
-- ----------------------------

-- ----------------------------
-- Table structure for system_trace_log
-- ----------------------------
DROP TABLE IF EXISTS `system_trace_log`;
CREATE TABLE `system_trace_log`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int NULL DEFAULT NULL COMMENT '用户',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '固化用户名',
  `user_real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '固化用户姓名',
  `user_roles` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '固化用户角色',
  `user_permissions` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '固化用户权限',
  `opera_module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '操作模块',
  `opera_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '操作类型',
  `opera_remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '操作备注',
  `opera_time` datetime NOT NULL COMMENT '操作时间',
  `opera_duration` int NULL DEFAULT NULL COMMENT '耗时',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '请求方式',
  `request_uri` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '请求地址',
  `request_params` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '请求参数',
  `request_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '请求结果',
  `status` tinyint NOT NULL DEFAULT -1 COMMENT '状态（0操作失败，1操作成功，-1未得到处理）',
  `exception_level` tinyint NULL DEFAULT NULL COMMENT '异常等级',
  `exception_stack` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '异常信息',
  `server_ip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '服务器IP',
  `system_version` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '接口版本',
  `platform` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '操作平台',
  `ip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户IP',
  `client_info` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '客户端信息',
  `os_info` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '系统信息',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统操作日志' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_trace_log
-- ----------------------------

-- ----------------------------
-- Table structure for system_user
-- ----------------------------
DROP TABLE IF EXISTS `system_user`;
CREATE TABLE `system_user`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户名',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '真实姓名',
  `emp_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工号',
  `birthday` date NULL DEFAULT NULL COMMENT '生日',
  `gender` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '性别',
  `email` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `email_digest` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱摘要',
  `mobile` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号码',
  `mobile_digest` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号码摘要',
  `avatar` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像',
  `password` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '密码',
  `salt` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '密码盐',
  `fixed` tinyint(1) NULL DEFAULT 0 COMMENT '是否为固定用户',
  `created_by` int UNSIGNED NULL DEFAULT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1006 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_user
-- ----------------------------
INSERT INTO `system_user` VALUES (1, 'admin', '伊娃', NULL, NULL, 'MALE', NULL, NULL, NULL, NULL, '/avatar/man.png', 'e74e24ba2addcd07a12d36c5f8164101', 'kl38c6', 0, NULL, '2026-06-18 12:08:46', NULL, NULL, 0);
INSERT INTO `system_user` VALUES (1000, 'test', '测试账号', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '14f0e0c74bffd4abdf1b6751be03d785', '2xgq6l', 0, NULL, '2026-06-24 09:57:52', NULL, NULL, 0);
INSERT INTO `system_user` VALUES (1002, 'kun', '坤坤', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '6af1af4e82775c82d332efcd66175c1d', 'a4q73p', 0, NULL, '2026-06-26 23:32:58', NULL, NULL, 0);
INSERT INTO `system_user` VALUES (1003, 'base', '基础账号', NULL, '2020-06-27', 'MALE', '907797654@qq.com', NULL, '13695486192', NULL, NULL, '90f86a2e55708d7060798f82a474497a', '7j0yqw', 0, NULL, '2026-06-27 14:11:06', NULL, '2026-06-28 01:51:18', 0);
INSERT INTO `system_user` VALUES (1004, 'bbb', '叭叭叭', NULL, '2022-06-01', 'MALE', NULL, NULL, NULL, NULL, NULL, 'a6fbaae1214f76a0ee3a3294ee43c0f1', 'tbhwvo', 0, NULL, '2026-06-27 21:55:34', NULL, '2026-06-28 20:52:06', 0);
INSERT INTO `system_user` VALUES (1005, 'itest_int', 'Integration', NULL, '2026-06-01', 'FEMALE', NULL, NULL, NULL, NULL, NULL, '8c0e468f566ad549542e3bcb54c42d06', 'c7gx1m', 0, NULL, '2026-07-01 11:13:52', NULL, '2026-07-01 10:01:37', 0);

-- ----------------------------
-- Table structure for system_user_role
-- ----------------------------
DROP TABLE IF EXISTS `system_user_role`;
CREATE TABLE `system_user_role`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int NOT NULL COMMENT '用户ID',
  `role_id` int NOT NULL COMMENT '角色ID',
  `created_by` int NOT NULL COMMENT '创建人',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_by` int NULL DEFAULT NULL COMMENT '更新人',
  `updated_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1009 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户角色关联' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of system_user_role
-- ----------------------------
INSERT INTO `system_user_role` VALUES (1, 1, 1, 1, '2026-06-26 23:28:14', NULL, NULL, 0);
INSERT INTO `system_user_role` VALUES (2, 1000, 2, 1, '2026-06-26 23:58:57', NULL, NULL, 0);
INSERT INTO `system_user_role` VALUES (3, 1002, 3, 1, '2026-06-27 00:10:09', NULL, NULL, 0);
INSERT INTO `system_user_role` VALUES (1000, 1003, 4, 1003, '2026-06-27 14:11:06', NULL, NULL, 0);
INSERT INTO `system_user_role` VALUES (1001, 1004, 4, 1004, '2026-06-27 21:55:34', NULL, NULL, 1);
INSERT INTO `system_user_role` VALUES (1002, 1004, 3, 1, '2026-06-28 16:37:15', NULL, NULL, 1);
INSERT INTO `system_user_role` VALUES (1003, 1004, 3, 1000, '2026-06-28 18:02:31', NULL, NULL, 1);
INSERT INTO `system_user_role` VALUES (1004, 1004, 4, 1000, '2026-06-28 18:02:31', NULL, NULL, 1);
INSERT INTO `system_user_role` VALUES (1005, 1004, 2, 1000, '2026-06-28 18:02:31', NULL, NULL, 1);
INSERT INTO `system_user_role` VALUES (1006, 1004, 3, 1000, '2026-06-28 18:02:55', NULL, NULL, 0);
INSERT INTO `system_user_role` VALUES (1007, 1004, 4, 1000, '2026-06-28 18:02:55', NULL, NULL, 0);
INSERT INTO `system_user_role` VALUES (1008, 1005, 4, 1005, '2026-07-01 11:13:52', NULL, NULL, 0);

SET FOREIGN_KEY_CHECKS = 1;
