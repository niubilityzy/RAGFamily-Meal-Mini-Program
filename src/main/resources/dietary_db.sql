/*
 Navicat Premium Dump SQL

 Source Server         : 本地
 Source Server Type    : MySQL
 Source Server Version : 80300 (8.3.0)
 Source Host           : localhost:3306
 Source Schema         : dietary_db

 Target Server Type    : MySQL
 Target Server Version : 80300 (8.3.0)
 File Encoding         : 65001

 Date: 27/05/2026 09:29:01
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for diet_diaries
-- ----------------------------
DROP TABLE IF EXISTS `diet_diaries`;
CREATE TABLE `diet_diaries`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '日记ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '内容',
  `image_urls` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '图片URLs,逗号分隔',
  `record_id` bigint NULL DEFAULT NULL COMMENT '关联饮食记录ID',
  `likes` int NULL DEFAULT 0 COMMENT '点赞数',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态(0-删除,1-正常)',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_record_id`(`record_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '饮食日记表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of diet_diaries
-- ----------------------------

-- ----------------------------
-- Table structure for diet_record_details
-- ----------------------------
DROP TABLE IF EXISTS `diet_record_details`;
CREATE TABLE `diet_record_details`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `record_id` bigint NOT NULL COMMENT '记录ID',
  `food_id` bigint NULL DEFAULT NULL COMMENT '食材ID',
  `recipe_id` bigint NULL DEFAULT NULL COMMENT '菜谱ID',
  `quantity` decimal(10, 3) NULL DEFAULT NULL COMMENT '数量',
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '单位',
  `calories` decimal(10, 2) NULL DEFAULT NULL COMMENT '热量(大卡)',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_record_id`(`record_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '饮食记录详情表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of diet_record_details
-- ----------------------------

-- ----------------------------
-- Table structure for diet_record_nutrients
-- ----------------------------
DROP TABLE IF EXISTS `diet_record_nutrients`;
CREATE TABLE `diet_record_nutrients`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `record_id` bigint NOT NULL COMMENT '记录ID',
  `nutrient_id` bigint NOT NULL COMMENT '营养成分ID',
  `intake` decimal(10, 4) NULL DEFAULT NULL COMMENT '摄入量',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_record_id`(`record_id` ASC) USING BTREE,
  INDEX `idx_nutrient_id`(`nutrient_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '饮食记录营养成分表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of diet_record_nutrients
-- ----------------------------

-- ----------------------------
-- Table structure for diet_records
-- ----------------------------
DROP TABLE IF EXISTS `diet_records`;
CREATE TABLE `diet_records`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `record_date` date NOT NULL COMMENT '记录日期',
  `meal_type` tinyint NOT NULL COMMENT '餐次(1-早餐,2-午餐,3-晚餐,4-加餐)',
  `recipe_id` bigint NULL DEFAULT NULL COMMENT '菜谱ID',
  `record_time` datetime NULL DEFAULT NULL COMMENT '记录时间',
  `total_calories` decimal(10, 2) NULL DEFAULT NULL COMMENT '总热量(大卡)',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '备注',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_record_date`(`user_id` ASC, `record_date` ASC) USING BTREE,
  INDEX `idx_meal_type`(`meal_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '饮食记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of diet_records
-- ----------------------------
INSERT INTO `diet_records` VALUES (1, 1, '2026-04-04', 1, 2, NULL, NULL, '', '2026-04-04 22:48:21', '2026-04-04 22:48:21');
INSERT INTO `diet_records` VALUES (2, 1, '2026-04-04', 1, 9, NULL, 222.00, '', '2026-04-04 22:51:45', '2026-04-04 22:51:44');
INSERT INTO `diet_records` VALUES (3, 1, '2026-04-05', 1, 3, NULL, NULL, '', '2026-04-05 13:39:03', '2026-04-05 13:39:02');
INSERT INTO `diet_records` VALUES (4, 1, '2026-04-05', 1, 2, NULL, NULL, '', '2026-04-05 15:36:14', '2026-04-05 15:36:13');
INSERT INTO `diet_records` VALUES (5, 1, '2026-04-05', 3, 7, NULL, NULL, '', '2026-04-05 15:41:54', '2026-04-05 15:41:54');
INSERT INTO `diet_records` VALUES (6, 1, '2026-04-05', 1, 2, NULL, 270.00, '', '2026-04-05 19:39:50', '2026-04-05 19:39:50');
INSERT INTO `diet_records` VALUES (7, 1, '2026-04-09', 1, 3, NULL, 95.00, '', '2026-04-09 09:31:29', '2026-04-09 09:31:29');
INSERT INTO `diet_records` VALUES (8, 1, '2026-04-09', 2, 7, NULL, 135.00, '', '2026-04-09 09:31:40', '2026-04-09 09:31:40');

-- ----------------------------
-- Table structure for dietary_restrictions
-- ----------------------------
DROP TABLE IF EXISTS `dietary_restrictions`;
CREATE TABLE `dietary_restrictions`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `restriction_type` tinyint NOT NULL COMMENT '禁忌类型(1-过敏,2-宗教禁忌,3-个人偏好)',
  `food_id` bigint NULL DEFAULT NULL COMMENT '禁忌食材ID',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '详细描述',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_food_id`(`food_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户饮食禁忌表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dietary_restrictions
-- ----------------------------

-- ----------------------------
-- Table structure for family_foods
-- ----------------------------
DROP TABLE IF EXISTS `family_foods`;
CREATE TABLE `family_foods`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `family_id` bigint NOT NULL COMMENT '家庭组ID',
  `food_id` bigint NOT NULL COMMENT '食材ID',
  `quantity` decimal(10, 3) NULL DEFAULT NULL COMMENT '数量',
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '单位',
  `purchase_date` date NULL DEFAULT NULL COMMENT '购买日期',
  `expiry_date` date NULL DEFAULT NULL COMMENT '过期日期',
  `storage_method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '储存方法',
  `added_by` bigint NULL DEFAULT NULL COMMENT '添加人',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_family_id`(`family_id` ASC) USING BTREE,
  INDEX `idx_food_id`(`food_id` ASC) USING BTREE,
  INDEX `idx_expiry_date`(`expiry_date` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '家庭食材库存表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of family_foods
-- ----------------------------
INSERT INTO `family_foods` VALUES (1, 1, 1, 30.000, '个', '2025-06-23', NULL, '冷藏', 1, '2026-04-05 19:07:58', '2026-04-05 19:07:58');
INSERT INTO `family_foods` VALUES (2, 1, 16, 1.000, '个', '2026-04-05', '2026-04-08', '冷藏', 1, '2026-04-05 20:33:19', '2026-04-05 20:33:19');
INSERT INTO `family_foods` VALUES (3, 1, 19, 1000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:33:44', '2026-04-05 20:33:44');
INSERT INTO `family_foods` VALUES (4, 1, 39, 5000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:33:55', '2026-04-05 20:33:55');
INSERT INTO `family_foods` VALUES (5, 1, 38, 2000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:34:04', '2026-04-05 20:34:04');
INSERT INTO `family_foods` VALUES (6, 1, 59, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:34:17', '2026-04-05 20:34:17');
INSERT INTO `family_foods` VALUES (7, 1, 6, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:34:42', '2026-04-05 20:34:42');
INSERT INTO `family_foods` VALUES (8, 1, 3, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:34:53', '2026-04-05 20:34:53');
INSERT INTO `family_foods` VALUES (9, 1, 2, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:35:09', '2026-04-05 20:35:09');
INSERT INTO `family_foods` VALUES (10, 1, 8, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:35:18', '2026-04-05 20:35:18');
INSERT INTO `family_foods` VALUES (11, 1, 21, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:35:28', '2026-04-05 20:35:28');
INSERT INTO `family_foods` VALUES (12, 1, 22, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:35:35', '2026-04-05 20:35:35');
INSERT INTO `family_foods` VALUES (13, 1, 27, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:35:45', '2026-04-05 20:35:45');
INSERT INTO `family_foods` VALUES (14, 1, 29, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:35:53', '2026-04-05 20:35:53');
INSERT INTO `family_foods` VALUES (15, 1, 31, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:36:08', '2026-04-05 20:36:08');
INSERT INTO `family_foods` VALUES (16, 1, 24, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:36:24', '2026-04-05 20:36:24');
INSERT INTO `family_foods` VALUES (17, 1, 25, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:36:33', '2026-04-05 20:36:33');
INSERT INTO `family_foods` VALUES (18, 1, 36, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:37:50', '2026-04-05 20:37:50');
INSERT INTO `family_foods` VALUES (19, 1, 34, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:37:56', '2026-04-05 20:37:56');
INSERT INTO `family_foods` VALUES (20, 1, 53, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:38:08', '2026-04-05 20:38:08');
INSERT INTO `family_foods` VALUES (21, 1, 55, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:38:15', '2026-04-05 20:38:15');
INSERT INTO `family_foods` VALUES (22, 1, 73, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:38:33', '2026-04-05 20:38:33');
INSERT INTO `family_foods` VALUES (23, 1, 76, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:38:39', '2026-04-05 20:38:39');
INSERT INTO `family_foods` VALUES (24, 1, 85, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:38:52', '2026-04-05 20:38:52');
INSERT INTO `family_foods` VALUES (25, 1, 88, 3000.000, '克', NULL, NULL, '冷藏', 1, '2026-04-05 20:38:58', '2026-04-05 20:38:58');

-- ----------------------------
-- Table structure for family_groups
-- ----------------------------
DROP TABLE IF EXISTS `family_groups`;
CREATE TABLE `family_groups`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '家庭组ID',
  `group_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '家庭组名称',
  `creator_id` bigint NOT NULL COMMENT '创建者ID',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '描述',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_creator_id`(`creator_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '家庭组表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of family_groups
-- ----------------------------
INSERT INTO `family_groups` VALUES (1, 'test', 1, '1', '2026-04-05 19:06:41', '2026-04-05 19:06:41');

-- ----------------------------
-- Table structure for family_members
-- ----------------------------
DROP TABLE IF EXISTS `family_members`;
CREATE TABLE `family_members`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `family_id` bigint NOT NULL COMMENT '家庭组ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role` tinyint NULL DEFAULT 2 COMMENT '角色(1-管理员,2-普通成员)',
  `join_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '加入时间',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态(0-已退出,1-正常)',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_family_user`(`family_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_family_id`(`family_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '家庭成员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of family_members
-- ----------------------------
INSERT INTO `family_members` VALUES (1, 1, 1, 1, '2026-04-05 19:06:41', 1);

-- ----------------------------
-- Table structure for feedbacks
-- ----------------------------
DROP TABLE IF EXISTS `feedbacks`;
CREATE TABLE `feedbacks`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '反馈ID',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '反馈内容',
  `feedback_type` tinyint NULL DEFAULT 4 COMMENT '反馈类型(1-建议,2-bug,3-投诉,4-其他)',
  `contact_info` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '联系方式',
  `status` tinyint NULL DEFAULT 0 COMMENT '状态(0-未处理,1-已处理)',
  `reply` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '回复内容',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '反馈表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of feedbacks
-- ----------------------------
INSERT INTO `feedbacks` VALUES (1, 1, '菜谱太少了', 4, '19242232307', 0, NULL, '2026-04-09 09:20:45', '2026-04-09 09:20:45');

-- ----------------------------
-- Table structure for food_categories
-- ----------------------------
DROP TABLE IF EXISTS `food_categories`;
CREATE TABLE `food_categories`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名称',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父分类ID',
  `sort_order` int NULL DEFAULT 0 COMMENT '排序',
  `icon` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图标',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_parent_id`(`parent_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '食材分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of food_categories
-- ----------------------------
INSERT INTO `food_categories` VALUES (1, '蔬菜类', NULL, 1, NULL, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `food_categories` VALUES (2, '水果类', NULL, 2, NULL, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `food_categories` VALUES (3, '肉类', NULL, 3, NULL, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `food_categories` VALUES (4, '水产类', NULL, 4, NULL, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `food_categories` VALUES (5, '蛋奶类', NULL, 5, NULL, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `food_categories` VALUES (6, '谷物类', NULL, 6, NULL, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `food_categories` VALUES (7, '豆类', NULL, 7, NULL, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `food_categories` VALUES (8, '坚果类', NULL, 8, NULL, '2026-02-17 08:19:03', '2026-04-04 16:51:31');

-- ----------------------------
-- Table structure for food_nutrients
-- ----------------------------
DROP TABLE IF EXISTS `food_nutrients`;
CREATE TABLE `food_nutrients`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `food_id` bigint NOT NULL COMMENT '食材ID',
  `nutrient_id` bigint NOT NULL COMMENT '营养成分ID',
  `content` decimal(10, 4) NULL DEFAULT NULL COMMENT '含量(每100克)',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_food_nutrient`(`food_id` ASC, `nutrient_id` ASC) USING BTREE,
  INDEX `idx_food_id`(`food_id` ASC) USING BTREE,
  INDEX `idx_nutrient_id`(`nutrient_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1234 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '食材营养成分关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of food_nutrients
-- ----------------------------
INSERT INTO `food_nutrients` VALUES (267, 1, 1, 24.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (268, 1, 2, 2.6000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (269, 1, 3, 0.3000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (270, 1, 4, 3.6000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (271, 1, 5, 2.2000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (272, 1, 6, 99.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (273, 1, 7, 2.9000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (274, 1, 8, 487.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (275, 1, 9, 32.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (276, 1, 10, 2.0300, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (277, 1, 12, 558.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (278, 2, 1, 21.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (279, 2, 2, 0.9000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (280, 2, 3, 0.1000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (281, 2, 4, 4.1000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (282, 2, 5, 1.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (283, 2, 6, 36.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (284, 2, 7, 0.3000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (285, 2, 8, 8.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (286, 2, 9, 21.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (287, 2, 10, 0.0400, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (288, 2, 12, 173.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (289, 3, 1, 57.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (290, 3, 2, 1.9000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (291, 3, 3, 0.2000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (292, 3, 4, 12.4000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (293, 3, 5, 0.8000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (294, 3, 6, 16.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (295, 3, 7, 0.5000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (296, 3, 8, 7.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (297, 3, 9, 5.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (298, 3, 10, 0.2400, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (299, 3, 12, 213.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (300, 4, 1, 22.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (301, 4, 2, 1.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (302, 4, 3, 0.1000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (303, 4, 4, 4.3000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (304, 4, 5, 1.4000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (305, 4, 6, 14.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (306, 4, 7, 0.4000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (307, 4, 8, 17.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (308, 4, 9, 56.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (309, 4, 10, 0.8500, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (310, 4, 12, 256.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (311, 5, 1, 12.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (312, 5, 2, 0.4000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (313, 5, 3, 0.2000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (314, 5, 4, 2.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (315, 5, 5, 0.7000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (316, 5, 6, 19.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (317, 5, 7, 0.2000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (318, 5, 8, 13.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (319, 5, 9, 18.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (320, 5, 10, 0.0300, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (321, 5, 12, 78.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (322, 6, 1, 29.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (323, 6, 2, 2.4000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (324, 6, 3, 0.4000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (325, 6, 4, 3.2000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (326, 6, 5, 1.4000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (327, 6, 6, 42.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (328, 6, 7, 1.6000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (329, 6, 8, 133.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (330, 6, 9, 24.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (331, 6, 10, 0.9600, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (332, 6, 12, 247.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (333, 7, 1, 20.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (334, 7, 2, 0.9000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (335, 7, 3, 0.2000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (336, 7, 4, 3.9000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (337, 7, 5, 0.5000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (338, 7, 6, 10.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (339, 7, 7, 0.4000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (340, 7, 8, 42.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (341, 7, 9, 14.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (342, 7, 10, 0.5400, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (343, 7, 12, 163.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (344, 8, 1, 41.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (345, 8, 2, 0.9000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (346, 8, 3, 0.2000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (347, 8, 4, 9.6000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (348, 8, 5, 2.8000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (349, 8, 6, 32.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (350, 8, 7, 0.3000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (351, 8, 8, 835.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (352, 8, 9, 5.9000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (353, 8, 10, 0.6600, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (354, 8, 12, 320.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (355, 9, 1, 47.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (356, 9, 2, 1.2000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (357, 9, 3, 0.2000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (358, 9, 4, 11.5000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (359, 9, 5, 2.2000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (360, 9, 6, 39.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (361, 9, 7, 1.4000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (362, 9, 8, 3.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (363, 9, 9, 44.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (364, 9, 10, 0.7300, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (365, 9, 12, 243.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (366, 10, 1, 26.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (367, 10, 2, 2.2000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (368, 10, 3, 0.3000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (369, 10, 4, 3.8000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (370, 10, 5, 3.3000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (371, 10, 6, 2.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (372, 10, 7, 0.3000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (373, 10, 8, 1.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (374, 10, 9, 2.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (375, 10, 10, 0.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (376, 10, 12, 20.0000, '2026-04-04 19:56:18', '2026-04-04 19:56:18');
INSERT INTO `food_nutrients` VALUES (377, 11, 1, 52.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (378, 11, 2, 0.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (379, 11, 3, 0.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (380, 11, 4, 13.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (381, 11, 5, 2.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (382, 11, 6, 6.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (383, 11, 7, 0.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (384, 11, 8, 3.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (385, 11, 9, 4.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (386, 11, 10, 0.1800, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (387, 11, 12, 107.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (388, 12, 1, 57.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (389, 12, 2, 0.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (390, 12, 3, 0.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (391, 12, 4, 15.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (392, 12, 5, 3.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (393, 12, 6, 9.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (394, 12, 7, 0.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (395, 12, 8, 25.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (396, 12, 9, 4.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (397, 12, 10, 0.3300, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (398, 12, 12, 116.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (399, 13, 1, 93.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (400, 13, 2, 1.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (401, 13, 3, 0.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (402, 13, 4, 22.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (403, 13, 5, 2.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (404, 13, 6, 5.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (405, 13, 7, 0.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (406, 13, 8, 3.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (407, 13, 9, 8.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (408, 13, 10, 0.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (409, 13, 12, 358.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (410, 14, 1, 69.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (411, 14, 2, 0.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (412, 14, 3, 0.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (413, 14, 4, 18.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (414, 14, 5, 0.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (415, 14, 6, 10.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (416, 14, 7, 0.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (417, 14, 8, 5.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (418, 14, 9, 3.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (419, 14, 10, 0.1900, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (420, 14, 12, 191.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (421, 15, 1, 71.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (422, 15, 2, 1.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (423, 15, 3, 0.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (424, 15, 4, 17.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (425, 15, 5, 1.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (426, 15, 6, 6.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (427, 15, 7, 0.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (428, 15, 8, 3.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (429, 15, 9, 43.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (430, 15, 10, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (431, 15, 12, 266.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (432, 16, 1, 30.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (433, 16, 2, 0.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (434, 16, 3, 0.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (435, 16, 4, 7.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (436, 16, 5, 0.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (437, 16, 6, 8.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (438, 16, 7, 0.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (439, 16, 8, 28.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (440, 16, 9, 8.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (441, 16, 10, 0.0600, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (442, 16, 12, 112.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (443, 17, 1, 42.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (444, 17, 2, 0.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (445, 17, 3, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (446, 17, 4, 10.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (447, 17, 5, 1.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (448, 17, 6, 23.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (449, 17, 7, 0.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (450, 17, 8, 2.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (451, 17, 9, 61.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (452, 17, 10, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (453, 17, 12, 216.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (454, 18, 1, 61.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (455, 18, 2, 1.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (456, 18, 3, 0.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (457, 18, 4, 14.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (458, 18, 5, 3.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (459, 18, 6, 34.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (460, 18, 7, 0.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (461, 18, 8, 87.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (462, 18, 9, 92.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (463, 18, 10, 1.4600, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (464, 18, 12, 312.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (465, 19, 1, 276.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (466, 19, 2, 3.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (467, 19, 3, 0.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (468, 19, 4, 67.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (469, 19, 5, 6.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (470, 19, 6, 64.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (471, 19, 7, 2.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (472, 19, 8, 7.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (473, 19, 9, 69.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (474, 19, 10, 1.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (475, 19, 12, 524.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (476, 20, 1, 102.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (477, 20, 2, 0.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (478, 20, 3, 0.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (479, 20, 4, 25.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (480, 20, 5, 3.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (481, 20, 6, 52.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (482, 20, 7, 0.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (483, 20, 8, 7.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (484, 20, 9, 53.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (485, 20, 10, 1.5800, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (486, 20, 12, 299.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (487, 21, 1, 143.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (488, 21, 2, 20.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (489, 21, 3, 6.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (490, 21, 4, 1.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (491, 21, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (492, 21, 6, 6.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (493, 21, 7, 1.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (494, 21, 8, 11.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (495, 21, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (496, 21, 10, 0.4900, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (497, 21, 12, 271.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (498, 22, 1, 125.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (499, 22, 2, 19.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (500, 22, 3, 4.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (501, 22, 4, 2.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (502, 22, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (503, 22, 6, 9.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (504, 22, 7, 2.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (505, 22, 8, 9.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (506, 22, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (507, 22, 10, 0.2400, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (508, 22, 12, 140.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (509, 23, 1, 203.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (510, 23, 2, 18.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (511, 23, 3, 13.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (512, 23, 4, 1.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (513, 23, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (514, 23, 6, 10.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (515, 23, 7, 2.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (516, 23, 8, 22.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (517, 23, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (518, 23, 10, 0.2600, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (519, 23, 12, 145.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (520, 24, 1, 167.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (521, 24, 2, 19.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (522, 24, 3, 9.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (523, 24, 4, 1.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (524, 24, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (525, 24, 6, 9.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (526, 24, 7, 0.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (527, 24, 8, 48.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (528, 24, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (529, 24, 10, 0.0700, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (530, 24, 12, 260.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (531, 25, 1, 240.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (532, 25, 2, 15.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (533, 25, 3, 19.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (534, 25, 4, 0.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (535, 25, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (536, 25, 6, 12.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (537, 25, 7, 2.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (538, 25, 8, 52.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (539, 25, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (540, 25, 10, 0.2700, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (541, 25, 12, 191.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (542, 26, 1, 129.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (543, 26, 2, 19.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (544, 26, 3, 3.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (545, 26, 4, 5.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (546, 26, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (547, 26, 6, 6.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (548, 26, 7, 22.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (549, 26, 8, 4972.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (550, 26, 9, 20.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (551, 26, 10, 0.2900, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (552, 26, 12, 235.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (553, 27, 1, 108.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (554, 27, 2, 17.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (555, 27, 3, 2.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (556, 27, 4, 3.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (557, 27, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (558, 27, 6, 79.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (559, 27, 7, 1.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (560, 27, 8, 25.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (561, 27, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (562, 27, 10, 0.6800, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (563, 27, 12, 290.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (564, 28, 1, 93.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (565, 28, 2, 18.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (566, 28, 3, 0.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (567, 28, 4, 0.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (568, 28, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (569, 28, 6, 62.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (570, 28, 7, 1.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (571, 28, 8, 54.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (572, 28, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (573, 28, 10, 1.4600, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (574, 28, 12, 215.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (575, 29, 1, 109.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (576, 29, 2, 17.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (577, 29, 3, 4.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (578, 29, 4, 0.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (579, 29, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (580, 29, 6, 50.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (581, 29, 7, 1.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (582, 29, 8, 25.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (583, 29, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (584, 29, 10, 0.7600, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (585, 29, 12, 334.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (586, 30, 1, 13.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (587, 30, 2, 1.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (588, 30, 3, 0.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (589, 30, 4, 2.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (590, 30, 5, 0.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (591, 30, 6, 348.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (592, 30, 7, 4.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (593, 30, 8, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (594, 30, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (595, 30, 10, 0.8500, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (596, 30, 12, 761.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (597, 31, 1, 250.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (598, 31, 2, 43.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (599, 31, 3, 1.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (600, 31, 4, 44.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (601, 31, 5, 21.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (602, 31, 6, 422.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (603, 31, 7, 54.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (604, 31, 8, 228.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (605, 31, 9, 39.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (606, 31, 10, 6.9300, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (607, 31, 12, 1640.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (608, 32, 1, 103.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (609, 32, 2, 17.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (610, 32, 3, 2.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (611, 32, 4, 4.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (612, 32, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (613, 32, 6, 126.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (614, 32, 7, 2.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (615, 32, 8, 389.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (616, 32, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (617, 32, 10, 6.0900, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (618, 32, 12, 232.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (619, 33, 1, 78.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (620, 33, 2, 16.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (621, 33, 3, 0.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (622, 33, 4, 2.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (623, 33, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (624, 33, 6, 285.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (625, 33, 7, 13.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (626, 33, 8, 10.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (627, 33, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (628, 33, 10, 3.1400, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (629, 33, 12, 43.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (630, 34, 1, 144.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (631, 34, 2, 13.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (632, 34, 3, 8.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (633, 34, 4, 2.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (634, 34, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (635, 34, 6, 56.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (636, 34, 7, 2.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (637, 34, 8, 160.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (638, 34, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (639, 34, 10, 1.0300, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (640, 34, 12, 154.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (641, 35, 1, 180.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (642, 35, 2, 12.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (643, 35, 3, 13.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (644, 35, 4, 3.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (645, 35, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (646, 35, 6, 62.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (647, 35, 7, 2.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (648, 35, 8, 234.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (649, 35, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (650, 35, 10, 4.9800, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (651, 35, 12, 135.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (652, 36, 1, 54.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (653, 36, 2, 3.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (654, 36, 3, 3.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (655, 36, 4, 3.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (656, 36, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (657, 36, 6, 104.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (658, 36, 7, 0.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (659, 36, 8, 28.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (660, 36, 9, 1.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (661, 36, 10, 0.0300, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (662, 36, 12, 109.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (663, 37, 1, 70.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (664, 37, 2, 2.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (665, 37, 3, 3.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (666, 37, 4, 9.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (667, 37, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (668, 37, 6, 110.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (669, 37, 7, 0.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (670, 37, 8, 26.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (671, 37, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (672, 37, 10, 0.0300, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (673, 37, 12, 156.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (674, 38, 1, 346.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (675, 38, 2, 7.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (676, 38, 3, 0.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (677, 38, 4, 77.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (678, 38, 5, 0.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (679, 38, 6, 13.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (680, 38, 7, 0.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (681, 38, 8, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (682, 38, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (683, 38, 10, 0.0700, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (684, 38, 12, 86.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (685, 39, 1, 361.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (686, 39, 2, 9.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (687, 39, 3, 3.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (688, 39, 4, 75.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (689, 39, 5, 1.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (690, 39, 6, 41.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (691, 39, 7, 5.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (692, 39, 8, 17.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (693, 39, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (694, 39, 10, 3.6300, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (695, 39, 12, 284.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (696, 40, 1, 348.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (697, 40, 2, 7.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (698, 40, 3, 1.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (699, 40, 4, 78.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (700, 40, 5, 0.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (701, 40, 6, 26.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (702, 40, 7, 1.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (703, 40, 8, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (704, 40, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (705, 40, 10, 0.2500, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (706, 40, 12, 137.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (707, 41, 1, 365.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (708, 41, 2, 8.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (709, 41, 3, 3.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (710, 41, 4, 74.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (711, 41, 5, 8.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (712, 41, 6, 10.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (713, 41, 7, 1.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (714, 41, 8, 10.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (715, 41, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (716, 41, 10, 0.4200, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (717, 41, 12, 300.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (718, 42, 1, 377.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (719, 42, 2, 13.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (720, 42, 3, 6.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (721, 42, 4, 66.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (722, 42, 5, 10.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (723, 42, 6, 54.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (724, 42, 7, 4.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (725, 42, 8, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (726, 42, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (727, 42, 10, 0.0700, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (728, 42, 12, 356.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (729, 43, 1, 361.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (730, 43, 2, 12.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (731, 43, 3, 3.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (732, 43, 4, 71.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (733, 43, 5, 2.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (734, 43, 6, 42.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (735, 43, 7, 3.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (736, 43, 8, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (737, 43, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (738, 43, 10, 2.0800, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (739, 43, 12, 238.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (740, 44, 1, 381.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (741, 44, 2, 36.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (742, 44, 3, 15.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (743, 44, 4, 33.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (744, 44, 5, 10.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (745, 44, 6, 224.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (746, 44, 7, 7.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (747, 44, 8, 5.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (748, 44, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (749, 44, 10, 17.3600, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (750, 44, 12, 1377.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (751, 45, 1, 324.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (752, 45, 2, 20.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (753, 45, 3, 0.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (754, 45, 4, 63.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (755, 45, 5, 7.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (756, 45, 6, 74.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (757, 45, 7, 7.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (758, 45, 8, 13.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (759, 45, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (760, 45, 10, 0.5400, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (761, 45, 12, 860.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (762, 46, 1, 359.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (763, 46, 2, 35.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (764, 46, 3, 16.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (765, 46, 4, 34.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (766, 46, 5, 15.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (767, 46, 6, 191.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (768, 46, 7, 8.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (769, 46, 8, 22.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (770, 46, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (771, 46, 10, 18.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (772, 46, 12, 1503.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (773, 47, 1, 316.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (774, 47, 2, 21.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (775, 47, 3, 0.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (776, 47, 4, 62.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (777, 47, 5, 6.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (778, 47, 6, 81.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (779, 47, 7, 6.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (780, 47, 8, 3.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (781, 47, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (782, 47, 10, 10.9500, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (783, 47, 12, 787.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (784, 48, 1, 84.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (785, 48, 2, 6.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (786, 48, 3, 5.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (787, 48, 4, 3.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (788, 48, 5, 0.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (789, 48, 6, 164.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (790, 48, 7, 1.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (791, 48, 8, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (792, 48, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (793, 48, 10, 2.4400, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (794, 48, 12, 125.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (795, 49, 1, 31.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (796, 49, 2, 2.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (797, 49, 3, 1.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (798, 49, 4, 1.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (799, 49, 5, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (800, 49, 6, 10.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (801, 49, 7, 0.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (802, 49, 8, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (803, 49, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (804, 49, 10, 0.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (805, 49, 12, 48.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (806, 50, 1, 104.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (807, 50, 2, 8.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (808, 50, 3, 0.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (809, 50, 4, 19.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (810, 50, 5, 3.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (811, 50, 6, 16.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (812, 50, 7, 2.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (813, 50, 8, 25.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (814, 50, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (815, 50, 10, 0.8300, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (816, 50, 12, 476.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (817, 51, 1, 646.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (818, 51, 2, 14.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (819, 51, 3, 58.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (820, 51, 4, 19.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (821, 51, 5, 9.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (822, 51, 6, 56.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (823, 51, 7, 2.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (824, 51, 8, 1.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (825, 51, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (826, 51, 10, 43.2100, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (827, 51, 12, 385.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (828, 52, 1, 559.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (829, 52, 2, 19.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (830, 52, 3, 50.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (831, 52, 4, 23.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (832, 52, 5, 14.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (833, 52, 6, 780.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (834, 52, 7, 22.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (835, 52, 8, 9.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (836, 52, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (837, 52, 10, 50.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (838, 52, 12, 358.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (839, 53, 1, 567.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (840, 53, 2, 24.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (841, 53, 3, 49.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (842, 53, 4, 16.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (843, 53, 5, 8.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (844, 53, 6, 39.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (845, 53, 7, 1.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (846, 53, 8, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (847, 53, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (848, 53, 10, 18.0900, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (849, 53, 12, 705.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (850, 54, 1, 188.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (851, 54, 2, 4.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (852, 54, 3, 0.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (853, 54, 4, 42.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (854, 54, 5, 1.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (855, 54, 6, 17.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (856, 54, 7, 1.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (857, 54, 8, 32.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (858, 54, 9, 24.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (859, 54, 10, 2.5600, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (860, 54, 12, 442.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (861, 55, 1, 332.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (862, 55, 2, 17.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (863, 55, 3, 2.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (864, 55, 4, 64.5000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (865, 55, 5, 3.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (866, 55, 6, 97.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (867, 55, 7, 3.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (868, 55, 8, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (869, 55, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (870, 55, 10, 2.1700, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (871, 55, 12, 846.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (872, 56, 1, 352.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (873, 56, 2, 8.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (874, 56, 3, 0.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (875, 56, 4, 78.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (876, 56, 5, 0.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (877, 56, 6, 37.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (878, 56, 7, 6.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (879, 56, 8, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (880, 56, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (881, 56, 10, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (882, 56, 12, 60.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (883, 57, 1, 578.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (884, 57, 2, 21.1000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (885, 57, 3, 49.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (886, 57, 4, 19.7000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (887, 57, 5, 11.8000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (888, 57, 6, 248.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (889, 57, 7, 3.9000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (890, 57, 8, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (891, 57, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (892, 57, 10, 25.6300, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (893, 57, 12, 474.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (894, 58, 1, 698.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (895, 58, 2, 13.4000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (896, 58, 3, 70.6000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (897, 58, 4, 12.2000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (898, 58, 5, 4.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (899, 58, 6, 78.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (900, 58, 7, 4.3000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (901, 58, 8, 1.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (902, 58, 9, 0.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (903, 58, 10, 34.4800, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (904, 58, 12, 502.0000, '2026-04-04 19:57:27', '2026-04-04 19:57:27');
INSERT INTO `food_nutrients` VALUES (907, 59, 1, 17.0000, '2026-04-04 20:44:26', '2026-04-04 20:44:26');
INSERT INTO `food_nutrients` VALUES (908, 59, 2, 1.5000, '2026-04-04 20:44:26', '2026-04-04 20:44:26');
INSERT INTO `food_nutrients` VALUES (909, 59, 3, 0.1000, '2026-04-04 20:44:26', '2026-04-04 20:44:26');
INSERT INTO `food_nutrients` VALUES (910, 59, 4, 3.2000, '2026-04-04 20:44:26', '2026-04-04 20:44:26');
INSERT INTO `food_nutrients` VALUES (911, 59, 5, 1.0000, '2026-04-04 20:44:26', '2026-04-04 20:44:26');
INSERT INTO `food_nutrients` VALUES (912, 59, 6, 45.0000, '2026-04-04 20:44:26', '2026-04-04 20:44:26');
INSERT INTO `food_nutrients` VALUES (913, 59, 7, 0.7000, '2026-04-04 20:44:26', '2026-04-04 20:44:26');
INSERT INTO `food_nutrients` VALUES (914, 59, 8, 20.0000, '2026-04-04 20:44:26', '2026-04-04 20:44:26');
INSERT INTO `food_nutrients` VALUES (915, 60, 1, 28.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (916, 60, 2, 2.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (917, 60, 3, 0.3000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (918, 60, 4, 4.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (919, 60, 5, 1.7000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (920, 60, 6, 66.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (921, 60, 7, 2.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (922, 60, 8, 487.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (923, 60, 9, 32.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (924, 60, 10, 1.7400, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (925, 60, 12, 311.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (926, 61, 1, 16.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (927, 61, 2, 0.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (928, 61, 3, 0.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (929, 61, 4, 3.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (930, 61, 5, 1.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (931, 61, 6, 48.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (932, 61, 7, 0.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (933, 61, 8, 10.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (934, 61, 9, 12.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (935, 61, 10, 0.2500, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (936, 61, 12, 260.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (937, 62, 1, 15.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (938, 62, 2, 1.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (939, 62, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (940, 62, 4, 2.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (941, 62, 5, 0.7000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (942, 62, 6, 34.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (943, 62, 7, 0.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (944, 62, 8, 298.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (945, 62, 9, 10.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (946, 62, 10, 1.0200, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (947, 62, 12, 170.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (948, 63, 1, 15.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (949, 63, 2, 1.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (950, 63, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (951, 63, 4, 2.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (952, 63, 5, 0.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (953, 63, 6, 70.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (954, 63, 7, 1.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (955, 63, 8, 300.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (956, 63, 9, 20.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (957, 63, 10, 0.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (958, 63, 12, 100.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (959, 64, 1, 29.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (960, 64, 2, 2.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (961, 64, 3, 0.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (962, 64, 4, 4.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (963, 64, 5, 1.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (964, 64, 6, 42.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (965, 64, 7, 1.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (966, 64, 8, 235.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (967, 64, 9, 24.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (968, 64, 10, 0.9600, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (969, 64, 12, 247.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (970, 65, 1, 31.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (971, 65, 2, 1.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (972, 65, 3, 0.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (973, 65, 4, 6.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (974, 65, 5, 1.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (975, 65, 6, 101.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (976, 65, 7, 2.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (977, 65, 8, 193.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (978, 65, 9, 48.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (979, 65, 10, 0.7000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (980, 65, 12, 272.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (981, 66, 1, 20.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (982, 66, 2, 1.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (983, 66, 3, 0.3000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (984, 66, 4, 3.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (985, 66, 5, 1.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (986, 66, 6, 99.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (987, 66, 7, 1.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (988, 66, 8, 224.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (989, 66, 9, 25.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (990, 66, 10, 1.0500, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (991, 66, 12, 230.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (992, 67, 1, 21.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (993, 67, 2, 1.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (994, 67, 3, 0.3000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (995, 67, 4, 3.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (996, 67, 5, 1.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (997, 67, 6, 73.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (998, 67, 7, 2.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (999, 67, 8, 252.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1000, 67, 9, 18.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1001, 67, 10, 0.9200, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1002, 67, 12, 220.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1003, 68, 1, 34.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1004, 68, 2, 4.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1005, 68, 3, 0.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1006, 68, 4, 6.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1007, 68, 5, 1.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1008, 68, 6, 67.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1009, 68, 7, 1.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1010, 68, 8, 1202.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1011, 68, 9, 110.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1012, 68, 10, 0.9100, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1013, 68, 12, 170.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1014, 69, 1, 24.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1015, 69, 2, 2.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1016, 69, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1017, 69, 4, 4.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1018, 69, 5, 1.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1019, 69, 6, 23.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1020, 69, 7, 0.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1021, 69, 8, 5.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1022, 69, 9, 61.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1023, 69, 10, 0.4300, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1024, 69, 12, 200.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1025, 70, 1, 15.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1026, 70, 2, 0.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1027, 70, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1028, 70, 4, 2.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1029, 70, 5, 0.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1030, 70, 6, 24.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1031, 70, 7, 0.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1032, 70, 8, 15.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1033, 70, 9, 9.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1034, 70, 10, 0.4600, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1035, 70, 12, 102.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1036, 71, 1, 22.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1037, 71, 2, 1.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1038, 71, 3, 0.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1039, 71, 4, 4.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1040, 71, 5, 1.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1041, 71, 6, 18.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1042, 71, 7, 0.7000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1043, 71, 8, 10.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1044, 71, 9, 56.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1045, 71, 10, 0.8500, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1046, 71, 12, 256.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1047, 72, 1, 20.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1048, 72, 2, 1.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1049, 72, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1050, 72, 4, 4.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1051, 72, 5, 0.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1052, 72, 6, 14.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1053, 72, 7, 0.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1054, 72, 8, 15.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1055, 72, 9, 5.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1056, 72, 10, 0.2200, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1057, 72, 12, 115.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1058, 73, 1, 26.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1059, 73, 2, 0.7000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1060, 73, 3, 0.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1061, 73, 4, 6.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1062, 73, 5, 0.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1063, 73, 6, 16.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1064, 73, 7, 0.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1065, 73, 8, 148.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1066, 73, 9, 8.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1067, 73, 10, 0.3600, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1068, 73, 12, 145.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1069, 74, 1, 18.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1070, 74, 2, 0.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1071, 74, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1072, 74, 4, 3.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1073, 74, 5, 0.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1074, 74, 6, 17.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1075, 74, 7, 0.3000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1076, 74, 8, 3.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1077, 74, 9, 5.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1078, 74, 10, 0.3000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1079, 74, 12, 92.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1080, 75, 1, 18.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1081, 75, 2, 0.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1082, 75, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1083, 75, 4, 4.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1084, 75, 5, 0.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1085, 75, 6, 10.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1086, 75, 7, 0.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1087, 75, 8, 92.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1088, 75, 9, 19.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1089, 75, 10, 0.5700, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1090, 75, 12, 163.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1091, 76, 1, 23.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1092, 76, 2, 1.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1093, 76, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1094, 76, 4, 5.3000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1095, 76, 5, 1.3000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1096, 76, 6, 24.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1097, 76, 7, 0.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1098, 76, 8, 8.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1099, 76, 9, 5.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1100, 76, 10, 1.1300, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1101, 76, 12, 142.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1102, 77, 1, 22.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1103, 77, 2, 1.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1104, 77, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1105, 77, 4, 5.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1106, 77, 5, 1.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1107, 77, 6, 14.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1108, 77, 7, 0.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1109, 77, 8, 57.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1110, 77, 9, 72.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1111, 77, 10, 0.5500, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1112, 77, 12, 142.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1113, 78, 1, 39.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1114, 78, 2, 1.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1115, 78, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1116, 78, 4, 8.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1117, 78, 5, 1.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1118, 78, 6, 32.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1119, 78, 7, 0.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1120, 78, 8, 688.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1121, 78, 9, 13.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1122, 78, 10, 0.4100, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1123, 78, 12, 190.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1124, 79, 1, 16.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1125, 79, 2, 0.7000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1126, 79, 3, 0.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1127, 79, 4, 4.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1128, 79, 5, 1.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1129, 79, 6, 36.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1130, 79, 7, 0.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1131, 79, 8, 3.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1132, 79, 9, 19.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1133, 79, 10, 0.9200, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1134, 79, 12, 173.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1135, 80, 1, 18.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1136, 80, 2, 0.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1137, 80, 3, 0.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1138, 80, 4, 4.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1139, 80, 5, 0.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1140, 80, 6, 27.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1141, 80, 7, 0.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1142, 80, 8, 0.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1143, 80, 9, 15.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1144, 80, 10, 0.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1145, 80, 12, 154.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1146, 81, 1, 77.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1147, 81, 2, 2.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1148, 81, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1149, 81, 4, 17.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1150, 81, 5, 0.7000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1151, 81, 6, 8.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1152, 81, 7, 0.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1153, 81, 8, 1.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1154, 81, 9, 27.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1155, 81, 10, 0.3400, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1156, 81, 12, 271.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1157, 82, 1, 57.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1158, 82, 2, 1.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1159, 82, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1160, 82, 4, 12.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1161, 82, 5, 0.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1162, 82, 6, 16.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1163, 82, 7, 0.3000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1164, 82, 8, 3.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1165, 82, 9, 5.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1166, 82, 10, 0.2600, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1167, 82, 12, 213.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1168, 83, 1, 70.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1169, 83, 2, 1.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1170, 83, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1171, 83, 4, 16.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1172, 83, 5, 1.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1173, 83, 6, 39.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1174, 83, 7, 1.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1175, 83, 8, 3.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1176, 83, 9, 44.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1177, 83, 10, 0.7300, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1178, 83, 12, 243.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1179, 84, 1, 20.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1180, 84, 2, 1.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1181, 84, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1182, 84, 4, 4.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1183, 84, 5, 1.9000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1184, 84, 6, 13.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1185, 84, 7, 1.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1186, 84, 8, 158.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1187, 84, 9, 25.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1188, 84, 10, 0.1600, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1189, 84, 12, 210.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1190, 85, 1, 18.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1191, 85, 2, 2.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1192, 85, 3, 0.1000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1193, 85, 4, 3.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1194, 85, 5, 0.8000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1195, 85, 6, 9.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1196, 85, 7, 0.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1197, 85, 8, 3.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1198, 85, 9, 6.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1199, 85, 10, 0.1900, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1200, 85, 12, 68.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1201, 86, 1, 26.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1202, 86, 2, 2.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1203, 86, 3, 0.3000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1204, 86, 4, 5.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1205, 86, 5, 3.3000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1206, 86, 6, 2.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1207, 86, 7, 0.3000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1208, 86, 8, 3.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1209, 86, 9, 1.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1210, 86, 10, 0.4500, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1211, 86, 12, 200.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1212, 87, 1, 32.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1213, 87, 2, 2.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1214, 87, 3, 0.4000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1215, 87, 4, 6.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1216, 87, 5, 2.7000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1217, 87, 6, 1.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1218, 87, 7, 0.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1219, 87, 8, 0.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1220, 87, 9, 2.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1221, 87, 10, 0.2600, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1222, 87, 12, 195.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1223, 88, 1, 25.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1224, 88, 2, 1.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1225, 88, 3, 0.2000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1226, 88, 4, 6.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1227, 88, 5, 2.6000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1228, 88, 6, 34.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1229, 88, 7, 5.5000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1230, 88, 8, 5.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1231, 88, 9, 1.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1232, 88, 10, 7.5100, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `food_nutrients` VALUES (1233, 88, 12, 52.0000, '2026-04-04 20:59:07', '2026-04-04 20:59:07');

-- ----------------------------
-- Table structure for foods
-- ----------------------------
DROP TABLE IF EXISTS `foods`;
CREATE TABLE `foods`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '食材ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '食材名称',
  `category_id` bigint NULL DEFAULT NULL COMMENT '分类ID',
  `scientific_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '学名',
  `origin` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '产地',
  `season` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '时令季节',
  `shelf_life` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '保质期',
  `suitable_people` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '适宜人群',
  `taboo_people` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '禁忌人群',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '食材描述',
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图片URL',
  `barcode` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '条形码',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态(0-下架,1-正常)',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE,
  INDEX `idx_name`(`name` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 89 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '食材表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of foods
-- ----------------------------
INSERT INTO `foods` VALUES (1, '菠菜', 1, 'Spinacia oleracea', '中国', '春季', '3-5天', '血虚体质、阴虚体质、便秘者', '脾胃虚寒、腹泻者、肾结石患者', '【性味归经】甘凉，归肝、胃、大肠经。\n【功效作用】滋阴平肝，润肠通便，补血止血。富含铁元素，有助于改善贫血；含丰富维生素A，有益视力；膳食纤维促进肠道蠕动。\n【适宜体质】血虚体质（面色苍白、头晕眼花）、阴虚体质（口干舌燥、五心烦热）、肠燥便秘者。\n【食疗应用】适宜与猪肝同炒补血；与粉丝凉拌清热；与鸡蛋做汤滋阴。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (2, '白萝卜', 1, 'Raphanus sativus', '中国', '秋冬', '7-10天', '痰湿体质、食积腹胀、咳嗽痰多者', '脾胃虚寒、气虚体质、服用人参者', '【性味归经】辛甘凉，归肺、胃经。\n【功效作用】清热生津，凉血止血，下气宽中，消食化痰。被誉为\"小人参\"，能促进消化，化痰止咳，解毒生津。\n【适宜体质】痰湿体质（形体肥胖、口黏痰多）、食积不化、肺热咳嗽痰多者。\n【食疗应用】与羊肉同炖可中和羊肉热性；与蜂蜜同食润肺止咳；与海带同煮软坚散结。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (3, '山药', 1, 'Dioscorea opposita', '河南焦作', '秋冬', '15-30天', '气虚体质、脾虚体质、肾虚体质、平和体质', '湿热体质、实热便秘者', '【性味归经】甘平，归脾、肺、肾经。\n【功效作用】补脾养胃，生津益肺，补肾涩精。药食同源之上品，既能补气又能养阴，补而不滞，温而不燥。\n【适宜体质】气虚体质（气短乏力）、脾虚久泻、肺虚咳嗽、肾虚遗精、消渴（糖尿病）患者。\n【食疗应用】与枸杞同煮粥补肝肾；与莲子同炖健脾止泻；与排骨同煲补气血。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (4, '苦瓜', 1, 'Momordica charantia', '中国南方', '夏季', '3-5天', '湿热体质、阴虚体质、糖尿病患者', '阳虚体质、脾胃虚寒、孕妇', '【性味归经】苦甘寒，归心、脾、肺经。\n【功效作用】清热解暑，明目解毒，降血糖。含苦瓜苷类似胰岛素物质，有助于降低血糖；清热解毒功效显著。\n【适宜体质】湿热体质（面垢油光、口苦口干）、阴虚火旺、暑热烦渴、目赤肿痛、糖尿病患者。\n【食疗应用】与鸡蛋同炒清热明目；与排骨煲汤清暑解热；与绿茶同饮清热降火。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (5, '冬瓜', 1, 'Benincasa hispida', '中国', '夏季', '7-10天', '湿热体质、痰湿体质、水肿肥胖者', '脾胃虚寒、阳虚体质、经期女性', '【性味归经】甘淡微寒，归肺、大肠、小肠、膀胱经。\n【功效作用】清热利水，消肿解毒，生津除烦。利水消肿而不伤正气，减肥降脂，是夏季消暑佳品。\n【适宜体质】湿热体质、痰湿体质（肥胖水肿）、暑热口渴、小便不利、高血压、肥胖者。\n【食疗应用】与薏米同煮利湿消肿；与海带同煲软坚散结；与排骨炖汤清热补虚。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (6, '韭菜', 1, 'Allium tuberosum', '中国', '春季', '3-4天', '阳虚体质、肾阳虚、寒性痛经者', '阴虚火旺、湿热体质、眼疾患者', '【性味归经】辛温，归肝、胃、肾经。\n【功效作用】补肾助阳，温中开胃，行气活血。被称为\"起阳草\"，有温补肝肾、壮阳固精之效；含丰富膳食纤维促进排便。\n【适宜体质】阳虚体质（畏寒肢冷）、肾阳虚（腰膝酸软、阳痿早泄）、寒性痛经、腹中冷痛者。\n【食疗应用】与鸡蛋同炒温肾助阳；与虾仁同炒补肾壮阳；与猪血同煮养血通便。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (7, '西红柿', 1, 'Solanum lycopersicum', '中国', '夏季', '5-7天', '阴虚体质、热性体质、高血压患者', '脾胃虚寒、空腹、未成熟者', '【性味归经】酸甘微寒，归肝、胃、肺经。\n【功效作用】生津止渴，清热解毒，凉血平肝。富含番茄红素抗氧化；维生素C含量高；有助降低血压、保护心血管。\n【适宜体质】阴虚体质、热病烦渴、高血压、眼底出血、暑热消渴者。\n【食疗应用】与鸡蛋同炒滋阴养血；与牛肉同炖补血强筋；生食清热解暑（脾胃虚寒者慎）。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (8, '胡萝卜', 1, 'Daucus carota', '中国', '秋冬', '10-15天', '血虚体质、肝虚目暗、皮肤干燥者', '脾胃虚寒、泄泻者适量', '【性味归经】甘平，归肺、脾经。\n【功效作用】健脾和中，养肝明目，化痰止咳。富含胡萝卜素转化为维生素A，保护视力；增强免疫力；滋润皮肤。\n【适宜体质】肝血不足（视力模糊、夜盲）、脾虚食少、咳嗽痰多、皮肤干燥者。\n【食疗应用】与羊肉同炖温补气血；与猪肝同炒养血明目；与大米煮粥健脾和胃。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (10, '香菇', 1, 'Lentinula edodes', '中国', '四季', '5-7天（鲜）', '气虚体质、体质虚弱、癌症患者辅助', '痛风患者、脾胃虚寒者适量', '【性味归经】甘平，归肝、胃经。\n【功效作用】扶正补虚，健脾开胃，化痰理气。含香菇多糖增强免疫力；降血脂；抗肿瘤辅助作用。\n【适宜体质】气虚体质、体虚乏力、食欲不振、高血压、高血脂、肿瘤患者辅助食疗。\n【食疗应用】与鸡肉同炖补气养血；与油菜同炒健脾开胃；与豆腐同煮清热解毒。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (11, '苹果', 2, 'Malus domestica', '中国', '秋季', '15-30天', '平和体质、气虚体质、便秘者', '脾胃虚寒、糖尿病患者适量', '【性味归经】甘酸凉，归脾、肺经。\n【功效作用】生津润肺，除烦解暑，开胃醒酒，止泻通便。富含果胶促进消化；调节血糖；降低胆固醇；宁神安眠。\n【适宜体质】平和体质、气虚体质、津伤口渴、脾虚泄泻（熟食）、热病心烦、便秘者。\n【食疗应用】生食清热生津；蒸熟吃止泻健脾；与银耳同煮润肺养颜。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (12, '梨', 2, 'Pyrus spp.', '中国', '秋季', '7-15天', '阴虚体质、肺燥咳嗽、热病津伤者', '脾胃虚寒、阳虚体质、腹泻者', '【性味归经】甘微酸凉，归肺、胃经。\n【功效作用】生津润燥，清热化痰，止咳除烦。被誉为\"天然矿泉水\"，润肺止咳效果显著；解酒毒；降血压。\n【适宜体质】阴虚体质、肺燥干咳、热病津伤、烦渴消渴、目赤肿痛、便秘者。\n【食疗应用】与冰糖川贝同炖治干咳；与银耳同煮滋阴润肺；榨汁清热解酒。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (13, '香蕉', 2, 'Musa nana', '南方热带', '四季', '3-5天', '阴虚体质、肠燥便秘、高血压者', '脾胃虚寒、阳虚体质、糖尿病患者', '【性味归经】甘寒，归肺、大肠经。\n【功效作用】清热润肠，解毒养胃，降压止血。富含钾元素调节血压；膳食纤维润肠通便；缓和胃酸保护胃黏膜。\n【适宜体质】阴虚体质、热病烦渴、肠燥便秘、痔疮出血、高血压、胃溃疡者。\n【食疗应用】与牛奶同打汁润肠通便；与燕麦同煮粥养胃；烤熟吃可缓和寒性。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (14, '葡萄', 2, 'Vitis vinifera', '新疆', '秋季', '7-10天', '气血两虚、肾虚腰酸、神经衰弱者', '脾胃虚寒、糖尿病患者、肥胖者适量', '【性味归经】甘酸平，归肺、脾、肾经。\n【功效作用】补气血，强筋骨，利小便，安胎。富含抗氧化物质抗衰老；补肝肾益气血；改善神经衰弱。\n【适宜体质】气血两虚（面色苍白、乏力）、肾虚腰酸、风湿痹痛、胎动不安、神经衰弱者。\n【食疗应用】与枸杞同泡酒补肝肾；与桂圆同煮补血安神；鲜食生津止渴。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (15, '龙眼', 2, 'Dimocarpus longan', '福建广东', '夏季', '5-7天（鲜）', '心脾两虚、气血不足、失眠健忘者', '湿热体质、阴虚火旺、糖尿病患者', '【性味归经】甘温，归心、脾经。\n【功效作用】补益心脾，养血安神，益智宁心。滋补佳品，改善失眠健忘；补血养颜；增强体质。\n【适宜体质】心脾两虚（心悸失眠、健忘）、气血不足（面色萎黄）、产后体虚、年老体弱者。\n【食疗应用】与红枣同煮补血安神；与莲子同炖养心安神；与鸡肉同炖温补气血。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (16, '西瓜', 2, 'Citrullus lanatus', '新疆宁夏', '夏季', '3-5天', '实热体质、暑热烦渴、高血压者', '脾胃虚寒、阳虚体质、糖尿病患者', '【性味归经】甘寒，归心、胃、膀胱经。\n【功效作用】清热解暑，除烦止渴，利尿消肿。夏季解暑圣品；生津止渴；利小便降血压；解酒毒。\n【适宜体质】实热体质、暑热烦渴、热病伤津、小便不利、高血压、醉酒者。\n【食疗应用】鲜食清热解暑；榨汁饮生津止渴；皮（西瓜翠衣）煮水利尿消肿。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (17, '柚子', 2, 'Citrus maxima', '福建广东', '秋季', '15-30天', '痰湿体质、食积腹胀、咳嗽痰多者', '脾胃虚寒、阳虚体质、服药期间', '【性味归经】甘酸寒，归胃、肺经。\n【功效作用】消食化痰，理气散结，解酒毒。富含维生素C增强免疫力；化痰消食；降低血糖；减肥瘦身。\n【适宜体质】痰湿体质、食积不化、咳嗽痰多、饮酒过量、肥胖、糖尿病患者。\n【食疗应用】果肉消食化痰；皮（化橘红）理气宽中；与蜂蜜同煮润肺止咳。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (18, '猕猴桃', 2, 'Actinidia chinensis', '陕西四川', '秋季', '7-15天', '热性体质、消化不良、高血压者', '脾胃虚寒、阳虚体质、腹泻者', '【性味归经】酸甘寒，归胃、膀胱经。\n【功效作用】解热止渴，通淋下石，和胃降逆。维生素C含量极高；促进消化；降低胆固醇；抗氧化抗衰老。\n【适宜体质】热性体质、烦热口渴、消化不良、食欲不振、高血压、尿路结石者。\n【食疗应用】鲜食清热生津；与酸奶同食助消化；与蜂蜜同打汁润肠通便。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (19, '红枣', 2, 'Ziziphus jujuba', '新疆山西', '秋季', '30-60天', '气血两虚、脾胃虚弱、失眠多梦者', '湿热体质、痰湿体质、糖尿病患者', '【性味归经】甘温，归脾、胃、心经。\n【功效作用】补中益气，养血安神，缓和药性。补血圣品；健脾和胃；养心安神；增强免疫力。\n【适宜体质】气血两虚、脾胃虚弱（食少便溏）、血虚萎黄、心悸失眠、更年期综合征者。\n【食疗应用】与桂圆同煮补血安神；与生姜同煮温中散寒；与小米煮粥健脾和胃。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (20, '山楂', 2, 'Crataegus pinnatifida', '山东河北', '秋季', '15-30天', '食积不化、血瘀痛经、高血脂者', '胃酸过多、胃溃疡、孕妇、空腹', '【性味归经】酸甘微温，归脾、胃、肝经。\n【功效作用】消食化积，活血散瘀，降脂降压。消肉食积滞特效；活血化瘀；降血脂血压；强心扩血管。\n【适宜体质】食积不化（尤其肉食）、血瘀痛经、产后瘀阻、高血脂、高血压、冠心病者。\n【食疗应用】与红糖同煮活血化瘀；与陈皮同煮消食化痰；与荷叶同煮降脂减肥。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (21, '猪肉', 3, 'Sus scrofa domesticus', '中国', '四季', '冷藏3-5天', '阴虚体质、血虚体质、燥咳便秘者', '湿热体质、痰湿体质、肥胖者适量', '【性味归经】甘咸平，归脾、胃、肾经。\n【功效作用】滋阴润燥，补中益气，养血填精。滋阴作用优于牛羊；补肾养血；滋润肌肤；缓解燥咳。\n【适宜体质】阴虚体质（五心烦热）、血虚体质（面色萎黄）、热病伤津、燥咳便秘、产后血虚者。\n【食疗应用】与百合同炖润肺止咳；与海带同煮软坚散结；与莲藕同煲滋阴养血。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (22, '牛肉', 3, 'Bos taurus', '内蒙古', '四季', '冷藏3-5天', '气虚体质、阳虚体质、血虚体弱者', '湿热体质、热性体质、疮疡患者', '【性味归经】甘温，归脾、胃经。\n【功效作用】补脾胃，益气血，强筋骨。补气养血作用强；增强体质；促进生长发育；修复组织。\n【适宜体质】气虚体质（乏力气短）、阳虚体质（畏寒肢冷）、血虚萎黄、腰膝酸软、术后体虚者。\n【食疗应用】与番茄同炖补血强筋；与萝卜同炖消食化痰；与枸杞同煲补肝肾。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (23, '羊肉', 3, 'Capra hircus/Ovis aries', '内蒙古新疆', '冬季', '冷藏3-5天', '阳虚体质、脾胃虚寒、产后虚寒者', '阴虚火旺、热性体质、感冒发热者', '【性味归经】甘热，归脾、肾经。\n【功效作用】温中暖肾，益气补虚，开胃健力。冬季进补首选；温阳散寒；补肾壮阳；抗寒补虚。\n【适宜体质】阳虚体质（畏寒肢冷）、脾胃虚寒（腹痛腹泻）、肾阳虚（阳痿早泄）、产后虚寒、冬季畏寒者。\n【食疗应用】与当归同煮温补血虚；与萝卜同炖中和热性；与生姜同煲温中散寒。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (24, '鸡肉', 3, 'Gallus gallus domesticus', '中国', '四季', '冷藏2-3天', '气虚体质、阳虚体质、产后体虚者', '热性体质、阴虚火旺、感冒发热者', '【性味归经】甘温，归脾、胃经。\n【功效作用】温中益气，补精填髓，健脾胃。补气作用温和；易消化吸收；增强体质；促进恢复。\n【适宜体质】气虚体质、阳虚体质、脾胃虚弱、产后体虚、病后恢复、年老体弱者。\n【食疗应用】与黄芪同炖补气升阳；与当归同煮补血活血；与香菇同炖扶正补虚。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (25, '鸭肉', 3, 'Anas platyrhynchos domesticus', '中国', '夏季', '冷藏2-3天', '阴虚体质、热性体质、水肿者', '阳虚体质、脾胃虚寒、腹泻者', '【性味归经】甘咸凉，归脾、胃、肺、肾经。\n【功效作用】滋阴养胃，利水消肿，补虚除热。滋阴不燥；清虚热；利水消肿；适合夏季食用。\n【适宜体质】阴虚体质（五心烦热）、热病伤阴、水肿、盗汗、低热、夏季暑热者。\n【食疗应用】与冬瓜同炖利水消肿；与海带同煲软坚散结；与山药同煮滋阴健脾。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (26, '猪肝', 3, 'Sus scrofa', '中国', '四季', '冷藏1-2天', '血虚体质、肝血不足、夜盲者', '高胆固醇、高血压、湿热体质者', '【性味归经】甘苦温，归肝经。\n【功效作用】补肝明目，养血补血。富含铁质补血；维生素A丰富明目；改善贫血；滋养肝血。\n【适宜体质】血虚体质（面色苍白、头晕）、肝血不足（视力模糊、夜盲）、产后血虚、贫血者。\n【食疗应用】与菠菜同炒补血明目；与枸杞同煮补肝养血；与菊花同炖清肝明目。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (27, '鲫鱼', 4, 'Carassius auratus', '中国淡水', '四季', '鲜活或冷藏2天', '脾虚水肿、产后缺乳、体虚者', '痛风患者、过敏体质', '【性味归经】甘平，归脾、胃、大肠经。\n【功效作用】健脾利湿，和中开胃，活血通络，下乳。健脾利湿不伤正；促进乳汁分泌；利水消肿；补虚。\n【适宜体质】脾虚水肿、食欲不振、产后缺乳、体虚乏力、慢性肾炎水肿者。\n【食疗应用】与豆腐同煮健脾利湿；与木瓜同煲下乳；与赤小豆同炖利水消肿。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (28, '虾', 4, 'Macrobrachium/Fenneropenaeus', '沿海', '夏季', '冷藏1-2天', '肾虚阳痿、产后缺乳、体虚者', '过敏体质、痛风患者、皮肤疮疡', '【性味归经】甘咸温，归肝、肾经。\n【功效作用】补肾壮阳，通乳抗毒，养血固精。温补肾阳；促进乳汁分泌；增强免疫力；通经络。\n【适宜体质】肾阳虚（阳痿早泄、腰膝酸软）、产后缺乳、气血不足、筋骨疼痛者。\n【食疗应用】与韭菜同炒温肾助阳；与豆腐同煮补钙；与枸杞同炖补肝肾。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (29, '鲤鱼', 4, 'Cyprinus carpio', '中国淡水', '四季', '鲜活或冷藏2天', '脾虚水肿、产后缺乳、咳嗽气喘者', '风热感冒、过敏体质、疮疡患者', '【性味归经】甘平，归脾、肾经。\n【功效作用】健脾和胃，利水消肿，通乳安胎，止咳下气。利水消肿作用显著；促进乳汁分泌；安胎；止咳。\n【适宜体质】脾虚水肿、小便不利、产后缺乳、胎动不安、咳嗽气喘者。\n【食疗应用】与赤小豆同煮利水消肿；与冬瓜同炖清热利水；与陈皮同煮理气健脾。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (30, '海带', 4, 'Saccharina japonica', '沿海', '四季', '干品长期', '痰湿体质、甲状腺肿、高血压者', '脾胃虚寒、甲亢患者、孕妇适量', '【性味归经】咸寒，归肝、胃、肾经。\n【功效作用】软坚散结，消痰利水，降压降脂。富含碘预防甲状腺肿；软坚散结；降血压血脂；排毒。\n【适宜体质】痰湿体质、瘿瘤（甲状腺肿）、淋巴结肿大、高血压、高血脂、水肿者。\n【食疗应用】与豆腐同煮清热解毒；与排骨同炖软坚散结；与绿豆同煲清热利水。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (31, '紫菜', 4, 'Porphyra spp.', '沿海', '四季', '干品长期', '甲状腺肿、咳嗽痰多、高血压者', '脾胃虚寒、甲亢患者、腹痛便溏者', '【性味归经】甘咸寒，归肺、脾、膀胱经。\n【功效作用】化痰软坚，利水消肿，补肾养心。富含碘和钙；软坚散结；养心除烦；降血压。\n【适宜体质】瘿瘤（甲状腺肿）、咳嗽痰多、水肿、高血压、心悸失眠者。\n【食疗应用】做汤清热化痰；与鸡蛋同煮滋阴养血；与豆腐同煲清热解毒。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (32, '螃蟹', 4, 'Eriocheir sinensis', '阳澄湖', '秋季', '鲜活或冷藏1-2天', '阴虚体质、跌打损伤、产后瘀阻者', '脾胃虚寒、阳虚体质、孕妇、过敏体质', '【性味归经】咸寒，归肝、胃经。\n【功效作用】清热滋阴，活血续伤，利湿退黄。滋阴清热；活血化瘀；通经络；解毒。\n【适宜体质】阴虚体质、跌打损伤、骨折瘀肿、产后瘀阻、湿热黄疸者。\n【食疗应用】与生姜同蒸温中散寒；与黄酒同食活血驱寒；与紫苏同煮解鱼蟹毒。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (33, '海参', 4, 'Apostichopus japonicus', '辽宁山东', '四季', '干品长期', '精血亏虚、肾虚阳痿、产后体虚者', '脾胃虚寒、痰湿体质、腹泻者', '【性味归经】甘咸温，归肾、心经。\n【功效作用】补肾益精，养血润燥，止血。滋补佳品；补肾壮阳；养血润燥；促进伤口愈合。\n【适宜体质】精血亏虚、肾虚阳痿、梦遗、尿频、产后体虚、术后恢复、年老体弱者。\n【食疗应用】与枸杞同炖补肝肾；与鸡肉同煲温中补虚；与小米同煮粥养血润燥。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (34, '鸡蛋', 5, 'Gallus gallus', '中国', '四季', '冷藏30天', '平和体质、气血两虚、阴虚燥咳者', '湿热体质、高血脂、胆囊炎患者适量', '【性味归经】甘平，归肺、脾、胃经。\n【功效作用】滋阴润燥，养血安胎，清热解毒。完全蛋白质来源；滋阴养血；安神益智；补中益气。\n【适宜体质】平和体质、气血两虚、阴虚燥咳、胎动不安、产后体虚、营养不良者。\n【食疗应用】与枸杞同煮补肝肾；与银耳同炖滋阴润肺；与红糖同煮补血活血（产妇）。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (35, '鸭蛋', 5, 'Anas platyrhynchos', '中国', '四季', '冷藏30天', '阴虚火旺、咳嗽痰少、咽干口渴者', '脾胃虚寒、阳虚体质、腹泻者', '【性味归经】甘咸凉，归肺、大肠经。\n【功效作用】滋阴清肺，止咳止痢。滋阴作用强于鸡蛋；清肺热；止咳嗽；解疮毒。\n【适宜体质】阴虚火旺、肺热咳嗽、咽喉肿痛、泻痢、疮毒者。\n【食疗应用】与银耳同煮滋阴润肺；与百合同炖清心安神；腌制咸鸭蛋养阴清肺。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (36, '牛奶', 5, 'Bos taurus', '中国', '四季', '冷藏7天', '阴虚体质、血虚体质、年老体虚者', '脾胃虚寒、乳糖不耐受、痰湿体质', '【性味归经】甘平，归肺、胃、心经。\n【功效作用】补虚损，益肺胃，生津润肠，养血解毒。完全营养食品；补钙佳品；滋阴润燥；安神助眠。\n【适宜体质】阴虚体质、血虚体质、年老体虚、产后血虚、消渴（糖尿病）、便秘者。\n【食疗应用】与燕麦同煮健脾养胃；与蜂蜜同饮润肠通便；与生姜同煮温中散寒（虚寒者）。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (37, '酸奶', 5, '发酵乳制品', '中国', '四季', '冷藏21天', '消化不良、乳糖不耐受、便秘者', '脾胃虚寒、阳虚体质、空腹时', '【性味归经】甘酸平，归心、肺、胃经。\n【功效作用】生津止渴，润肠通便，开胃消食，补钙。益生菌调节肠道；易消化吸收；增强免疫力；美容养颜。\n【适宜体质】消化不良、乳糖不耐受、便秘、高血压、骨质疏松、美容养颜者。\n【食疗应用】与水果同食助消化；与燕麦同吃增加饱腹感；与蜂蜜同饮润肠通便。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (38, '大米', 6, 'Oryza sativa', '中国', '四季', '12个月', '平和体质、脾胃虚弱、津伤口渴者', '糖尿病患者适量', '【性味归经】甘平，归脾、胃经。\n【功效作用】补中益气，健脾和胃，除烦渴，止泻痢。五谷为养之首；健脾养胃；补充能量；缓和药性。\n【适宜体质】平和体质、脾胃虚弱（食少纳呆）、津伤口渴、腹泻、病后体虚者。\n【食疗应用】煮粥养胃生津；炒焦米止泻；与山药同煮健脾益胃。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (39, '小米', 6, 'Setaria italica', '山西陕西', '四季', '12个月', '脾胃虚弱、失眠多梦、产后体虚者', '气滞体质、小便清长者适量', '【性味归经】甘咸凉，归肾、脾、胃经。\n【功效作用】健脾和胃，补益虚损，滋阴养血，安神助眠。健脾养胃上品；养心安神；补血；助消化。\n【适宜体质】脾胃虚弱（消化不良）、失眠多梦、产后血虚、年老体弱、胃酸过多者。\n【食疗应用】与红枣同煮补血安神；与南瓜同煮粥健脾和胃；与莲子同煮养心安神。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (40, '糯米', 6, 'Oryza sativa glutinosa', '中国南方', '四季', '12个月', '脾胃虚寒、气虚自汗、产后体虚者', '湿热体质、痰湿体质、糖尿病患者', '【性味归经】甘温，归脾、胃、肺经。\n【功效作用】补中益气，健脾养胃，止虚汗，止泻痢。温补脾胃；收涩止汗；止泻；增强体质。\n【适宜体质】脾胃虚寒（腹痛腹泻）、气虚自汗、产后体虚、尿频、消渴者。\n【食疗应用】与红枣同煮补气养血；与山药同蒸健脾止泻；与莲子同煮粥养心安神。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (41, '玉米', 6, 'Zea mays', '东北', '秋季', '12个月', '高血压、高血脂、便秘者', '胃肠功能弱者适量', '【性味归经】甘平，归胃、大肠经。\n【功效作用】调中开胃，益肺宁心，利水消肿，降脂降压。富含膳食纤维；降低胆固醇；预防便秘；保护视力。\n【适宜体质】高血压、高血脂、动脉硬化、便秘、水肿、眼睛疲劳者。\n【食疗应用】与排骨同炖健脾利湿；与胡萝卜同煮补肝明目；与松仁同炒健脑益智。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (42, '燕麦', 6, 'Avena sativa', '内蒙古', '四季', '12个月', '高血脂、糖尿病、肥胖、便秘者', '消化不良者适量', '【性味归经】甘平，归肝、脾、胃经。\n【功效作用】益肝和胃，润肠通便，降脂降糖，补虚止汗。富含β-葡聚糖；降胆固醇；控制血糖；减肥。\n【适宜体质】高血脂、糖尿病、肥胖、便秘、自汗盗汗、体虚者。\n【食疗应用】与牛奶同煮健脾养胃；与枸杞同煮粥滋补肝肾；与水果同食润肠通便。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (43, '薏米', 6, 'Coix lacryma-jobi', '福建贵州', '四季', '12个月', '湿热体质、痰湿体质、水肿者', '阴虚体质、津枯便秘者、孕妇', '【性味归经】甘淡微寒，归脾、胃、肺经。\n【功效作用】健脾利湿，清热排脓，除痹止泻。利水渗湿要药；健脾清热；美白肌肤；抗肿瘤辅助。\n【适宜体质】湿热体质、痰湿体质（肥胖）、水肿、脚气、肺痈、肠痈、扁平疣者。\n【食疗应用】与红豆同煮利水消肿；与山药同煮粥健脾祛湿；与冬瓜同煲清热利湿。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (44, '黑豆', 6, 'Glycine max', '东北', '四季', '12个月', '肾虚腰痛、血虚目暗、水肿者', '消化不良、腹胀者适量', '【性味归经】甘平，归脾、肾经。\n【功效作用】补肾益阴，健脾利湿，祛风解毒，养血明目。黑色入肾；补肾强身；乌发养颜；利水消肿。\n【适宜体质】肾虚腰痛、血虚目暗、水肿、脚气、黄疸、须发早白者。\n【食疗应用】与猪骨同炖补肾壮骨；与黑芝麻同煮乌发养颜；与红枣同煮补血安神。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (45, '红豆', 6, 'Vigna angularis', '中国', '四季', '12个月', '水肿脚气、湿热黄疸、产后缺乳者', '阴虚津亏、多尿者', '【性味归经】甘酸平，归心、小肠经。\n【功效作用】利水消肿，解毒排脓，健脾止泻，通乳。利水不伤正；消肿解毒；促进乳汁分泌；养心。\n【适宜体质】水肿脚气、湿热黄疸、泻痢、产后缺乳、心悸失眠者。\n【食疗应用】与薏米同煮利水消肿；与红枣同煮补血养心；与鲤鱼同煲利水消肿。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (46, '黄豆', 7, 'Glycine max', '东北', '四季', '12个月', '气血不足、更年期、骨质疏松者', '消化不良、痛风患者、腹胀者', '【性味归经】甘平，归脾、胃、大肠经。\n【功效作用】健脾宽中，润燥消水，解毒。植物蛋白之王；补充雌激素；预防骨质疏松；降低胆固醇。\n【适宜体质】气血不足、更年期综合征、骨质疏松、高血脂、便秘、痤疮者。\n【食疗应用】与猪蹄同炖通乳；与海带同煮软坚散结；与排骨同煲补钙强骨。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (47, '绿豆', 7, 'Vigna radiata', '中国', '夏季', '12个月', '热性体质、中暑烦渴、疮毒者', '脾胃虚寒、阳虚体质、腹泻者', '【性味归经】甘寒，归心、胃经。\n【功效作用】清热解毒，消暑利水，解毒敛疮。夏季解暑圣品；解毒特效；利水消肿；抗过敏。\n【适宜体质】热性体质、中暑烦渴、疮疡肿毒、药食中毒、高血压、水肿者。\n【食疗应用】与薏米同煮清热利湿；与百合同炖清心安神；与甘草同煮解百毒。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (48, '豆腐', 7, 'Glycine max', '中国', '四季', '冷藏2-3天', '阴虚体质、热性体质、产后缺乳者', '痛风患者、脾胃虚寒、肾结石患者', '【性味归经】甘凉，归脾、胃、大肠经。\n【功效作用】益气和中，生津润燥，清热解毒。植物蛋白优质来源；清热润燥；生津止渴；宽肠降浊。\n【适宜体质】阴虚体质（口干舌燥）、热性体质、产后缺乳、消渴、硫磺及酒毒者。\n【食疗应用】与鱼头同炖健脑益智；与海带同煮软坚散结；与白菜同炖清热利水。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (49, '豆浆', 7, 'Glycine max', '中国', '四季', '冷藏1-2天', '更年期、骨质疏松、高血脂者', '消化不良、痛风患者、腹胀者', '【性味归经】甘平，归肺、胃经。\n【功效作用】补虚润燥，清肺化痰，通淋通便。植物雌激素丰富；补钙；降胆固醇；润肠通便。\n【适宜体质】更年期综合征、骨质疏松、高血脂、便秘、肺热咳嗽者。\n【食疗应用】与核桃同饮健脑益智；与黑芝麻同饮乌发养颜；与燕麦同饮降糖降脂。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (50, '蚕豆', 7, 'Vicia faba', '中国', '春季', '冷藏5-7天', '脾虚水肿、高血压、便秘者', '过敏体质、蚕豆病患者、消化不良者', '【性味归经】甘平，归脾、胃经。\n【功效作用】健脾利湿，通便止血，降压。富含膳食纤维；健脾开胃；利水消肿；降血压。\n【适宜体质】脾虚水肿、高血压、便秘、便血、吐血、鼻衄者。\n【食疗应用】与韭菜同炒温肾助阳；与雪菜同炒开胃健脾；与瘦肉同煮补气养血。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (51, '核桃', 8, 'Juglans regia', '新疆云南', '秋季', '12个月', '肾虚腰痛、肺肾两虚、便秘者', '痰热咳嗽、阴虚火旺、腹泻者', '【性味归经】甘温，归肾、肺、大肠经。\n【功效作用】补肾固精，温肺定喘，润肠通便。补肾强腰；健脑益智；温肺化痰；润肠通便。\n【适宜体质】肾虚腰痛、阳痿遗精、肺肾两虚（久咳气喘）、肠燥便秘、脑力劳动者。\n【食疗应用】与黑芝麻同研补肾乌发；与杏仁同煮温肺化痰；与蜂蜜同食润肠通便。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (52, '黑芝麻', 8, 'Sesamum indicum', '河南湖北', '四季', '12个月', '肝肾不足、须发早白、便秘者', '脾虚腹泻、痰湿体质者', '【性味归经】甘平，归肝、肾、大肠经。\n【功效作用】补肝肾，益精血，润肠燥，乌须发。补肝肾上品；乌发养颜；润肠通便；抗衰老。\n【适宜体质】肝肾不足（头晕眼花）、须发早白、脱发、肠燥便秘、产后乳少者。\n【食疗应用】与核桃同研补肾健脑；与蜂蜜同饮润肠通便；与大米煮粥补肝肾。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (53, '花生', 8, 'Arachis hypogaea', '山东河南', '秋季', '12个月', '脾虚反胃、肺燥咳嗽、产后缺乳者', '胆囊炎、消化不良、痛风患者', '【性味归经】甘平，归脾、肺经。\n【功效作用】健脾养胃，润肺化痰，催乳滑肠。健脾和胃；润肺止咳；促进乳汁分泌；补血止血。\n【适宜体质】脾虚反胃、肺燥咳嗽、产后缺乳、脚气、血小板减少者。\n【食疗应用】与红枣同煮补血；与猪蹄同炖通乳；与红豆同煮健脾利湿。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (54, '板栗', 8, 'Castanea mollissima', '河北山东', '秋季', '冷藏1-2个月', '肾虚腰痛、脾虚腹泻、久咳者', '湿热体质、糖尿病患者、消化不良者', '【性味归经】甘温，归脾、胃、肾经。\n【功效作用】益气补脾，补肾强筋，活血止血。补肾强腰；健脾止泻；止血；耐饥饿。\n【适宜体质】肾虚腰痛、脾虚腹泻、久咳、吐血、便血、跌打损伤者。\n【食疗应用】与鸡肉同炖温中补虚；与大米煮粥健脾养胃；与红枣同煮补气养血。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (55, '莲子', 8, 'Nelumbo nucifera', '湖南福建', '四季', '干品长期', '心脾两虚、失眠多梦、脾虚久泻者', '便秘、腹胀、中满痞胀者', '【性味归经】甘涩平，归脾、肾、心经。\n【功效作用】补脾止泻，益肾涩精，养心安神。药食同源；健脾止泻；补肾固精；养心安神。\n【适宜体质】心脾两虚（心悸失眠）、脾虚久泻、肾虚遗精、带下、虚烦不眠者。\n【食疗应用】与桂圆同煮补血安神；与银耳同炖滋阴润肺；与山药同煮粥健脾益肾。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (56, '芡实', 8, 'Euryale ferox', '江苏湖南', '四季', '干品长期', '脾虚久泻、肾虚遗精、带下过多者', '便秘、尿赤、产后妇女', '【性味归经】甘涩平，归脾、肾经。\n【功效作用】益肾固精，补脾止泻，除湿止带。健脾止泻；补肾固精；祛湿止带；延年益寿。\n【适宜体质】脾虚久泻、肾虚遗精、遗尿、带下过多、白浊者。\n【食疗应用】与山药同煮粥健脾益肾；与薏米同煮利湿健脾；与莲子同炖养心安神。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (57, '杏仁', 8, 'Prunus armeniaca', '新疆', '四季', '12个月', '肺虚咳喘、肠燥便秘者', '阴虚咳嗽、腹泻者、孕妇', '【性味归经】苦微温，归肺、大肠经。\n【功效作用】止咳平喘，润肠通便，润肺化痰。降气止咳；润肠通便；润肺；抗肿瘤辅助。\n【适宜体质】肺虚咳喘、肠燥便秘、咳嗽痰多、胸满痰多者。\n【食疗应用】与雪梨同炖润肺止咳；与核桃同研补肾健脑；与蜂蜜同饮润肠通便。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (58, '松仁', 8, 'Pinus koraiensis', '东北', '秋季', '12个月', '肠燥便秘、肺燥干咳、脑力劳动者', '便溏、痰湿体质者', '【性味归经】甘温，归肝、肺、大肠经。\n【功效作用】润燥滑肠，祛风通络，润肺止咳。润肠通便；滋阴润肺；健脑益智；美容养颜。\n【适宜体质】肠燥便秘、肺燥干咳、关节疼痛、脑力劳动者、皮肤干燥者。\n【食疗应用】与玉米同炒健脑益智；与蜂蜜同食润肠通便；与核桃同研补肾健脑。', NULL, NULL, 1, '2026-04-04 19:09:50', '2026-04-04 19:09:50');
INSERT INTO `foods` VALUES (59, '白菜', 1, 'Brassica rapa var. glabra', '中国', '全年', '7', '肺热咳嗽、便秘、口干咽燥者', '脾胃虚寒、腹泻便溏者', '【性味归经】甘平，归肠、胃经。\n【功效作用】清热除烦，通利肠胃，养胃生津。\n【适宜体质】热性体质、肠燥便秘、口干口苦、高血压者。\n【食疗应用】清炒、煮汤、凉拌；与豆腐同煮清热润燥。', '', NULL, 1, '2026-04-04 20:42:18', '2026-04-04 20:44:26');
INSERT INTO `foods` VALUES (61, '芹菜', 1, 'Apium graveolens', '地中海沿岸', '全年', '7-10天', '高血压、水肿、便秘、口臭者', '脾胃虚寒、低血压、尿频者', '【性味归经】甘苦凉，归肝、胃、肺经。\n【功效作用】平肝降压，清热利湿，祛风利水。\n【适宜体质】肝阳上亢、湿热体质、便秘、高血脂者。\n【食疗应用】凉拌、榨汁、清炒；与百合同炒清心安神。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (62, '生菜', 1, 'Lactuca sativa', '欧洲地中海', '全年', '3-5天', '口干口苦、熬夜上火、肥胖者', '脾胃虚寒、尿频、易腹泻者', '【性味归经】甘凉，归肠、胃经。\n【功效作用】清热安神，利尿通乳，润肠通便。\n【适宜体质】热性体质、失眠烦躁、肥胖、便秘者。\n【食疗应用】凉拌、沙拉、涮锅；清淡少油为佳。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (63, '油麦菜', 1, 'Lactuca sativa var. asparagina', '地中海', '全年', '3-5天', '上火、口干、便秘、肥胖者', '脾胃虚寒、腹泻者', '【性味归经】甘凉，归胃、肠经。\n【功效作用】清热润燥，利尿消肿，降脂减肥。\n【适宜体质】湿热体质、肠燥便秘、熬夜上火者。\n【食疗应用】清炒、蒜蓉凉拌、煮汤。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (65, '香菜', 1, 'Coriandrum sativum', '地中海', '全年', '3-5天', '食欲不振、消化不良、风寒感冒者', '胃溃疡、狐臭、阴虚火旺者', '【性味归经】辛温，归肺、脾经。\n【功效作用】发汗透疹，消食下气，醒脾和中。\n【适宜体质】风寒感冒、胃寒腹胀、食欲差者。\n【食疗应用】调味、凉拌、煮汤；不宜久煮。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (66, '空心菜', 1, 'Ipomoea aquatica', '中国南方', '夏季', '3-5天', '暑热口渴、便秘、口臭者', '脾胃虚寒、腹泻者', '【性味归经】甘淡微寒，归肠、胃经。\n【功效作用】清热凉血，利尿除湿，润肠通便。\n【适宜体质】湿热体质、暑热上火、便秘者。\n【食疗应用】清炒、蒜蓉炒、煮汤。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (67, '茼蒿', 1, 'Chrysanthemum coronarium', '地中海', '冬春季', '5-7天', '咳嗽痰多、心烦失眠、高血压者', '脾虚泄泻、易腹泻者', '【性味归经】甘辛平，归心、脾、胃经。\n【功效作用】和脾胃，利二便，消痰饮，安心神。\n【适宜体质】痰湿体质、失眠多梦、高血压者。\n【食疗应用】清炒、涮锅、煮汤。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (68, '西兰花', 1, 'Brassica oleracea var. italica', '地中海', '全年', '7-10天', '免疫力低下、癌症预防、便秘者', '脾胃虚寒、腹胀者', '【性味归经】甘凉，归肾、脾、胃经。\n【功效作用】抗氧化，防癌抗癌，增强免疫，润肠通便。\n【适宜体质】亚健康、高血脂、便秘、肥胖者。\n【食疗应用】清炒、焯水凉拌、蒸煮。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (69, '菜花', 1, 'Brassica oleracea var. botrytis', '欧洲', '全年', '7-10天', '消化不良、咳嗽痰多、免疫力低者', '脾胃虚寒、易胀气者', '【性味归经】甘平，归肾、脾、胃经。\n【功效作用】润肺止咳，健脾和胃，防癌抗癌。\n【适宜体质】痰湿体质、消化不良、免疫力弱者。\n【食疗应用】清炒、煮汤、凉拌。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (70, '黄瓜', 1, 'Cucumis sativus', '印度', '夏季', '7-10天', '暑热口渴、肥胖、痤疮、水肿者', '脾胃虚寒、经期、腹泻者', '【性味归经】甘凉，归肺、胃、大肠经。\n【功效作用】清热解渴，利水消肿，美容养颜。\n【适宜体质】湿热体质、肥胖、痤疮、高血压者。\n【食疗应用】凉拌、生吃、榨汁；不宜空腹过量。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (72, '丝瓜', 1, 'Luffa cylindrica', '东南亚', '夏季', '3-5天', '肺热咳嗽、乳汁不通、痤疮者', '脾胃虚寒、腹泻者', '【性味归经】甘凉，归肺、肝、胃经。\n【功效作用】清热化痰，凉血解毒，通经活络。\n【适宜体质】肺热咳嗽、湿热体质、产后缺乳者。\n【食疗应用】炒蛋、煮汤、清炒。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (73, '南瓜', 1, 'Cucurbita moschata', '美洲', '秋季', '15-30天', '脾胃虚弱、糖尿病、便秘者', '气滞腹胀、湿热黄疸者', '【性味归经】甘温，归脾、胃经。\n【功效作用】补中益气，健脾暖胃，降糖降脂。\n【适宜体质】脾胃虚弱、营养不良、糖尿病者。\n【食疗应用】蒸食、煮粥、煲汤。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (74, '西葫芦', 1, 'Cucurbita pepo', '美洲', '夏季', '7-10天', '肥胖、水肿、便秘、上火者', '脾胃虚寒、腹泻者', '【性味归经】甘凉，归肺、胃、肠经。\n【功效作用】清热利尿，除烦止渴，润肺止咳。\n【适宜体质】湿热体质、肥胖、便秘者。\n【食疗应用】清炒、炒蛋、煮汤。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (75, '番茄', 1, 'Solanum lycopersicum', '南美洲', '全年', '10-15天', '高血压、高血脂、抗氧化者', '急性肠炎、胃酸过多者', '【性味归经】甘酸微寒，归肝、胃、肺经。\n【功效作用】生津止渴，健胃消食，抗氧化护心。\n【适宜体质】热性体质、高血压、高血脂、爱美人群。\n【食疗应用】生吃、凉拌、炒蛋、煮汤。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (76, '茄子', 1, 'Solanum melongena', '印度', '夏季', '7-10天', '高血脂、动脉硬化、痔疮出血者', '脾胃虚寒、腹泻、哮喘者', '【性味归经】甘凉，归脾、胃、大肠经。\n【功效作用】清热活血，消肿止痛，降脂护血管。\n【适宜体质】湿热体质、高血脂、痔疮者。\n【食疗应用】清蒸、凉拌、少油炒。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (77, '青椒', 1, 'Capsicum annuum', '中南美洲', '全年', '7-10天', '食欲不振、风寒感冒、怕冷者', '胃溃疡、痔疮、阴虚火旺者', '【性味归经】辛温，归心、脾经。\n【功效作用】温中散寒，开胃消食，促进代谢。\n【适宜体质】胃寒、食欲差、风寒感冒初期者。\n【食疗应用】炒肉、凉拌、配菜。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (80, '红萝卜', 1, 'Raphanus sativus', '中国', '春季', '7-10天', '口干舌燥、消化不良、上火者', '脾胃虚寒、腹泻者', '【性味归经】甘辛凉，归肺、胃经。\n【功效作用】清热生津，凉血止血，消食化痰。\n【适宜体质】热性体质、食积腹胀、咽喉不适者。\n【食疗应用】凉拌生吃、炖汤。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (81, '土豆', 1, 'Solanum tuberosum', '南美洲', '全年', '30-60天', '脾胃虚弱、消化不良、消瘦者', '糖尿病、肥胖、腹胀者', '【性味归经】甘平，归脾、胃、大肠经。\n【功效作用】健脾和胃，益气调中，缓急止痛。\n【适宜体质】脾胃虚弱、营养不良、消瘦者。\n【食疗应用】蒸煮、炖肉、炒丝。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (83, '莲藕', 1, 'Nelumbo nucifera', '中国', '秋季', '10-15天', '热病口渴、咳血、便秘、上火者', '脾胃虚寒、经期女性', '【性味归经】甘寒，归心、脾、胃经。\n【功效作用】清热生津，凉血止血，补益脾胃。\n【适宜体质】热性体质、出血症、便秘、口干者。\n【食疗应用】清炒、炖汤、凉拌。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (84, '芦笋', 1, 'Asparagus officinalis', '地中海', '春季', '3-5天', '高血压、高血脂、免疫力低下者', '痛风、高尿酸、肾功能不全者', '【性味归经】甘淡微温，归肺、胃经。\n【功效作用】清热利尿，降脂降压，增强免疫。\n【适宜体质】亚健康、高血压、高血脂、肥胖者。\n【食疗应用】清炒、焯水凉拌、煮汤。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (85, '绿豆芽', 1, 'Vigna radiata', '中国', '全年', '2-3天', '暑热口渴、便秘、痤疮者', '脾胃虚寒、腹泻者', '【性味归经】甘凉，归胃、肠经。\n【功效作用】清热解暑，利尿除湿，润肠通便。\n【适宜体质】湿热体质、暑热上火、便秘者。\n【食疗应用】清炒、凉拌、煮汤。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (87, '金针菇', 1, 'Flammulina velutipes', '中国', '全年', '5-7天', '便秘、高血脂、免疫力低下者', '脾胃虚寒、腹泻者', '【性味归经】甘凉，归肝、胃经。\n【功效作用】利肝脏，益肠胃，抗癌，降脂。\n【适宜体质】便秘、肥胖、高血脂、免疫力弱者。\n【食疗应用】煮汤、涮锅、凉拌。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');
INSERT INTO `foods` VALUES (88, '黑木耳', 1, 'Auricularia auricula', '中国', '全年', '干品长期', '高血脂、便秘、缺铁贫血者', '脾胃虚寒、腹泻、孕妇慎食', '【性味归经】甘平，归胃、大肠经。\n【功效作用】凉血止血，润肠通便，降脂抗凝。\n【适宜体质】高血脂、便秘、缺铁性贫血者。\n【食疗应用】凉拌、炒菜、煲汤。', NULL, NULL, 1, '2026-04-04 20:59:07', '2026-04-04 20:59:07');

-- ----------------------------
-- Table structure for health_reports
-- ----------------------------
DROP TABLE IF EXISTS `health_reports`;
CREATE TABLE `health_reports`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '报告ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `report_type` tinyint NOT NULL COMMENT '报告类型(1-每日,2-每周,3-每月)',
  `period_start` date NULL DEFAULT NULL COMMENT '周期开始日期',
  `period_end` date NULL DEFAULT NULL COMMENT '周期结束日期',
  `score` int NULL DEFAULT NULL COMMENT '健康评分',
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '总结',
  `suggestions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '建议',
  `next_focus` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '下周重点',
  `report_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '报告详情URL',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_report_type`(`report_type` ASC) USING BTREE,
  INDEX `idx_period`(`period_start` ASC, `period_end` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '健康报告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_reports
-- ----------------------------

-- ----------------------------
-- Table structure for meal_plan_details
-- ----------------------------
DROP TABLE IF EXISTS `meal_plan_details`;
CREATE TABLE `meal_plan_details`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `plan_id` bigint NOT NULL COMMENT '计划ID',
  `plan_date` date NOT NULL COMMENT '计划日期',
  `meal_type` tinyint NOT NULL COMMENT '餐次(1-早餐,2-午餐,3-晚餐,4-加餐)',
  `recipe_id` bigint NULL DEFAULT NULL COMMENT '菜谱ID',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '备注说明',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_plan_id`(`plan_id` ASC) USING BTREE,
  INDEX `idx_plan_date`(`plan_id` ASC, `plan_date` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '饮食计划详情表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of meal_plan_details
-- ----------------------------

-- ----------------------------
-- Table structure for meal_plans
-- ----------------------------
DROP TABLE IF EXISTS `meal_plans`;
CREATE TABLE `meal_plans`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '计划ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `plan_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '计划名称',
  `start_date` date NULL DEFAULT NULL COMMENT '开始日期',
  `end_date` date NULL DEFAULT NULL COMMENT '结束日期',
  `goal_type` tinyint NULL DEFAULT 3 COMMENT '目标类型(1-减脂,2-增重,3-维持健康)',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '计划描述',
  `status` tinyint NULL DEFAULT 2 COMMENT '状态(0-已完成,1-进行中,2-未开始)',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '饮食计划表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of meal_plans
-- ----------------------------

-- ----------------------------
-- Table structure for nutrients
-- ----------------------------
DROP TABLE IF EXISTS `nutrients`;
CREATE TABLE `nutrients`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '营养成分ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '营养成分名称',
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '单位',
  `abbreviation` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '缩写',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '描述',
  `sort_order` int NULL DEFAULT 0 COMMENT '排序',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '营养成分表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of nutrients
-- ----------------------------
INSERT INTO `nutrients` VALUES (1, '热量', 'kcal', 'Energy', '能量', 1, '2026-02-17 08:19:03', '2026-04-04 17:09:36');
INSERT INTO `nutrients` VALUES (2, '蛋白质', 'g', 'Protein', '蛋白质', 2, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `nutrients` VALUES (3, '脂肪', 'g', 'Fat', '脂肪', 3, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `nutrients` VALUES (4, '碳水化合物', 'g', 'Carb', '碳水化合物', 4, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `nutrients` VALUES (5, '膳食纤维', 'g', 'Fiber', '膳食纤维', 5, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `nutrients` VALUES (6, '钙', 'mg', 'Ca', '钙', 6, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `nutrients` VALUES (7, '铁', 'mg', 'Fe', '铁', 7, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `nutrients` VALUES (8, '维生素A', 'μg', 'VA', '维生素A', 8, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `nutrients` VALUES (9, '维生素C', 'mg', 'VC', '维生素C', 9, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `nutrients` VALUES (10, '维生素E', 'mg', 'VE', '维生素E', 10, '2026-02-17 08:19:03', '2026-02-17 08:19:03');
INSERT INTO `nutrients` VALUES (12, '钾', 'mg', NULL, '', 11, '2026-04-04 17:33:26', '2026-04-04 17:34:49');
INSERT INTO `nutrients` VALUES (13, '镁', 'mg', NULL, '', 12, '2026-04-04 17:33:48', '2026-04-04 17:34:52');
INSERT INTO `nutrients` VALUES (14, '锌', 'mg', NULL, '', 13, '2026-04-04 17:34:07', '2026-04-04 17:34:55');
INSERT INTO `nutrients` VALUES (15, '维生素B', 'mg', NULL, '', 14, '2026-04-04 17:34:42', '2026-04-04 17:34:42');

-- ----------------------------
-- Table structure for recipe_foods
-- ----------------------------
DROP TABLE IF EXISTS `recipe_foods`;
CREATE TABLE `recipe_foods`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `recipe_id` bigint NOT NULL COMMENT '菜谱ID',
  `food_id` bigint NOT NULL COMMENT '食材ID',
  `quantity` decimal(10, 3) NULL DEFAULT NULL COMMENT '数量',
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '单位',
  `usage_desc` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用途描述',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_recipe_id`(`recipe_id` ASC) USING BTREE,
  INDEX `idx_food_id`(`food_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '菜谱食材关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of recipe_foods
-- ----------------------------
INSERT INTO `recipe_foods` VALUES (2, 1, 1, 200.000, 'g', '吃', '2026-04-04 20:05:31', '2026-04-04 20:05:31');
INSERT INTO `recipe_foods` VALUES (3, 1, 75, 200.000, '克', '主料，炒软出汁', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (4, 1, 34, 2.000, '个', '主料，翻炒成型', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (5, 2, 68, 250.000, '克', '主料，焯水清炒', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (6, 3, 5, 300.000, '克', '主料，切块炖煮', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (7, 3, 30, 100.000, '克', '辅料，泡发炖煮', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (8, 3, 21, 400.000, '克', '主料，焯水炖汤', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (9, 4, 10, 100.000, '克', '辅料，增香提鲜', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (10, 4, 24, 300.000, '克', '主料，腌制蒸制', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (11, 5, 77, 50.000, '克', '辅料，切丝增香', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (12, 5, 81, 300.000, '克', '主料，切丝快炒', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (13, 6, 27, 1.000, '条', '主料，煎制煮汤', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (14, 6, 48, 200.000, '克', '辅料，切块炖煮', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (15, 7, 3, 150.000, '克', '主料，切块熬粥', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (16, 7, 19, 10.000, '颗', '辅料，调味养胃', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (17, 7, 39, 80.000, '克', '主料，熬煮成粥', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (18, 8, 70, 200.000, '克', '主料，拍碎凉拌', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (19, 9, 1, 300.000, '克', '主料，焯水清炒', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (20, 10, 6, 150.000, '克', '主料，快炒断生', '2026-04-04 21:16:09', '2026-04-04 21:16:09');
INSERT INTO `recipe_foods` VALUES (21, 10, 34, 2.000, '个', '主料，翻炒混合', '2026-04-04 21:16:09', '2026-04-04 21:16:09');

-- ----------------------------
-- Table structure for recipe_steps
-- ----------------------------
DROP TABLE IF EXISTS `recipe_steps`;
CREATE TABLE `recipe_steps`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '步骤ID',
  `recipe_id` bigint NOT NULL COMMENT '菜谱ID',
  `step_number` int NOT NULL COMMENT '步骤序号',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '步骤描述',
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '步骤图片',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_recipe_id`(`recipe_id` ASC) USING BTREE,
  INDEX `idx_step_number`(`recipe_id` ASC, `step_number` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '菜谱步骤表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of recipe_steps
-- ----------------------------
INSERT INTO `recipe_steps` VALUES (2, 2, 1, '防水', NULL, '2026-04-04 17:14:59', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (3, 2, 1, '番茄洗净切块，鸡蛋打散备用', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (4, 2, 2, '锅中倒油，炒熟鸡蛋盛出', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (5, 2, 3, '留底油炒番茄出汁，加盐调味', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (6, 2, 4, '倒入鸡蛋翻炒均匀即可出锅', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (7, 3, 1, '西兰花切小朵，盐水浸泡洗净', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (8, 3, 2, '沸水焯水30秒捞出沥干', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (9, 3, 3, '热油翻炒，加少许盐调味即可', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (10, 4, 1, '排骨冷水焯水，撇去浮沫洗净', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (11, 4, 2, '海带泡发切块，冬瓜去皮切块', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (12, 4, 3, '食材入锅加水，小火炖煮35分钟', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (13, 4, 4, '加盐调味，焖5分钟即可', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (14, 5, 1, '鸡肉切块，用生抽淀粉腌制10分钟', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (15, 5, 2, '香菇洗净铺底，放上腌制好的鸡块', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (16, 5, 3, '水开后上锅蒸15分钟即可', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (17, 6, 1, '土豆切丝冲水去淀粉，青椒切丝', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (18, 6, 2, '热油炒香青椒，下土豆丝快炒', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (19, 6, 3, '加盐、少许醋翻炒均匀出锅', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (20, 7, 1, '鲫鱼处理干净，煎至两面金黄', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (21, 7, 2, '加开水大火煮5分钟至汤白', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (22, 7, 3, '下豆腐块，小火煮15分钟加盐调味', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (23, 8, 1, '小米淘洗干净，山药去皮切块，红枣洗净', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (24, 8, 2, '加水烧开下小米，煮10分钟', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (25, 8, 3, '加山药红枣，小火熬15分钟至粘稠', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (26, 9, 1, '黄瓜洗净拍碎放入碗中', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (27, 9, 2, '加食盐、生抽、香醋拌匀', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (28, 9, 3, '静置3分钟入味即可食用', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (29, 10, 1, '菠菜洗净，沸水焯水10秒去草酸', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (30, 10, 2, '热油下锅快速翻炒', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (31, 10, 3, '加少许盐调味，翻炒均匀出锅', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (32, 11, 1, '韭菜洗净切段，鸡蛋打散', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (33, 11, 2, '炒熟鸡蛋盛出，再炒韭菜至断生', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');
INSERT INTO `recipe_steps` VALUES (34, 11, 3, '倒入鸡蛋，加盐翻炒均匀即可', NULL, '2026-04-04 21:16:09', '2026-04-09 09:59:22');

-- ----------------------------
-- Table structure for recipes
-- ----------------------------
DROP TABLE IF EXISTS `recipes`;
CREATE TABLE `recipes`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜谱ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜谱名称',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '菜谱描述',
  `cover_image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '封面图片URL',
  `cooking_time` int NULL DEFAULT NULL COMMENT '烹饪时间(分钟)',
  `difficulty` tinyint NULL DEFAULT 1 COMMENT '难度(1-简单,2-中等,3-困难)',
  `servings` int NULL DEFAULT NULL COMMENT '份量(人份)',
  `total_calories` decimal(10, 2) NULL DEFAULT NULL COMMENT '总热量(大卡)',
  `cuisine_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '菜系',
  `cooking_method` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '烹饪方式',
  `suitable_diet` tinyint NULL DEFAULT 3 COMMENT '适合饮食(1-减脂,2-增重,3-普通)',
  `views` int NULL DEFAULT 0 COMMENT '浏览次数',
  `likes` int NULL DEFAULT 0 COMMENT '点赞数',
  `creator_id` bigint NULL DEFAULT NULL COMMENT '创建者ID',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态(0-下架,1-正常)',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_name`(`name` ASC) USING BTREE,
  INDEX `idx_suitable_diet`(`suitable_diet` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_creator_id`(`creator_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '菜谱表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of recipes
-- ----------------------------
INSERT INTO `recipes` VALUES (2, '番茄炒蛋', '经典家常菜，酸甜入味，营养快手', NULL, 8, 1, 2, 270.00, '家常菜', '翻炒', 3, 0, 0, NULL, 1, '2026-04-04 21:16:09', '2026-04-05 19:38:08');
INSERT INTO `recipes` VALUES (3, '清炒西兰花', '低脂清淡，脆嫩爽口，减脂优选', NULL, 6, 1, 2, 95.00, '家常菜', '清炒', 1, 0, 0, NULL, 1, '2026-04-04 21:16:09', '2026-04-05 19:38:17');
INSERT INTO `recipes` VALUES (4, '冬瓜海带排骨汤', '鲜香味美，祛湿消肿，家常靓汤', NULL, 40, 1, 4, 120.00, '家常菜', '炖煮', 3, 0, 0, NULL, 1, '2026-04-04 21:16:09', '2026-04-05 19:38:21');
INSERT INTO `recipes` VALUES (5, '香菇滑鸡', '鸡肉鲜嫩，香菇浓香，蒸制少油', NULL, 18, 1, 3, 240.00, '家常菜', '蒸制', 3, 0, 0, NULL, 1, '2026-04-04 21:16:09', '2026-04-05 19:38:25');
INSERT INTO `recipes` VALUES (6, '青椒土豆丝', '脆爽下饭，快手素菜，百吃不厌', NULL, 7, 1, 2, 180.00, '家常菜', '清炒', 3, 0, 0, NULL, 1, '2026-04-04 21:16:09', '2026-04-05 19:38:29');
INSERT INTO `recipes` VALUES (7, '鲫鱼豆腐汤', '汤色奶白，补钙高蛋白，老少皆宜', NULL, 32, 2, 3, 135.00, '家常菜', '炖煮', 3, 0, 0, NULL, 1, '2026-04-04 21:16:09', '2026-04-05 19:38:33');
INSERT INTO `recipes` VALUES (8, '山药红枣小米粥', '养胃健脾，温润滋补，早餐首选', NULL, 25, 1, 3, 140.00, '家常菜', '熬煮', 3, 0, 0, NULL, 1, '2026-04-04 21:16:09', '2026-04-05 19:38:38');
INSERT INTO `recipes` VALUES (9, '凉拌黄瓜', '开胃解腻，夏季凉菜，简单易做', NULL, 5, 1, 2, 35.00, '家常菜', '凉拌', 1, 0, 0, NULL, 1, '2026-04-04 21:16:09', '2026-04-05 19:38:43');
INSERT INTO `recipes` VALUES (10, '清炒菠菜', '快手素菜，去草酸更健康', NULL, 5, 1, 2, 75.00, '家常菜', '清炒', 3, 0, 0, NULL, 1, '2026-04-04 21:16:09', '2026-04-05 19:38:46');
INSERT INTO `recipes` VALUES (11, '韭菜炒鸡蛋', '鲜香浓郁，家常小炒，下饭神器', NULL, 6, 1, 2, 210.00, '家常菜', '清炒', 3, 0, 0, NULL, 1, '2026-04-04 21:16:09', '2026-04-05 19:38:49');

-- ----------------------------
-- Table structure for reminders
-- ----------------------------
DROP TABLE IF EXISTS `reminders`;
CREATE TABLE `reminders`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '提醒ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `reminder_type` tinyint NOT NULL COMMENT '提醒类型(1-用餐提醒,2-营养缺口提醒,3-食材过期提醒)',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '内容',
  `reminder_time` datetime NULL DEFAULT NULL COMMENT '提醒时间',
  `repeat_type` tinyint NULL DEFAULT 0 COMMENT '重复类型(0-不重复,1-每天,2-工作日,3-自定义)',
  `repeat_days` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '重复日期(如1,3,5表示周一三五)',
  `related_id` bigint NULL DEFAULT NULL COMMENT '关联ID(如食材ID)',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态(0-已关闭,1-启用)',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_reminder_type`(`reminder_type` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '提醒表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of reminders
-- ----------------------------

-- ----------------------------
-- Table structure for user_nutrient_goals
-- ----------------------------
DROP TABLE IF EXISTS `user_nutrient_goals`;
CREATE TABLE `user_nutrient_goals`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `nutrient_id` bigint NOT NULL COMMENT '营养成分ID',
  `target_amount` decimal(10, 4) NULL DEFAULT NULL COMMENT '目标摄入量',
  `min_amount` decimal(10, 4) NULL DEFAULT NULL COMMENT '最小摄入量',
  `max_amount` decimal(10, 4) NULL DEFAULT NULL COMMENT '最大摄入量',
  `effective_date` date NULL DEFAULT NULL COMMENT '生效日期',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_nutrient`(`user_id` ASC, `nutrient_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户营养目标表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_nutrient_goals
-- ----------------------------

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '加密密码',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '昵称',
  `avatar_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像URL',
  `gender` tinyint NULL DEFAULT 0 COMMENT '性别(0-未知,1-男,2-女)',
  `age` int NULL DEFAULT NULL COMMENT '年龄',
  `height` decimal(5, 2) NULL DEFAULT NULL COMMENT '身高(单位:米)',
  `weight` decimal(5, 2) NULL DEFAULT NULL COMMENT '体重(单位:千克)',
  `activity_level` tinyint NULL DEFAULT 1 COMMENT '活动量(1-sedentary,2-light,3-moderate,4-active,5-very active)',
  `health_goal` tinyint NULL DEFAULT 3 COMMENT '健康目标(1-减脂,2-增重,3-维持健康)',
  `target_weight` decimal(5, 2) NULL DEFAULT NULL COMMENT '目标体重(单位:千克)',
  `weekly_goal` decimal(5, 2) NULL DEFAULT NULL COMMENT '每周目标(如减重0.5kg)',
  `basal_metabolic_rate` decimal(10, 2) NULL DEFAULT NULL COMMENT '基础代谢率(单位:大卡)',
  `total_energy_expenditure` decimal(10, 2) NULL DEFAULT NULL COMMENT '总能量消耗(单位:大卡)',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '手机号',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态(0-禁用,1-正常)',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE,
  INDEX `idx_username`(`username` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'test', '$2a$10$LH/XwDzZoGkcsZXhGU7ZT.BnO/DyssTnK20xrdY4kV2f.4rZESpVq', 'zy', '', 1, 22, 1.78, 65.00, 2, 1, 70.00, NULL, 556.13, 764.68, '19242232307', 'niubility0507@163.com', 1, '2026-02-17 15:30:46', '2026-04-05 16:14:27');

SET FOREIGN_KEY_CHECKS = 1;
