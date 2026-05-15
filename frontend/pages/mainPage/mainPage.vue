<template>
	<view class="main-container">
		<view class="header">
			<view class="user-info">
				<image class="avatar" :src="userInfo?.avatarUrl || '/static/uni.png'" mode="aspectFill"></image>
				<view class="greeting">
					<text class="hello">你好，{{ userInfo?.nickname || userInfo?.username || '用户' }}</text>
					<text class="date">{{ currentDate }}</text>
				</view>
			</view>
		</view>
		
		<view class="nutrition-card" @click="goToHealth">
			<view class="card-header">
				<view class="card-title-row">
					<text class="card-title">今日营养缺口</text>
					<view class="goal-tag" :style="{ background: goalTagColor }">
						<text>{{ todayAnalysis?.healthGoalText || healthGoalText }}</text>
					</view>
				</view>
				<text class="card-desc">还需摄入的营养素</text>
			</view>
			
			<!-- 加载状态 -->
			<view class="card-loading" v-if="loading">
				<view class="loading-spinner">
					<view class="spinner-ring"></view>
					<view class="spinner-ring"></view>
				</view>
				<text class="loading-text">加载中...</text>
			</view>
			
			<view class="nutrition-grid" v-else>
				<view class="nutrition-item">
					<view class="nutrition-value" :class="{ 'over-target': (todayAnalysis?.caloriesGap || 0) < 0 }">
						{{ formatGap(todayAnalysis?.caloriesGap) }}
					</view>
					<view class="nutrition-label">热量</view>
					<view class="nutrition-unit">kcal</view>
					<view class="progress-bar" v-if="todayAnalysis">
						<view class="progress-fill" :style="{ width: Math.min(todayAnalysis?.caloriesProgress || 0, 100) + '%' }"></view>
					</view>
				</view>
				<view class="nutrition-item">
					<view class="nutrition-value" :class="{ 'over-target': (todayAnalysis?.proteinGap || 0) < 0 }">
						{{ formatGap(todayAnalysis?.proteinGap) }}
					</view>
					<view class="nutrition-label">蛋白质</view>
					<view class="nutrition-unit">g</view>
					<view class="progress-bar" v-if="todayAnalysis">
						<view class="progress-fill" :style="{ width: Math.min(todayAnalysis?.proteinProgress || 0, 100) + '%' }"></view>
					</view>
				</view>
				<view class="nutrition-item">
					<view class="nutrition-value" :class="{ 'over-target': (todayAnalysis?.carbsGap || 0) < 0 }">
						{{ formatGap(todayAnalysis?.carbsGap) }}
					</view>
					<view class="nutrition-label">碳水</view>
					<view class="nutrition-unit">g</view>
					<view class="progress-bar" v-if="todayAnalysis">
						<view class="progress-fill" :style="{ width: Math.min(todayAnalysis?.carbsProgress || 0, 100) + '%' }"></view>
					</view>
				</view>
				<view class="nutrition-item">
					<view class="nutrition-value" :class="{ 'over-target': (todayAnalysis?.fatGap || 0) < 0 }">
						{{ formatGap(todayAnalysis?.fatGap) }}
					</view>
					<view class="nutrition-label">脂肪</view>
					<view class="nutrition-unit">g</view>
					<view class="progress-bar" v-if="todayAnalysis">
						<view class="progress-fill" :style="{ width: Math.min(todayAnalysis?.fatProgress || 0, 100) + '%' }"></view>
					</view>
				</view>
			</view>
			<view class="card-footer" v-if="!loading">
				<view class="footer-info">
					<text class="footer-text">今日已摄入 {{ todayAnalysis?.consumedCalories || 0 }} kcal</text>
					<text class="footer-target">/ 目标 {{ todayAnalysis?.targetCalories || nutritionData?.tdee || 0 }} kcal</text>
				</view>
				<text class="footer-arrow">→</text>
			</view>
		</view>
		
		<view class="section">
			<view class="section-header">
				<text class="section-title">今日饮食</text>
				<text class="section-more" @click="goToDiet">全部记录</text>
			</view>
			<view class="diet-summary">
				<view class="meal-item" v-for="meal in mealList" :key="meal.type">
					<view class="meal-icon" :style="{ background: meal.color }">
						<text>{{ meal.icon }}</text>
					</view>
					<view class="meal-info">
						<text class="meal-name">{{ meal.name }}</text>
						<text class="meal-calories">{{ meal.calories }} kcal</text>
					</view>
					<view class="meal-add" @click="addDietRecord(meal.type)">
						<text class="add-icon">+</text>
					</view>
				</view>
			</view>
		</view>
		
		<view class="ai-features-section">
			<view class="section-title">AI 智能功能</view>
			<view class="ai-grid">
				<view class="ai-item" @click="goToAIRecommend">
					<view class="ai-icon" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);">
						<text>🤖</text>
					</view>
					<text class="ai-name">智能推荐</text>
				</view>
				<view class="ai-item" @click="goToAISearch">
					<view class="ai-icon" style="background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);">
						<text>🔍</text>
					</view>
					<text class="ai-name">语义搜索</text>
				</view>
				<view class="ai-item" @click="goToDietPlan">
					<view class="ai-icon" style="background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);">
						<text>📋</text>
					</view>
					<text class="ai-name">膳食计划</text>
				</view>
				<view class="ai-item" @click="goToHealthReport">
					<view class="ai-icon" style="background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);">
						<text>📊</text>
					</view>
					<text class="ai-name">健康报告</text>
				</view>
			</view>
		</view>
		
	</view>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import api from '@/api/index.js'

const userInfo = ref(null)
const nutritionData = ref(null)
const todayAnalysis = ref(null)
const loading = ref(false)

const healthGoalMap = {
	1: { text: '减脂中', color: '#FF6B6B' },
	2: { text: '增重中', color: '#4D96FF' },
	3: { text: '维持健康', color: '#6BCB77' }
}

const healthGoalText = computed(() => {
	const goal = userInfo.value?.healthGoal || 3
	return healthGoalMap[goal]?.text || '维持健康'
})

const goalTagColor = computed(() => {
	const goal = userInfo.value?.healthGoal || 3
	return healthGoalMap[goal]?.color || '#6BCB77'
})

const mealList = reactive([
	{ type: 1, name: '早餐', icon: '🌅', color: '#FFD93D', calories: 0 },
	{ type: 2, name: '午餐', icon: '☀️', color: '#6BCB77', calories: 0 },
	{ type: 3, name: '晚餐', icon: '🌙', color: '#4D96FF', calories: 0 },
	{ type: 4, name: '加餐', icon: '🍪', color: '#FF6B6B', calories: 0 }
])

const currentDate = ref('')

const formatDate = () => {
	const now = new Date()
	const weekDays = ['周日', '周一', '周二', '周三', '周四', '周五', '周六']
	const month = now.getMonth() + 1
	const day = now.getDate()
	const weekDay = weekDays[now.getDay()]
	currentDate.value = `${month}月${day}日 ${weekDay}`
}

const loadUserInfo = async () => {
	// 先从缓存读取用户信息，立即显示
	const cached = uni.getStorageSync('userInfo')
	if (cached) {
		userInfo.value = cached
	}
	// 然后从服务器获取最新数据并更新缓存
	try {
		const res = await api.user.getInfo()
		if (res) {
			userInfo.value = res
			uni.setStorageSync('userInfo', res)
		}
	} catch (e) {
		console.error('获取用户信息失败', e)
		// 如果请求失败，确保至少显示缓存数据
		const cached = uni.getStorageSync('userInfo')
		if (cached && !userInfo.value) {
			userInfo.value = cached
		}
	}
}

const loadNutritionData = async () => {
	try {
		const res = await api.nutrition.calculate()
		nutritionData.value = res
	} catch (e) {
		console.error('获取营养数据失败', e)
	}
}

const loadTodayAnalysis = async () => {
	loading.value = true
	try {
		const res = await api.rag.getTodayAnalysis()
		todayAnalysis.value = res
	} catch (e) {
		console.error('获取今日分析失败', e)
	} finally {
		loading.value = false
	}
}

// 格式化营养缺口显示
const formatGap = (value) => {
	if (value === undefined || value === null) return 0
	const num = Number(value)
	if (num < 0) {
		return `+${Math.abs(num).toFixed(0)}`
	}
	return num.toFixed(0)
}

const loadTodayDietRecords = async () => {
	try {
		const today = new Date().toISOString().split('T')[0]
		const records = await api.diet.getRecords({
			startDate: today,
			endDate: today
		})
		if (records) {
			mealList.forEach(meal => {
				const mealRecords = records.filter(r => r.mealType === meal.type)
				meal.calories = mealRecords.reduce((sum, r) => sum + (r.totalCalories || 0), 0)
			})
		}
	} catch (e) {
		console.error('获取今日饮食记录失败', e)
	}
}

const goToHealth = () => {
	uni.switchTab({
		url: '/pages/healthPage/healthPage'
	})
}

const goToDiet = () => {
	uni.switchTab({
		url: '/pages/dayEatPage/dayEatPage'
	})
}

const addDietRecord = (mealType) => {
	uni.navigateTo({
		url: `/pages/addDietRecord/addDietRecord?mealType=${mealType}`
	})
}

const goToAIRecommend = () => {
	uni.navigateTo({
		url: '/pages/aiRecommend/aiRecommend'
	})
}

const goToAISearch = () => {
	uni.navigateTo({
		url: '/pages/aiSearch/aiSearch'
	})
}

const goToDietPlan = () => {
	uni.navigateTo({
		url: '/pages/dietPlan/dietPlan'
	})
}

const goToHealthReport = () => {
	uni.navigateTo({
		url: '/pages/healthReport/healthReport'
	})
}

const checkLogin = () => {
	const token = uni.getStorageSync('token')
	if (!token) {
		uni.reLaunch({
			url: '/pages/loginPage/loginPage'
		})
		return false
	}
	return true
}

onMounted(() => {
	if (!checkLogin()) return
	formatDate()
	loadUserInfo()
	loadNutritionData()
	loadTodayAnalysis()
	loadTodayDietRecords()

	// 监听 tabBar 点击事件
	uni.onTabItemTap((e) => {
		if (e.pagePath === 'pages/mainPage/mainPage') {
			formatDate()
			loadUserInfo()
			loadNutritionData()
			loadTodayAnalysis()
			loadTodayDietRecords()
		}
	})
})
</script>

<style scoped lang="scss">
.main-container {
	min-height: 100vh;
	background: #f5f5f5;
	padding-bottom: 40rpx;
}

.header {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	padding: 40rpx 30rpx 60rpx;
	
	.user-info {
		display: flex;
		align-items: center;
		
		.avatar {
			width: 100rpx;
			height: 100rpx;
			border-radius: 50%;
			background: #fff;
			margin-right: 20rpx;
		}
		
		.greeting {
			display: flex;
			flex-direction: column;
			
			.hello {
				font-size: 36rpx;
				font-weight: bold;
				color: #fff;
			}
			
			.date {
				font-size: 24rpx;
				color: rgba(255, 255, 255, 0.8);
				margin-top: 8rpx;
			}
		}
	}
}

.nutrition-card {
	margin: -30rpx 30rpx 30rpx;
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;
	box-shadow: 0 8rpx 24rpx rgba(0, 0, 0, 0.06);
	
	.card-header {
		margin-bottom: 30rpx;
		
		.card-title-row {
			display: flex;
			align-items: center;
			justify-content: space-between;
			margin-bottom: 12rpx;
			
			.card-title {
				font-size: 32rpx;
				font-weight: bold;
				color: #333;
			}
			
			.goal-tag {
				padding: 8rpx 20rpx;
				border-radius: 30rpx;
				
				text {
					font-size: 22rpx;
					color: #fff;
					font-weight: 500;
				}
			}
		}
		
		.card-desc {
			font-size: 24rpx;
			color: #999;
		}
	}
	
	// 卡片内加载状态
	.card-loading {
		display: flex;
		flex-direction: column;
		align-items: center;
		padding: 60rpx 0;
		
		.loading-spinner {
			position: relative;
			width: 80rpx;
			height: 80rpx;
			
			.spinner-ring {
				position: absolute;
				width: 100%;
				height: 100%;
				border: 4rpx solid transparent;
				border-top-color: #667eea;
				border-radius: 50%;
				animation: spin 1.5s linear infinite;
				
				&:nth-child(2) {
					width: 70%;
					height: 70%;
					top: 15%;
					left: 15%;
					border-top-color: #764ba2;
					animation-duration: 1s;
				}
			}
			
			@keyframes spin {
				0% { transform: rotate(0deg); }
				100% { transform: rotate(360deg); }
			}
		}
		
		.loading-text {
			font-size: 26rpx;
			color: #999;
			margin-top: 20rpx;
		}
	}
	
	.nutrition-grid {
		display: flex;
		justify-content: space-between;

		.nutrition-item {
			flex: 1;
			display: flex;
			flex-direction: column;
			align-items: center;

			.nutrition-value {
				font-size: 36rpx;
				font-weight: bold;
				color: #667eea;

				&.over-target {
					color: #FF6B6B;
				}
			}

			.nutrition-label {
				font-size: 22rpx;
				color: #666;
				margin-top: 8rpx;
			}

			.nutrition-unit {
				font-size: 18rpx;
				color: #999;
				margin-top: 4rpx;
			}

			.progress-bar {
				width: 80%;
				height: 6rpx;
				background: #f0f0f0;
				border-radius: 3rpx;
				margin-top: 12rpx;
				overflow: hidden;

				.progress-fill {
					height: 100%;
					background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
					border-radius: 3rpx;
					transition: width 0.3s ease;
				}
			}
		}
	}
	
	.card-footer {
		margin-top: 24rpx;
		padding-top: 24rpx;
		border-top: 1rpx solid #f0f0f0;
		display: flex;
		justify-content: space-between;
		align-items: center;

		.footer-info {
			display: flex;
			align-items: center;

			.footer-text {
				font-size: 24rpx;
				color: #333;
			}

			.footer-target {
				font-size: 24rpx;
				color: #999;
				margin-left: 8rpx;
			}
		}

		.footer-arrow {
			font-size: 28rpx;
			color: #667eea;
		}
	}
}

.section {
	margin: 30rpx;
	
	.section-header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		margin-bottom: 24rpx;
		
		.section-title {
			font-size: 32rpx;
			font-weight: bold;
			color: #333;
		}
		
		.section-more {
			font-size: 24rpx;
			color: #999;
		}
	}
}

.ai-features-section {
	margin: 30rpx;
	
	.section-title {
		font-size: 32rpx;
		font-weight: bold;
		color: #333;
		margin-bottom: 24rpx;
	}
	
	.ai-grid {
		display: flex;
		flex-wrap: wrap;
		gap: 20rpx;
		
		.ai-item {
			width: calc(25% - 15rpx);
			display: flex;
			flex-direction: column;
			align-items: center;
			
			.ai-icon {
				width: 100rpx;
				height: 100rpx;
				border-radius: 24rpx;
				display: flex;
				align-items: center;
				justify-content: center;
				font-size: 44rpx;
				margin-bottom: 12rpx;
			}
			
			.ai-name {
				font-size: 24rpx;
				color: #333;
			}
		}
	}
}

.diet-summary {
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;
	
	.meal-item {
		display: flex;
		align-items: center;
		padding: 20rpx 0;
		
		&:not(:last-child) {
			border-bottom: 1rpx solid #f0f0f0;
		}
		
		.meal-icon {
			width: 80rpx;
			height: 80rpx;
			border-radius: 20rpx;
			display: flex;
			align-items: center;
			justify-content: center;
			font-size: 36rpx;
			margin-right: 20rpx;
		}
		
		.meal-info {
			flex: 1;
			display: flex;
			flex-direction: column;
			
			.meal-name {
				font-size: 28rpx;
				color: #333;
				font-weight: 500;
			}
			
			.meal-calories {
				font-size: 24rpx;
				color: #999;
				margin-top: 8rpx;
			}
		}
		
		.meal-add {
			width: 60rpx;
			height: 60rpx;
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
			border-radius: 50%;
			display: flex;
			align-items: center;
			justify-content: center;
			
			.add-icon {
				font-size: 40rpx;
				color: #fff;
				line-height: 1;
			}
		}
	}
}

</style>
