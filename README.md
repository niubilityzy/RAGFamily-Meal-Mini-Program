# 🍽️ RAGFamily Meal - 智能膳食管理系统

[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-2.7.18-green.svg)](https://spring.io/projects/spring-boot)
[![Vue.js](https://img.shields.io/badge/Vue.js-3.3.4-brightgreen.svg)](https://vuejs.org/)
[![Uni-app](https://img.shields.io/badge/Uni--app-3.0-blue.svg)](https://uniapp.dcloud.net.cn/)
[![Java](https://img.shields.io/badge/Java-1.8-orange.svg)](https://www.java.com/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> 基于 RAG（检索增强生成）技术的智能家庭膳食管理系统，提供个性化营养推荐、智能菜谱推荐、饮食记录分析等功能。

## 📋 项目简介

本项目是一个完整的膳食管理解决方案，包含三个核心模块：

- **🖥️ 管理后台 (admin-web)** - Vue3 + Element Plus 构建的管理员后台
- **📱 用户小程序 (frontend)** - Uni-app 开发的微信小程序，面向普通用户
- **⚙️ 后端服务 (src)** - Spring Boot + MyBatis + Redis + Milvus 构建的高性能后端

### ✨ 核心功能

| 模块 | 功能描述 |
|------|----------|
| 🥗 **智能菜谱推荐** | 基于 RAG 技术，根据用户健康目标、饮食限制智能推荐菜谱 |
| 📊 **营养分析** | 自动计算每日营养摄入，分析营养缺口 |
| 👨‍👩‍👧‍👦 **家庭管理** | 支持家庭成员共享，协同管理家庭膳食 |
| 📝 **饮食记录** | 记录每日饮食，追踪营养摄入情况 |
| 🤖 **AI 助手** | 基于 GLM-4 大模型的智能膳食顾问 |
| 📈 **健康报告** | 生成周/月度健康分析报告 |
| 🔔 **智能提醒** | 根据营养缺口推送个性化饮食建议 |

## 🏗️ 技术架构

### 后端技术栈

```
┌─────────────────────────────────────────────────────────────┐
│                        前端层                               │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │  管理后台     │  │   小程序      │  │   其他客户端  │      │
│  │  (Vue3)      │  │  (Uni-app)   │  │              │      │
│  └──────────────┘  └──────────────┘  └──────────────┘      │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      API 网关层                             │
│              Spring Boot + JWT 认证                         │
└─────────────────────────────────────────────────────────────┘
                              │
        ┌─────────────────────┼─────────────────────┐
        ▼                     ▼                     ▼
┌──────────────┐    ┌──────────────────┐   ┌──────────────┐
│   业务服务    │    │    RAG 服务       │   │   数据访问    │
│  - 用户服务   │    │  - 向量检索       │   │  - MyBatis   │
│  - 菜谱服务   │    │  - 语义搜索       │   │  - Redis     │
│  - 饮食记录   │    │  - GLM-4 AI      │   │  - Milvus    │
│  - 家庭服务   │    │  - 协同过滤       │   │              │
└──────────────┘    └──────────────────┘   └──────────────┘
        │                     │                     │
        └─────────────────────┼─────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      数据存储层                             │
│   MySQL 8.0  │  Redis  │  Milvus (向量数据库)  │  RabbitMQ │
└─────────────────────────────────────────────────────────────┘
```

### 核心技术

| 技术 | 版本 | 用途 |
|------|------|------|
| Spring Boot | 2.7.18 | 后端框架 |
| MyBatis | 2.3.2 | ORM 框架 |
| MySQL | 8.0.33 | 关系型数据库 |
| Redis | - | 缓存、会话存储 |
| Milvus | 2.3.x | 向量数据库，用于语义搜索 |
| RabbitMQ | - | 消息队列 |
| Elasticsearch | - | 全文搜索引擎 |
| JWT | 0.11.5 | 身份认证 |
| GLM-4 | - | 智谱 AI 大模型 |
| Vue.js | 3.3.4 | 管理后台前端 |
| Element Plus | 2.3.14 | UI 组件库 |
| Uni-app | 3.0 | 小程序框架 |

## 📁 项目结构

```
RAGFamily-Meal-Mini-Program/
├── 📁 admin-web/                 # 管理后台前端
│   ├── src/
│   │   ├── api/                  # API 接口
│   │   ├── router/               # 路由配置
│   │   ├── store/                # Pinia 状态管理
│   │   ├── views/                # 页面组件
│   │   │   ├── category/         # 分类管理
│   │   │   ├── food/             # 食材管理
│   │   │   ├── recipe/           # 菜谱管理
│   │   │   ├── user/             # 用户管理
│   │   │   └── feedback/         # 反馈管理
│   │   ├── App.vue
│   │   └── main.js
│   └── package.json
│
├── 📁 frontend/                  # Uni-app 小程序
│   ├── api/                      # API 接口
│   ├── pages/                    # 页面目录
│   │   ├── mainPage/             # 首页
│   │   ├── foodPage/             # 食材页
│   │   ├── dayEatPage/           # 今日饮食
│   │   ├── healthPage/           # 健康报告
│   │   ├── minePage/             # 个人中心
│   │   ├── aiRecommend/          # AI 推荐
│   │   ├── dietPlan/             # 膳食计划
│   │   └── ...
│   ├── static/                   # 静态资源
│   ├── uni_modules/              # Uni-ui 组件
│   └── manifest.json
│
├── 📁 src/main/java/com/         # Java 后端源码
│   ├── algorithm/                # 算法模块
│   │   ├── CollaborativeFiltering.java  # 协同过滤
│   │   └── NutritionCalculator.java     # 营养计算
│   ├── config/                   # 配置类
│   ├── controller/               # 控制器层
│   │   ├── AdminController.java  # 管理员接口
│   │   ├── UserController.java   # 用户接口
│   │   ├── DietaryController.java # 膳食接口
│   │   ├── FamilyController.java # 家庭接口
│   │   └── RAGController.java    # RAG 智能接口
│   ├── domain/                   # 实体类
│   ├── dto/                      # 数据传输对象
│   ├── mapper/                   # MyBatis Mapper
│   ├── rag/                      # RAG 核心模块
│   │   ├── RAGService.java       # RAG 服务
│   │   ├── VectorSearchService.java     # 向量搜索
│   │   ├── EmbeddingService.java        # 文本嵌入
│   │   ├── RecipeRAGService.java        # 菜谱推荐
│   │   ├── DietPlanRAGService.java      # 膳食计划
│   │   └── ...
│   ├── service/                  # 业务服务层
│   └── util/                     # 工具类
│
├── 📁 src/main/resources/
│   ├── mapperxml/                # MyBatis XML
│   ├── application.yml           # 配置文件
│   └── init.sql                  # 数据库初始化脚本
│
├── 📄 pom.xml                    # Maven 配置
├── 📄 API文档.md                  # 接口文档
└── 📄 README.md                  # 项目说明
```

## 🚀 快速开始

### 环境要求

- JDK 1.8+
- MySQL 8.0+
- Redis 6.0+
- Milvus 2.3+
- Node.js 16+
- Maven 3.6+

### 1. 克隆项目

```bash
git clone https://github.com/niubilityzy/RAGFamily-Meal-Mini-Program.git
cd RAGFamily-Meal-Mini-Program
```

### 2. 数据库初始化

```bash
# 创建数据库
mysql -u root -p -e "CREATE DATABASE dietary_model CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

# 导入初始化脚本
mysql -u root -p dietary_model < src/main/resources/init.sql
```

### 3. 配置后端

编辑 `src/main/resources/application.yml`：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/dietary_model?useUnicode=true&characterEncoding=utf-8&serverTimezone=Asia/Shanghai
    username: your_username
    password: your_password
  
  redis:
    host: localhost
    port: 6379
    password: your_redis_password

# Milvus 向量数据库配置
milvus:
  host: localhost
  port: 19530

# 智谱 AI API Key
zhipu:
  api-key: your_zhipu_api_key
```

### 4. 启动后端服务

```bash
# 方式一：使用 Maven
mvn spring-boot:run

# 方式二：打包后运行
mvn clean package
java -jar target/dietary_model-0.0.1-SNAPSHOT.jar
```

服务启动后访问：http://localhost:8080

### 5. 启动管理后台

```bash
cd admin-web
npm install
npm run serve
```

访问：http://localhost:8081

### 6. 启动小程序

使用 HBuilderX 打开 `frontend` 目录，运行到微信小程序模拟器或真机调试。

## 📚 API 接口文档

详细的接口文档请查看 [API文档.md](./API文档.md)

### 主要接口分类

| 接口分类 | 基础路径 | 说明 |
|----------|----------|------|
| 管理员接口 | `/admin/**` | 菜谱、食材、用户、反馈管理 |
| 用户接口 | `/user/**` | 登录、注册、个人信息 |
| 膳食接口 | `/diet/**` | 饮食记录、营养计算 |
| 家庭接口 | `/family/**` | 家庭组、成员管理 |
| RAG 智能接口 | `/rag/**` | AI 推荐、语义搜索、健康报告 |

## 🔧 核心功能实现

### RAG 智能推荐流程

```
用户输入需求
    │
    ▼
┌─────────────────┐
│  需求理解 (GLM-4) │
└─────────────────┘
    │
    ▼
┌─────────────────┐
│  向量检索 (Milvus) │ ← 菜谱/食材向量库
└─────────────────┘
    │
    ▼
┌─────────────────┐
│  重排序/精排      │
└─────────────────┘
    │
    ▼
┌─────────────────┐
│  生成推荐结果     │
└─────────────────┘
```

### 协同过滤推荐

基于用户的协同过滤算法，分析用户历史行为，推荐相似用户喜欢的菜谱。

### 营养计算算法

基于 Mifflin-St Jeor 公式计算基础代谢率(BMR)，结合活动系数计算每日总能量消耗(TDEE)。

## 📝 开发计划

- [x] 基础架构搭建
- [x] 用户认证系统
- [x] 菜谱/食材管理
- [x] 饮食记录功能
- [x] RAG 智能推荐
- [x] 家庭管理功能
- [x] 健康报告生成
- [ ] 食物识别（图像识别）
- [ ] 语音交互功能
- [ ] 社交分享功能

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

1. Fork 本仓库
2. 创建你的特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交你的修改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开一个 Pull Request

## 📄 许可证

本项目采用 [MIT](LICENSE) 许可证开源。

## 👨‍💻 作者

- **niubilityzy** - *Initial work* - [GitHub](https://github.com/niubilityzy)

## 🙏 致谢

- [智谱 AI](https://open.bigmodel.cn/) - 提供 GLM-4 大模型支持
- [Milvus](https://milvus.io/) - 向量数据库
- [Spring Boot](https://spring.io/projects/spring-boot) - 后端框架
- [Vue.js](https://vuejs.org/) - 前端框架
- [Uni-app](https://uniapp.dcloud.net.cn/) - 小程序框架

---

> ⭐ 如果这个项目对你有帮助，请给它一个 Star！
