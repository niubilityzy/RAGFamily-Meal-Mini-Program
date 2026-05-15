-- ========================================
-- 基于协同过滤算法的家庭营养膳食小程序
-- 数据库建表SQL
-- ========================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS dietary_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE dietary_db;

-- ========================================
-- 1. 用户表
-- ========================================
CREATE TABLE IF NOT EXISTS users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(255) NOT NULL COMMENT '加密密码',
    nickname VARCHAR(50) COMMENT '昵称',
    avatar_url VARCHAR(500) COMMENT '头像URL',
    gender TINYINT DEFAULT 0 COMMENT '性别(0-未知,1-男,2-女)',
    age INT COMMENT '年龄',
    height DECIMAL(5,2) COMMENT '身高(单位:米)',
    weight DECIMAL(5,2) COMMENT '体重(单位:千克)',
    activity_level TINYINT DEFAULT 1 COMMENT '活动量(1-sedentary,2-light,3-moderate,4-active,5-very active)',
    health_goal TINYINT DEFAULT 3 COMMENT '健康目标(1-减脂,2-增重,3-维持健康)',
    target_weight DECIMAL(5,2) COMMENT '目标体重(单位:千克)',
    weekly_goal DECIMAL(5,2) COMMENT '每周目标(如减重0.5kg)',
    basal_metabolic_rate DECIMAL(10,2) COMMENT '基础代谢率(单位:大卡)',
    total_energy_expenditure DECIMAL(10,2) COMMENT '总能量消耗(单位:大卡)',
    phone VARCHAR(20) COMMENT '手机号',
    email VARCHAR(100) COMMENT '邮箱',
    status TINYINT DEFAULT 1 COMMENT '状态(0-禁用,1-正常)',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_username (username),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- ========================================
-- 2. 食材分类表
-- ========================================
CREATE TABLE IF NOT EXISTS food_categories (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '分类ID',
    name VARCHAR(50) NOT NULL COMMENT '分类名称',
    parent_id BIGINT COMMENT '父分类ID',
    sort_order INT DEFAULT 0 COMMENT '排序',
    icon VARCHAR(500) COMMENT '图标',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_parent_id (parent_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='食材分类表';

-- ========================================
-- 3. 食材表
-- ========================================
CREATE TABLE IF NOT EXISTS foods (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '食材ID',
    name VARCHAR(100) NOT NULL COMMENT '食材名称',
    category_id BIGINT COMMENT '分类ID',
    scientific_name VARCHAR(100) COMMENT '学名',
    origin VARCHAR(100) COMMENT '产地',
    season VARCHAR(50) COMMENT '时令季节',
    shelf_life VARCHAR(50) COMMENT '保质期',
    suitable_people VARCHAR(200) COMMENT '适宜人群',
    taboo_people VARCHAR(200) COMMENT '禁忌人群',
    description TEXT COMMENT '食材描述',
    image_url VARCHAR(500) COMMENT '图片URL',
    barcode VARCHAR(50) COMMENT '条形码',
    status TINYINT DEFAULT 1 COMMENT '状态(0-下架,1-正常)',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_category_id (category_id),
    INDEX idx_name (name),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='食材表';

-- ========================================
-- 4. 营养成分表
-- ========================================
CREATE TABLE IF NOT EXISTS nutrients (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '营养成分ID',
    name VARCHAR(50) NOT NULL COMMENT '营养成分名称',
    unit VARCHAR(20) COMMENT '单位',
    abbreviation VARCHAR(20) COMMENT '缩写',
    description TEXT COMMENT '描述',
    sort_order INT DEFAULT 0 COMMENT '排序',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='营养成分表';

-- ========================================
-- 5. 食材营养成分关联表
-- ========================================
CREATE TABLE IF NOT EXISTS food_nutrients (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT 'ID',
    food_id BIGINT NOT NULL COMMENT '食材ID',
    nutrient_id BIGINT NOT NULL COMMENT '营养成分ID',
    content DECIMAL(10,4) COMMENT '含量(每100克)',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    UNIQUE KEY uk_food_nutrient (food_id, nutrient_id),
    INDEX idx_food_id (food_id),
    INDEX idx_nutrient_id (nutrient_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='食材营养成分关联表';

-- ========================================
-- 6. 菜谱表
-- ========================================
CREATE TABLE IF NOT EXISTS recipes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '菜谱ID',
    name VARCHAR(100) NOT NULL COMMENT '菜谱名称',
    description TEXT COMMENT '菜谱描述',
    cover_image_url VARCHAR(500) COMMENT '封面图片URL',
    cooking_time INT COMMENT '烹饪时间(分钟)',
    difficulty TINYINT DEFAULT 1 COMMENT '难度(1-简单,2-中等,3-困难)',
    servings INT COMMENT '份量(人份)',
    total_calories DECIMAL(10,2) COMMENT '总热量(大卡)',
    cuisine_type VARCHAR(50) COMMENT '菜系',
    cooking_method VARCHAR(50) COMMENT '烹饪方式',
    suitable_diet TINYINT DEFAULT 3 COMMENT '适合饮食(1-减脂,2-增重,3-普通)',
    views INT DEFAULT 0 COMMENT '浏览次数',
    likes INT DEFAULT 0 COMMENT '点赞数',
    creator_id BIGINT COMMENT '创建者ID',
    status TINYINT DEFAULT 1 COMMENT '状态(0-下架,1-正常)',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_name (name),
    INDEX idx_suitable_diet (suitable_diet),
    INDEX idx_status (status),
    INDEX idx_creator_id (creator_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='菜谱表';

-- ========================================
-- 7. 菜谱食材关联表
-- ========================================
CREATE TABLE IF NOT EXISTS recipe_foods (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT 'ID',
    recipe_id BIGINT NOT NULL COMMENT '菜谱ID',
    food_id BIGINT NOT NULL COMMENT '食材ID',
    quantity DECIMAL(10,3) COMMENT '数量',
    unit VARCHAR(20) COMMENT '单位',
    usage_desc VARCHAR(200) COMMENT '用途描述',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_recipe_id (recipe_id),
    INDEX idx_food_id (food_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='菜谱食材关联表';

-- ========================================
-- 8. 菜谱步骤表
-- ========================================
CREATE TABLE IF NOT EXISTS recipe_steps (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '步骤ID',
    recipe_id BIGINT NOT NULL COMMENT '菜谱ID',
    step_number INT NOT NULL COMMENT '步骤序号',
    description TEXT COMMENT '步骤描述',
    image_url VARCHAR(500) COMMENT '步骤图片',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_recipe_id (recipe_id),
    INDEX idx_step_number (recipe_id, step_number)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='菜谱步骤表';

-- ========================================
-- 9. 家庭组表
-- ========================================
CREATE TABLE IF NOT EXISTS family_groups (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '家庭组ID',
    group_name VARCHAR(100) NOT NULL COMMENT '家庭组名称',
    creator_id BIGINT NOT NULL COMMENT '创建者ID',
    description TEXT COMMENT '描述',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_creator_id (creator_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='家庭组表';

-- ========================================
-- 10. 家庭成员表
-- ========================================
CREATE TABLE IF NOT EXISTS family_members (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT 'ID',
    family_id BIGINT NOT NULL COMMENT '家庭组ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    role TINYINT DEFAULT 2 COMMENT '角色(1-管理员,2-普通成员)',
    join_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '加入时间',
    status TINYINT DEFAULT 1 COMMENT '状态(0-已退出,1-正常)',
    UNIQUE KEY uk_family_user (family_id, user_id),
    INDEX idx_family_id (family_id),
    INDEX idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='家庭成员表';

-- ========================================
-- 11. 家庭食材库存表
-- ========================================
CREATE TABLE IF NOT EXISTS family_foods (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT 'ID',
    family_id BIGINT NOT NULL COMMENT '家庭组ID',
    food_id BIGINT NOT NULL COMMENT '食材ID',
    quantity DECIMAL(10,3) COMMENT '数量',
    unit VARCHAR(20) COMMENT '单位',
    purchase_date DATE COMMENT '购买日期',
    expiry_date DATE COMMENT '过期日期',
    storage_method VARCHAR(100) COMMENT '储存方法',
    added_by BIGINT COMMENT '添加人',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_family_id (family_id),
    INDEX idx_food_id (food_id),
    INDEX idx_expiry_date (expiry_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='家庭食材库存表';

-- ========================================
-- 12. 饮食记录表
-- ========================================
CREATE TABLE IF NOT EXISTS diet_records (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '记录ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    record_date DATE NOT NULL COMMENT '记录日期',
    meal_type TINYINT NOT NULL COMMENT '餐次(1-早餐,2-午餐,3-晚餐,4-加餐)',
    recipe_id BIGINT COMMENT '菜谱ID',
    record_time DATETIME COMMENT '记录时间',
    total_calories DECIMAL(10,2) COMMENT '总热量(大卡)',
    notes TEXT COMMENT '备注',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_user_id (user_id),
    INDEX idx_record_date (user_id, record_date),
    INDEX idx_meal_type (meal_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='饮食记录表';

-- ========================================
-- 13. 饮食记录详情表
-- ========================================
CREATE TABLE IF NOT EXISTS diet_record_details (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT 'ID',
    record_id BIGINT NOT NULL COMMENT '记录ID',
    food_id BIGINT COMMENT '食材ID',
    recipe_id BIGINT COMMENT '菜谱ID',
    quantity DECIMAL(10,3) COMMENT '数量',
    unit VARCHAR(20) COMMENT '单位',
    calories DECIMAL(10,2) COMMENT '热量(大卡)',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_record_id (record_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='饮食记录详情表';

-- ========================================
-- 14. 饮食记录营养成分表
-- ========================================
CREATE TABLE IF NOT EXISTS diet_record_nutrients (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT 'ID',
    record_id BIGINT NOT NULL COMMENT '记录ID',
    nutrient_id BIGINT NOT NULL COMMENT '营养成分ID',
    intake DECIMAL(10,4) COMMENT '摄入量',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_record_id (record_id),
    INDEX idx_nutrient_id (nutrient_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='饮食记录营养成分表';

-- ========================================
-- 15. 用户营养目标表
-- ========================================
CREATE TABLE IF NOT EXISTS user_nutrient_goals (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT 'ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    nutrient_id BIGINT NOT NULL COMMENT '营养成分ID',
    target_amount DECIMAL(10,4) COMMENT '目标摄入量',
    min_amount DECIMAL(10,4) COMMENT '最小摄入量',
    max_amount DECIMAL(10,4) COMMENT '最大摄入量',
    effective_date DATE COMMENT '生效日期',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    UNIQUE KEY uk_user_nutrient (user_id, nutrient_id),
    INDEX idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户营养目标表';

-- ========================================
-- 16. 用户饮食禁忌表
-- ========================================
CREATE TABLE IF NOT EXISTS dietary_restrictions (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT 'ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    restriction_type TINYINT NOT NULL COMMENT '禁忌类型(1-过敏,2-宗教禁忌,3-个人偏好)',
    food_id BIGINT COMMENT '禁忌食材ID',
    description TEXT COMMENT '详细描述',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_user_id (user_id),
    INDEX idx_food_id (food_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户饮食禁忌表';

-- ========================================
-- 17. 饮食计划表
-- ========================================
CREATE TABLE IF NOT EXISTS meal_plans (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '计划ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    plan_name VARCHAR(100) NOT NULL COMMENT '计划名称',
    start_date DATE COMMENT '开始日期',
    end_date DATE COMMENT '结束日期',
    goal_type TINYINT DEFAULT 3 COMMENT '目标类型(1-减脂,2-增重,3-维持健康)',
    description TEXT COMMENT '计划描述',
    status TINYINT DEFAULT 2 COMMENT '状态(0-已完成,1-进行中,2-未开始)',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_user_id (user_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='饮食计划表';

-- ========================================
-- 18. 饮食计划详情表
-- ========================================
CREATE TABLE IF NOT EXISTS meal_plan_details (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT 'ID',
    plan_id BIGINT NOT NULL COMMENT '计划ID',
    plan_date DATE NOT NULL COMMENT '计划日期',
    meal_type TINYINT NOT NULL COMMENT '餐次(1-早餐,2-午餐,3-晚餐,4-加餐)',
    recipe_id BIGINT COMMENT '菜谱ID',
    description TEXT COMMENT '备注说明',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_plan_id (plan_id),
    INDEX idx_plan_date (plan_id, plan_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='饮食计划详情表';

-- ========================================
-- 19. 健康报告表
-- ========================================
CREATE TABLE IF NOT EXISTS health_reports (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '报告ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    report_type TINYINT NOT NULL COMMENT '报告类型(1-每日,2-每周,3-每月)',
    period_start DATE COMMENT '周期开始日期',
    period_end DATE COMMENT '周期结束日期',
    score INT COMMENT '健康评分',
    summary TEXT COMMENT '总结',
    suggestions TEXT COMMENT '建议',
    next_focus TEXT COMMENT '下周重点',
    report_url VARCHAR(500) COMMENT '报告详情URL',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_user_id (user_id),
    INDEX idx_report_type (report_type),
    INDEX idx_period (period_start, period_end)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康报告表';

-- ========================================
-- 20. 提醒表
-- ========================================
CREATE TABLE IF NOT EXISTS reminders (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '提醒ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    reminder_type TINYINT NOT NULL COMMENT '提醒类型(1-用餐提醒,2-营养缺口提醒,3-食材过期提醒)',
    title VARCHAR(200) COMMENT '标题',
    content TEXT COMMENT '内容',
    reminder_time DATETIME COMMENT '提醒时间',
    repeat_type TINYINT DEFAULT 0 COMMENT '重复类型(0-不重复,1-每天,2-工作日,3-自定义)',
    repeat_days VARCHAR(50) COMMENT '重复日期(如1,3,5表示周一三五)',
    related_id BIGINT COMMENT '关联ID(如食材ID)',
    status TINYINT DEFAULT 1 COMMENT '状态(0-已关闭,1-启用)',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_user_id (user_id),
    INDEX idx_reminder_type (reminder_type),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='提醒表';

-- ========================================
-- 21. 反馈表
-- ========================================
CREATE TABLE IF NOT EXISTS feedbacks (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '反馈ID',
    user_id BIGINT COMMENT '用户ID',
    content TEXT NOT NULL COMMENT '反馈内容',
    feedback_type TINYINT DEFAULT 4 COMMENT '反馈类型(1-建议,2-bug,3-投诉,4-其他)',
    contact_info VARCHAR(100) COMMENT '联系方式',
    status TINYINT DEFAULT 0 COMMENT '状态(0-未处理,1-已处理)',
    reply TEXT COMMENT '回复内容',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_user_id (user_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='反馈表';

-- ========================================
-- 22. 饮食日记表
-- ========================================
CREATE TABLE IF NOT EXISTS diet_diaries (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '日记ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    content TEXT COMMENT '内容',
    image_urls TEXT COMMENT '图片URLs,逗号分隔',
    record_id BIGINT COMMENT '关联饮食记录ID',
    likes INT DEFAULT 0 COMMENT '点赞数',
    status TINYINT DEFAULT 1 COMMENT '状态(0-删除,1-正常)',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_user_id (user_id),
    INDEX idx_record_id (record_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='饮食日记表';

-- ========================================
-- 初始化数据
-- ========================================

-- 插入营养成分数据
INSERT INTO nutrients (name, unit, abbreviation, description, sort_order) VALUES
('热量', 'kcal', 'Energy', '能量', 1),
('蛋白质', 'g', 'Protein', '蛋白质', 2),
('脂肪', 'g', 'Fat', '脂肪', 3),
('碳水化合物', 'g', 'Carb', '碳水化合物', 4),
('膳食纤维', 'g', 'Fiber', '膳食纤维', 5),
('钙', 'mg', 'Ca', '钙', 6),
('铁', 'mg', 'Fe', '铁', 7),
('维生素A', 'μg', 'VA', '维生素A', 8),
('维生素C', 'mg', 'VC', '维生素C', 9),
('维生素E', 'mg', 'VE', '维生素E', 10);

-- 插入食材分类数据
INSERT INTO food_categories (name, parent_id, sort_order) VALUES
('蔬菜类', NULL, 1),
('水果类', NULL, 2),
('肉类', NULL, 3),
('水产类', NULL, 4),
('蛋奶类', NULL, 5),
('谷物类', NULL, 6),
('豆类', NULL, 7),
('坚果类', NULL, 8);

-- ========================================
-- 数据库初始化完成
-- ========================================
