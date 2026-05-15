# 膳食管理系统 API 接口文档

## 基础信息

- **基础URL**: `http://localhost:8080/api`
- **响应格式**: JSON
- **统一响应结构**:

```json
{
  "code": 200,        // 状态码，200表示成功
  "message": "操作成功", // 提示信息
  "data": {}          // 响应数据
}
```

---

## 一、管理员后台接口 (/admin)

### 1. 菜谱管理

#### 1.1 获取菜谱列表
- **接口**: `GET /admin/recipe/list`
- **参数**:
  | 参数名 | 类型 | 必填 | 说明 |
  |--------|------|------|------|
  | pageNum | Integer | 否 | 页码，默认1 |
  | pageSize | Integer | 否 | 每页数量，默认10 |
  | keyword | String | 否 | 关键词搜索（名称/描述） |
  | difficulty | Integer | 否 | 难度：1-简单，2-中等，3-困难 |
  | suitableDiet | Byte | 否 | 适合目标：1-减脂，2-增重，3-维持健康 |

- **响应数据** (PageInfo<Recipes>):
```json
{
  "code": 200,
  "data": {
    "list": [
      {
        "id": 1,
        "name": "宫保鸡丁",
        "cuisineType": "川菜",
        "cookingMethod": "炒",
        "difficulty": 2,
        "cookingTime": 30,
        "servings": 2,
        "totalCalories": 350,
        "suitableDiet": 1,
        "views": 100,
        "likes": 50,
        "status": 1,
        "createdTime": "2024-01-01 10:00:00"
      }
    ],
    "total": 100,
    "pageNum": 1,
    "pageSize": 10
  }
}
```

#### 1.2 获取菜谱详情
- **接口**: `GET /admin/recipe/{id}`
- **参数**: id - 菜谱ID (Path)
- **响应数据** (Recipes):
```json
{
  "code": 200,
  "data": {
    "id": 1,
    "name": "宫保鸡丁",
    "coverImageUrl": "http://xxx.jpg",
    "description": "经典川菜",
    "cookingTime": 30,
    "difficulty": 2,
    "servings": 2,
    "totalCalories": 350,
    "cuisineType": "川菜",
    "cookingMethod": "炒",
    "suitableDiet": 1,
    "status": 1,
    "foods": [
      {
        "id": 1,
        "foodId": 1,
        "foodName": "鸡胸肉",
        "quantity": 200,
        "unit": "g",
        "usageDesc": "切块"
      }
    ],
    "steps": [
      {
        "id": 1,
        "stepNumber": 1,
        "description": "鸡肉切块",
        "imageUrl": "http://xxx.jpg"
      }
    ]
  }
}
```

#### 1.3 新增菜谱
- **接口**: `POST /admin/recipe`
- **请求体** (Recipes):
```json
{
  "name": "宫保鸡丁",
  "coverImageUrl": "http://xxx.jpg",
  "description": "经典川菜",
  "cookingTime": 30,
  "difficulty": 2,
  "servings": 2,
  "totalCalories": 350,
  "cuisineType": "川菜",
  "cookingMethod": "炒",
  "suitableDiet": 1,
  "foods": [
    {
      "foodId": 1,
      "quantity": 200,
      "unit": "g",
      "usageDesc": "切块"
    }
  ],
  "steps": [
    {
      "stepNumber": 1,
      "description": "鸡肉切块",
      "imageUrl": "http://xxx.jpg"
    }
  ]
}
```

#### 1.4 修改菜谱
- **接口**: `PUT /admin/recipe/{id}`
- **参数**: id - 菜谱ID (Path)
- **请求体**: 同新增菜谱

#### 1.5 删除菜谱
- **接口**: `DELETE /admin/recipe/{id}`
- **参数**: id - 菜谱ID (Path)

---

### 2. 食材管理

#### 2.1 获取食材列表
- **接口**: `GET /admin/food/list`
- **参数**:
  | 参数名 | 类型 | 必填 | 说明 |
  |--------|------|------|------|
  | pageNum | Integer | 否 | 页码，默认1 |
  | pageSize | Integer | 否 | 每页数量，默认10 |
  | keyword | String | 否 | 关键词搜索 |
  | categoryId | Long | 否 | 分类ID |
  | season | String | 否 | 时令季节 |

- **响应数据** (PageInfo<FoodListVO>):
```json
{
  "code": 200,
  "data": {
    "list": [
      {
        "id": 1,
        "name": "鸡胸肉",
        "scientificName": "Gallus gallus",
        "categoryId": 1,
        "categoryName": "肉类",
        "origin": "中国",
        "season": "全年",
        "shelfLife": "7",
        "imageUrl": "http://xxx.jpg",
        "calories": 165.00,
        "protein": 31.00
      }
    ],
    "total": 100
  }
}
```

#### 2.2 获取食材详情
- **接口**: `GET /admin/food/{id}`
- **参数**: id - 食材ID (Path)
- **响应数据** (FoodDetailVO):
```json
{
  "code": 200,
  "data": {
    "id": 1,
    "name": "鸡胸肉",
    "scientificName": "Gallus gallus",
    "categoryId": 1,
    "categoryName": "肉类",
    "origin": "中国",
    "season": "全年",
    "shelfLife": "7",
    "suitablePeople": "健身人群",
    "tabooPeople": "无",
    "description": "高蛋白低脂肪",
    "imageUrl": "http://xxx.jpg",
    "nutrients": [
      {
        "nutrientId": 1,
        "nutrientName": "热量",
        "unit": "kcal",
        "content": 165.00
      },
      {
        "nutrientId": 2,
        "nutrientName": "蛋白质",
        "unit": "g",
        "content": 31.00
      }
    ]
  }
}
```

#### 2.3 新增食材
- **接口**: `POST /admin/food`
- **请求体** (Foods):
```json
{
  "name": "鸡胸肉",
  "scientificName": "Gallus gallus",
  "categoryId": 1,
  "imageUrl": "http://xxx.jpg",
  "origin": "中国",
  "season": "全年",
  "shelfLife": 7,
  "suitablePeople": "健身人群",
  "tabooPeople": "无",
  "description": "高蛋白低脂肪"
}
```

#### 2.4 修改食材
- **接口**: `PUT /admin/food/{id}`
- **参数**: id - 食材ID (Path)
- **请求体**: 同新增食材

#### 2.5 删除食材
- **接口**: `DELETE /admin/food/{id}`
- **参数**: id - 食材ID (Path)

#### 2.6 保存食材营养成分
- **接口**: `POST /admin/food/{foodId}/nutrients`
- **参数**: foodId - 食材ID (Path)
- **请求体** (List<FoodNutrients>):
```json
[
  {
    "nutrientId": 1,
    "content": 165.00
  },
  {
    "nutrientId": 2,
    "content": 31.00
  }
]
```

---

### 3. 分类管理

#### 3.1 获取分类列表
- **接口**: `GET /admin/category/list`
- **响应数据** (List<FoodCategories>):
```json
{
  "code": 200,
  "data": [
    {
      "id": 1,
      "name": "肉类",
      "description": "各种肉类食材",
      "sortOrder": 1
    }
  ]
}
```

#### 3.2 新增分类
- **接口**: `POST /admin/category`
- **请求体**:
```json
{
  "name": "肉类",
  "description": "各种肉类食材",
  "sortOrder": 1
}
```

#### 3.3 修改分类
- **接口**: `PUT /admin/category/{id}`
- **请求体**: 同新增分类

#### 3.4 删除分类
- **接口**: `DELETE /admin/category/{id}`

---

### 4. 营养成分管理

#### 4.1 获取营养成分列表
- **接口**: `GET /admin/nutrient/list`
- **响应数据** (List<Nutrients>):
```json
{
  "code": 200,
  "data": [
    {
      "id": 1,
      "name": "热量",
      "unit": "kcal",
      "description": "食物能量单位",
      "sortOrder": 1
    }
  ]
}
```

#### 4.2 新增营养成分
- **接口**: `POST /admin/nutrient`
- **请求体**:
```json
{
  "name": "热量",
  "unit": "kcal",
  "description": "食物能量单位",
  "sortOrder": 1
}
```

#### 4.3 修改营养成分
- **接口**: `PUT /admin/nutrient/{id}`

#### 4.4 删除营养成分
- **接口**: `DELETE /admin/nutrient/{id}`

---

### 5. 用户反馈管理

#### 5.1 获取反馈列表
- **接口**: `GET /admin/feedback/list`
- **参数**:
  | 参数名 | 类型 | 必填 | 说明 |
  |--------|------|------|------|
  | pageNum | Integer | 否 | 页码，默认1 |
  | pageSize | Integer | 否 | 每页数量，默认10 |
  | feedbackType | Integer | 否 | 反馈类型：1-建议，2-Bug，3-投诉，4-其他 |
  | status | Integer | 否 | 状态：0-未处理，1-已处理 |

- **响应数据** (PageInfo<Feedbacks>):
```json
{
  "code": 200,
  "data": {
    "list": [
      {
        "id": 1,
        "content": "建议增加更多菜谱",
        "feedbackType": 1,
        "contactInfo": "13800138000",
        "status": 0,
        "reply": null,
        "createdTime": "2024-01-01 10:00:00"
      }
    ],
    "total": 50
  }
}
```

#### 5.2 更新反馈状态
- **接口**: `PUT /admin/feedback/{id}/status`
- **请求体**:
```json
{
  "status": 1
}
```

#### 5.3 回复反馈
- **接口**: `POST /admin/feedback/{id}/reply`
- **请求体**:
```json
{
  "reply": "感谢您的建议，我们会尽快添加更多菜谱"
}
```

#### 5.4 删除反馈
- **接口**: `DELETE /admin/feedback/{id}`

---

### 6. 用户管理

#### 6.1 获取用户列表
- **接口**: `GET /admin/user/list`
- **参数**:
  | 参数名 | 类型 | 必填 | 说明 |
  |--------|------|------|------|
  | pageNum | Integer | 否 | 页码，默认1 |
  | pageSize | Integer | 否 | 每页数量，默认10 |
  | username | String | 否 | 用户名搜索 |
  | phone | String | 否 | 手机号搜索 |
  | status | Integer | 否 | 状态：0-禁用，1-正常 |

- **响应数据** (PageInfo<Users>):
```json
{
  "code": 200,
  "data": {
    "list": [
      {
        "id": 1,
        "username": "zhangsan",
        "nickname": "张三",
        "email": "zhangsan@example.com",
        "phone": "13800138000",
        "gender": 1,
        "age": 25,
        "healthGoal": 1,
        "status": 1,
        "createdTime": "2024-01-01 10:00:00"
      }
    ],
    "total": 100
  }
}
```

#### 6.2 更新用户状态
- **接口**: `PUT /admin/user/{id}/status`
- **请求体**:
```json
{
  "status": 0
}
```

---

## 二、用户接口 (/user)

### 2.1 用户登录
- **接口**: `POST /user/login`
- **请求体** (LoginRequest):
```json
{
  "username": "zhangsan",
  "password": "123456"
}
```
- **响应数据** (LoginResponse):
```json
{
  "code": 200,
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIs...",
    "userId": 1,
    "username": "zhangsan",
    "nickname": "张三"
  }
}
```

### 2.2 用户注册
- **接口**: `POST /user/register`
- **请求体** (RegisterRequest):
```json
{
  "username": "zhangsan",
  "password": "123456",
  "nickname": "张三",
  "phone": "13800138000"
}
```

### 2.3 获取用户信息
- **接口**: `GET /user/info`
- **请求头**: `Authorization: Bearer {token}`
- **响应数据** (Users):
```json
{
  "code": 200,
  "data": {
    "id": 1,
    "username": "zhangsan",
    "nickname": "张三",
    "email": "zhangsan@example.com",
    "phone": "13800138000",
    "gender": 1,
    "age": 25,
    "height": 175.0,
    "weight": 70.0,
    "activityLevel": 3,
    "healthGoal": 1,
    "basalMetabolicRate": 1500.0,
    "totalEnergyExpenditure": 2200.0
  }
}
```

### 2.4 更新用户信息
- **接口**: `PUT /user/info`
- **请求头**: `Authorization: Bearer {token}`
- **请求体** (Users):
```json
{
  "nickname": "张三",
  "email": "zhangsan@example.com",
  "phone": "13800138000",
  "gender": 1,
  "age": 25,
  "height": 175.0,
  "weight": 70.0,
  "activityLevel": 3,
  "healthGoal": 1
}
```

---

## 三、膳食管理接口

### 3.1 获取食材列表（前端）
- **接口**: `GET /food/list`
- **参数**:
  | 参数名 | 类型 | 必填 | 说明 |
  |--------|------|------|------|
  | categoryId | Long | 否 | 分类ID |
  | keyword | String | 否 | 关键词搜索 |

### 3.2 获取食材详情（前端）
- **接口**: `GET /food/{id}`

### 3.3 获取菜谱列表（前端）
- **接口**: `GET /recipe/list`
- **参数**:
  | 参数名 | 类型 | 必填 | 说明 |
  |--------|------|------|------|
  | difficulty | Integer | 否 | 难度 |
  | suitableDiet | Byte | 否 | 适合目标 |
  | keyword | String | 否 | 关键词 |

### 3.4 获取菜谱详情（前端）
- **接口**: `GET /recipe/{id}`

### 3.5 计算营养需求
- **接口**: `GET /nutrition/calculate`
- **请求头**: `Authorization: Bearer {token}`
- **响应数据** (NutrientNeeds):
```json
{
  "code": 200,
  "data": {
    "calories": 2200.0,
    "protein": 110.0,
    "carbs": 275.0,
    "fat": 73.0,
    "fiber": 30.0
  }
}
```

### 3.6 获取推荐菜谱
- **接口**: `GET /recommend/recipes`
- **请求头**: `Authorization: Bearer {token}`
- **响应数据** (List<Long>): 菜谱ID列表

### 3.7 添加饮食记录
- **接口**: `POST /diet/record`
- **请求头**: `Authorization: Bearer {token}`
- **请求体** (DietRecords):
```json
{
  "foodId": 1,
  "recipeId": null,
  "mealType": 1,
  "quantity": 200,
  "recordDate": "2024-01-01",
  "recordTime": "12:00:00"
}
```

### 3.8 获取饮食记录列表
- **接口**: `GET /diet/records`
- **请求头**: `Authorization: Bearer {token}`
- **参数**:
  | 参数名 | 类型 | 必填 | 说明 |
  |--------|------|------|------|
  | startDate | String | 否 | 开始日期 |
  | endDate | String | 否 | 结束日期 |

---

## 四、RAG智能接口 (/rag)

### 4.1 智能推荐菜谱
- **接口**: `POST /rag/recipe/recommend`
- **请求体**:
```json
{
  "availableIngredients": ["鸡胸肉", "胡萝卜"],
  "dietaryRestrictions": ["低盐"],
  "healthGoal": "减脂",
  "mealScene": "午餐",
  "topK": 5
}
```

### 4.2 语义搜索菜谱
- **接口**: `GET /rag/recipe/search`
- **参数**:
  | 参数名 | 类型 | 必填 | 说明 |
  |--------|------|------|------|
  | query | String | 是 | 搜索关键词 |
  | topK | int | 否 | 返回数量，默认10 |

### 4.3 语义搜索食材
- **接口**: `GET /rag/food/search`
- **参数**:
  | 参数名 | 类型 | 必填 | 说明 |
  |--------|------|------|------|
  | query | String | 是 | 搜索关键词 |
  | topK | int | 否 | 返回数量，默认10 |

### 4.4 生成个性化膳食方案
- **接口**: `POST /rag/diet-plan/generate`
- **请求头**: `Authorization: Bearer {token}`
- **请求体**:
```json
{
  "dietaryRestrictions": ["素食"],
  "preferences": ["清淡"]
}
```

### 4.5 生成周膳食计划
- **接口**: `POST /rag/diet-plan/weekly`
- **请求头**: `Authorization: Bearer {token}`
- **请求体**:
```json
{
  "dietaryRestrictions": ["低盐"]
}
```

### 4.6 营养缺口分析
- **接口**: `POST /rag/diet-plan/nutrition-gap`
- **请求头**: `Authorization: Bearer {token}`
- **请求体**:
```json
{
  "currentProtein": 50.0,
  "currentCarbs": 150.0,
  "currentFat": 40.0,
  "currentCalories": 1200.0
}
```

### 4.7 生成每日提醒
- **接口**: `POST /rag/reminder/daily`
- **请求头**: `Authorization: Bearer {token}`
- **请求体**:
```json
{
  "proteinGap": 20.0,
  "carbsGap": 50.0,
  "fatGap": 10.0,
  "caloriesGap": 300.0,
  "expiringFoods": ["牛奶", "鸡蛋"]
}
```

### 4.8 生成周报
- **接口**: `GET /rag/health-report/weekly`
- **请求头**: `Authorization: Bearer {token}`

### 4.9 生成月报
- **接口**: `GET /rag/health-report/monthly`
- **请求头**: `Authorization: Bearer {token}`

### 4.10 生成家庭膳食计划
- **接口**: `GET /rag/family/diet-plan/{familyId}`

### 4.11 推荐家庭菜谱
- **接口**: `GET /rag/family/recipes/{familyId}`
- **参数**: topK - 返回数量

### 4.12 分析家庭食材共享
- **接口**: `GET /rag/family/food-analysis/{familyId}`

### 4.13 相似菜谱推荐
- **接口**: `GET /rag/collaborative/similar/{recipeId}`
- **参数**: limit - 返回数量，默认5

### 4.14 热门菜谱
- **接口**: `GET /rag/collaborative/popular`
- **参数**: limit - 返回数量，默认10

---

## 附录：数据字典

### 性别
- 0: 未知
- 1: 男
- 2: 女

### 健康目标
- 1: 减脂
- 2: 增重
- 3: 维持健康

### 活动等级
- 1: 久坐
- 2: 轻度活动
- 3: 中度活动
- 4: 高度活动
- 5: 极高活动

### 餐次类型
- 1: 早餐
- 2: 午餐
- 3: 晚餐
- 4: 加餐

### 反馈类型
- 1: 建议
- 2: Bug
- 3: 投诉
- 4: 其他

### 状态
- 0: 禁用/未处理/下架
- 1: 启用/已处理/上架
