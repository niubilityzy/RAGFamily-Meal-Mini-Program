import request from '@/utils/request.js'

export default {
	user: {
		register(data) {
			return request.post('/user/register', data)
		},
		login(data) {
			return request.post('/user/login', data)
		},
		getInfo() {
			return request.get('/user/info')
		},
		updateInfo(data) {
			return request.put('/user/info', data)
		}
	},
	food: {
		getList(params) {
			return request.get('/food/list', params)
		},
		getDetail(id) {
			return request.get('/food/' + id)
		}
	},
	recipe: {
		getList(params) {
			return request.get('/recipe/list', params)
		},
		getDetail(id) {
			return request.get('/recipe/' + id)
		}
	},
	nutrition: {
		calculate() {
			return request.get('/nutrition/calculate')
		}
	},
	recommend: {
		getRecipes() {
			return request.get('/recommend/recipes')
		}
	},
	diet: {
		addRecord(data) {
			return request.post('/diet/record', data)
		},
		getRecords(params) {
			return request.get('/diet/records', params)
		}
	},
	// RAG 智能接口
	rag: {
		// 智能推荐菜谱
		recommendRecipe(data) {
			return request.post('/rag/recipe/recommend', data)
		},
		// 语义搜索菜谱
		searchRecipe(query, topK = 10) {
			return request.get('/rag/recipe/search', { query, topK })
		},
		// 语义搜索食材
		searchFood(query, topK = 10) {
			return request.get('/rag/food/search', { query, topK })
		},
		// 生成个性化膳食方案
		generateDietPlan(data) {
			return request.post('/rag/diet-plan/generate', data)
		},
		// 生成周膳食计划
		generateWeeklyPlan(data) {
			return request.post('/rag/diet-plan/weekly', data)
		},
		// 营养缺口分析
		analyzeNutritionGap(data) {
			return request.post('/rag/diet-plan/nutrition-gap', data)
		},
		// 今日膳食分析
		getTodayAnalysis() {
			return request.get('/rag/diet-plan/today-analysis')
		},
		// 生成每日提醒
		generateDailyReminder(data) {
			return request.post('/rag/reminder/daily', data)
		},
		// 生成健康周报
		getWeeklyReport() {
			return request.get('/rag/health-report/weekly')
		},
		// 生成健康月报
		getMonthlyReport() {
			return request.get('/rag/health-report/monthly')
		},
		// 相似菜谱推荐
		getSimilarRecipes(recipeId, limit = 5) {
			return request.get(`/rag/collaborative/similar/${recipeId}`, { limit })
		},
		// 热门菜谱
		getPopularRecipes(limit = 10) {
			return request.get('/rag/collaborative/popular', { limit })
		}
	},
	// 反馈接口
	feedback: {
		submit(data) {
			return request.post('/user/feedback', data)
		}
	},
	// 家庭群组接口
	family: {
		// 创建家庭群组
		createGroup(data) {
			return request.post('/family/group', data)
		},
		// 获取用户家庭群组列表
		getGroupList() {
			return request.get('/family/group/list')
		},
		// 获取家庭群组详情
		getGroupDetail(familyId) {
			return request.get(`/family/group/${familyId}`)
		},
		// 更新家庭群组信息
		updateGroup(familyId, data) {
			return request.put(`/family/group/${familyId}`, data)
		},
		// 解散家庭群组
		deleteGroup(familyId) {
			return request.delete(`/family/group/${familyId}`)
		},
		// 邀请成员
		inviteMember(familyId, data) {
			return request.post(`/family/group/${familyId}/invite`, data)
		},
		// 移除成员
		removeMember(familyId, data) {
			return request.post(`/family/group/${familyId}/remove`, data)
		},
		// 退出家庭群组
		quitGroup(familyId) {
			return request.post(`/family/group/${familyId}/quit`)
		},
		// 添加家庭食材
		addFood(familyId, data) {
			return request.post(`/family/group/${familyId}/food`, data)
		},
		// 获取家庭食材列表
		getFoodList(familyId) {
			return request.get(`/family/group/${familyId}/food/list`)
		},
		// 更新家庭食材
		updateFood(foodId, data) {
			return request.put(`/family/food/${foodId}`, data)
		},
		// 删除家庭食材
		deleteFood(foodId) {
			return request.delete(`/family/food/${foodId}`)
		}
	}
}
