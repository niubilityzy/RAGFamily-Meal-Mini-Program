<template>
	<view class="plan-container">
		<view class="header">
			<view class="nav-bar">
				<view class="back-btn" @click="goBack">
					<text class="back-icon">←</text>
				</view>
			</view>
			<view class="header-title">智能膳食计划</view>
			<view class="header-desc">为您定制专属的营养膳食方案</view>
		</view>
		
		<view class="plan-tabs">
			<view 
				class="tab-item" 
				:class="{ active: activeTab === 'daily' }"
				@click="activeTab = 'daily'"
			>
				<text>今日方案</text>
			</view>
			<view 
				class="tab-item" 
				:class="{ active: activeTab === 'weekly' }"
				@click="activeTab = 'weekly'"
			>
				<text>周计划</text>
			</view>
		</view>
		
		<view class="plan-content" v-if="activeTab === 'daily'">
			<view class="preference-section">
				<view class="section-title">饮食偏好（可选）</view>
				<view class="tags-container">
					<view 
						class="tag-item" 
						v-for="tag in preferenceTags" 
						:key="tag"
						:class="{ active: selectedPreferences.includes(tag) }"
						@click="togglePreference(tag)"
					>
						{{ tag }}
					</view>
				</view>
				<button class="generate-btn" :loading="loading" @click="generateDailyPlan">
					生成今日方案
				</button>
			</view>

			<!-- AI生成加载状态 -->
			<view class="ai-loading-section" v-if="loading">
				<view class="ai-loading-spinner">
					<view class="spinner-ring"></view>
					<view class="spinner-ring"></view>
					<view class="spinner-ring"></view>
				</view>
				<view class="ai-loading-text">AI正在为您生成膳食方案</view>
				<view class="ai-loading-hint">请稍候，这可能需要几秒钟...</view>
				<view class="ai-loading-progress">
					<view class="progress-bar">
						<view class="progress-fill" :style="{ width: loadingProgress + '%' }"></view>
					</view>
					<view class="progress-text">{{ loadingProgress }}%</view>
				</view>
			</view>

			<!-- 日计划结果 - Markdown 文本展示 -->
		<view class="plan-result-markdown" v-if="dailyPlan && !loading">
			<view class="plan-header">
				<view class="plan-title-row">
					<text class="plan-date">{{ currentDate }} 膳食方案</text>
					<view class="plan-goal-tag" v-if="dailyPlan.healthGoal">
						<text>{{ dailyPlan.healthGoal }}</text>
					</view>
				</view>
				<view class="plan-nutrition-summary" v-if="dailyPlan.dailyCalories">
					<text class="summary-item">🔥 {{ dailyPlan.dailyCalories }} kcal</text>
					<text class="summary-item">🥩 蛋白质 {{ dailyPlan.dailyProtein }}g</text>
					<text class="summary-item">🍞 碳水 {{ dailyPlan.dailyCarbs }}g</text>
					<text class="summary-item">🥑 脂肪 {{ dailyPlan.dailyFat }}g</text>
				</view>
			</view>
			<view class="markdown-content">
				<text class="markdown-text">{{ dailyPlan.generatedPlan }}</text>
			</view>
		</view>
		</view>
		
		<view class="plan-content" v-if="activeTab === 'weekly'">
			<view class="preference-section">
				<view class="section-title">饮食限制（可选）</view>
				<view class="tags-container">
					<view 
						class="tag-item" 
						v-for="tag in restrictionTags" 
						:key="tag"
						:class="{ active: selectedRestrictions.includes(tag) }"
						@click="toggleRestriction(tag)"
					>
						{{ tag }}
					</view>
				</view>
				<button class="generate-btn" :loading="loading" @click="generateWeeklyPlan">
					生成周计划
				</button>
			</view>

			<!-- AI生成加载状态 -->
			<view class="ai-loading-section" v-if="loading">
				<view class="ai-loading-spinner">
					<view class="spinner-ring"></view>
					<view class="spinner-ring"></view>
					<view class="spinner-ring"></view>
				</view>
				<view class="ai-loading-text">AI正在为您生成周膳食计划</view>
				<view class="ai-loading-hint">请稍候，这可能需要几秒钟...</view>
				<view class="ai-loading-progress">
					<view class="progress-bar">
						<view class="progress-fill" :style="{ width: loadingProgress + '%' }"></view>
					</view>
					<view class="progress-text">{{ loadingProgress }}%</view>
				</view>
			</view>

			<!-- 周计划结果 - Markdown 文本展示 -->
		<view class="plan-result-markdown" v-if="weeklyPlan && weeklyPlan.generatedPlan && !loading">
			<view class="plan-header">
				<view class="plan-title-row">
					<text class="plan-date">本周膳食计划</text>
					<view class="plan-goal-tag" v-if="weeklyPlan.healthGoal">
						<text>{{ weeklyPlan.healthGoal }}</text>
					</view>
				</view>
				<view class="plan-nutrition-summary" v-if="weeklyPlan.dailyCalories">
					<text class="summary-item">🔥 {{ weeklyPlan.dailyCalories }} kcal/天</text>
					<text class="summary-item">🥩 蛋白质 {{ weeklyPlan.dailyProtein }}g</text>
					<text class="summary-item">🍞 碳水 {{ weeklyPlan.dailyCarbs }}g</text>
					<text class="summary-item">🥑 脂肪 {{ weeklyPlan.dailyFat }}g</text>
				</view>
			</view>
			<view class="markdown-content">
				<text class="markdown-text">{{ weeklyPlan.generatedPlan }}</text>
			</view>
		</view>
		</view>
	</view>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import api from '@/api/index.js'

const activeTab = ref('daily')
const loading = ref(false)
const dailyPlan = ref(null)
const weeklyPlan = ref(null)
const selectedPreferences = ref([])
const selectedRestrictions = ref([])
const userInfo = ref(null)
const nutritionData = ref(null)
const loadingProgress = ref(0)
const loadingTimer = ref(null)

const preferenceTags = ['清淡', '辛辣', '甜味', '酸味', '香脆', '软嫩']
const restrictionTags = ['素食', '无麸质', '低盐', '低糖', '无海鲜', '无坚果']

const currentDate = computed(() => {
	const now = new Date()
	return `${now.getMonth() + 1}月${now.getDate()}日`
})

const togglePreference = (tag) => {
	const index = selectedPreferences.value.indexOf(tag)
	if (index > -1) {
		selectedPreferences.value.splice(index, 1)
	} else {
		selectedPreferences.value.push(tag)
	}
}

const toggleRestriction = (tag) => {
	const index = selectedRestrictions.value.indexOf(tag)
	if (index > -1) {
		selectedRestrictions.value.splice(index, 1)
	} else {
		selectedRestrictions.value.push(tag)
	}
}

const generateDailyPlan = async () => {
	loading.value = true
	loadingProgress.value = 0
	startLoadingProgress()
	try {
		const res = await api.rag.generateDietPlan({
			preferences: selectedPreferences.value,
			healthGoal: userInfo.value?.healthGoal,
			bmr: nutritionData.value?.bmr,
			tdee: nutritionData.value?.tdee
		})
		dailyPlan.value = res
	} catch (e) {
		console.error('生成计划失败', e)
		uni.showToast({
			title: '生成失败，请重试',
			icon: 'none'
		})
	} finally {
		stopLoadingProgress()
		loading.value = false
	}
}

const generateWeeklyPlan = async () => {
	loading.value = true
	loadingProgress.value = 0
	startLoadingProgress()
	try {
		const res = await api.rag.generateWeeklyPlan({
			dietaryRestrictions: selectedRestrictions.value,
			healthGoal: userInfo.value?.healthGoal,
			bmr: nutritionData.value?.bmr,
			tdee: nutritionData.value?.tdee
		})
		weeklyPlan.value = res
	} catch (e) {
		console.error('生成周计划失败', e)
		uni.showToast({
			title: '生成失败，请重试',
			icon: 'none'
		})
	} finally {
		stopLoadingProgress()
		loading.value = false
	}
}

// 启动加载进度动画
const startLoadingProgress = () => {
	loadingProgress.value = 10
	loadingTimer.value = setInterval(() => {
		if (loadingProgress.value < 90) {
			loadingProgress.value += Math.random() * 15
			if (loadingProgress.value > 90) {
				loadingProgress.value = 90
			}
		}
	}, 500)
}

// 停止加载进度动画
const stopLoadingProgress = () => {
	if (loadingTimer.value) {
		clearInterval(loadingTimer.value)
		loadingTimer.value = null
	}
	loadingProgress.value = 100
	setTimeout(() => {
		loadingProgress.value = 0
	}, 300)
}

// 加载用户信息和营养数据
const loadUserData = async () => {
	try {
		const [userRes, nutritionRes] = await Promise.all([
			api.user.getInfo(),
			api.nutrition.calculate()
		])
		userInfo.value = userRes
		nutritionData.value = nutritionRes
	} catch (e) {
		console.error('加载用户数据失败', e)
	}
}

onMounted(() => {
	loadUserData()
})

const goBack = () => {
	uni.navigateBack()
}
</script>

<style scoped lang="scss">
.plan-container {
	min-height: 100vh;
	background: #f5f5f5;
	padding-bottom: 40rpx;
}

.header {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	padding: 20rpx 30rpx 60rpx;
	
	.nav-bar {
		display: flex;
		align-items: center;
		margin-bottom: 20rpx;
		
		.back-btn {
			width: 60rpx;
			height: 60rpx;
			display: flex;
			align-items: center;
			justify-content: center;
			
			.back-icon {
				font-size: 40rpx;
				color: #fff;
			}
		}
	}
	
	.header-title {
		font-size: 40rpx;
		font-weight: bold;
		color: #fff;
	}
	
	.header-desc {
		font-size: 24rpx;
		color: rgba(255, 255, 255, 0.8);
		margin-top: 16rpx;
	}
}

.plan-tabs {
	display: flex;
	background: #fff;
	margin: -30rpx 30rpx 30rpx;
	border-radius: 16rpx;
	padding: 10rpx;
	box-shadow: 0 4rpx 16rpx rgba(0, 0, 0, 0.06);
	
	.tab-item {
		flex: 1;
		text-align: center;
		padding: 20rpx 0;
		font-size: 28rpx;
		color: #666;
		border-radius: 12rpx;
		
		&.active {
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
			color: #fff;
			font-weight: 500;
		}
	}
}

.plan-content {
	padding: 0 30rpx;
}

.preference-section {
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;
	margin-bottom: 30rpx;
	
	.section-title {
		font-size: 30rpx;
		font-weight: 500;
		color: #333;
		margin-bottom: 20rpx;
	}
}

.tags-container {
	display: flex;
	flex-wrap: wrap;
	gap: 16rpx;
	margin-bottom: 30rpx;
	
	.tag-item {
		padding: 12rpx 24rpx;
		background: #f5f5f5;
		border-radius: 30rpx;
		font-size: 26rpx;
		color: #666;
		
		&.active {
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
			color: #fff;
		}
	}
}

.generate-btn {
	width: 100%;
	height: 90rpx;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: #fff;
	border: none;
	border-radius: 45rpx;
	font-size: 32rpx;
	font-weight: bold;
	
	&::after {
		border: none;
	}
}

.plan-result {
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;
	
	.plan-header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		margin-bottom: 24rpx;
		padding-bottom: 24rpx;
		border-bottom: 1rpx solid #f0f0f0;
		
		.plan-date {
			font-size: 32rpx;
			font-weight: bold;
			color: #333;
		}
		
		.plan-calories {
			font-size: 28rpx;
			color: #667eea;
			font-weight: 500;
		}
	}
}

.meal-list {
	.meal-card {
		background: #f8f9ff;
		border-radius: 16rpx;
		padding: 24rpx;
		margin-bottom: 20rpx;
		
		.meal-type {
			font-size: 26rpx;
			color: #667eea;
			font-weight: 500;
			margin-bottom: 16rpx;
		}
		
		.meal-recipe {
			display: flex;
			
			.recipe-image {
				width: 120rpx;
				height: 120rpx;
				border-radius: 12rpx;
				margin-right: 20rpx;
			}
			
			.recipe-detail {
				flex: 1;
				display: flex;
				flex-direction: column;
				justify-content: center;
				
				.recipe-name {
					font-size: 28rpx;
					color: #333;
					font-weight: 500;
				}
				
				.recipe-calories {
					font-size: 24rpx;
					color: #999;
					margin-top: 8rpx;
				}
			}
		}
	}
}

// AI加载动画样式
.ai-loading-section {
	display: flex;
	flex-direction: column;
	align-items: center;
	padding: 80rpx 60rpx;
	background: #fff;
	border-radius: 24rpx;
	margin-bottom: 30rpx;

	.ai-loading-spinner {
		position: relative;
		width: 120rpx;
		height: 120rpx;

		.spinner-ring {
			position: absolute;
			width: 100%;
			height: 100%;
			border: 6rpx solid transparent;
			border-top-color: #667eea;
			border-radius: 50%;
			animation: spin 1.5s linear infinite;

			&:nth-child(2) {
				width: 80%;
				height: 80%;
				top: 10%;
				left: 10%;
				border-top-color: #764ba2;
				animation-duration: 1s;
			}

			&:nth-child(3) {
				width: 60%;
				height: 60%;
				top: 20%;
				left: 20%;
				border-top-color: #667eea;
				animation-duration: 0.75s;
			}
		}

		@keyframes spin {
			0% { transform: rotate(0deg); }
			100% { transform: rotate(360deg); }
		}
	}

	.ai-loading-text {
		font-size: 32rpx;
		font-weight: 500;
		color: #333;
		margin-top: 40rpx;
	}

	.ai-loading-hint {
		font-size: 26rpx;
		color: #999;
		margin-top: 16rpx;
	}

	.ai-loading-progress {
		width: 100%;
		margin-top: 40rpx;

		.progress-bar {
			width: 100%;
			height: 8rpx;
			background: #f0f0f0;
			border-radius: 4rpx;
			overflow: hidden;

			.progress-fill {
				height: 100%;
				background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
				border-radius: 4rpx;
				transition: width 0.3s ease;
			}
		}

		.progress-text {
			text-align: center;
			font-size: 24rpx;
			color: #667eea;
			margin-top: 16rpx;
		}
	}
}

// Markdown 计划结果样式
.plan-result-markdown {
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;
	margin-bottom: 30rpx;

	.plan-header {
		margin-bottom: 30rpx;
		padding-bottom: 24rpx;
		border-bottom: 2rpx solid #f0f0f0;

		.plan-title-row {
			display: flex;
			justify-content: space-between;
			align-items: center;
			margin-bottom: 20rpx;

			.plan-date {
				font-size: 32rpx;
				font-weight: bold;
				color: #333;
			}

			.plan-goal-tag {
				padding: 8rpx 20rpx;
				background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
				border-radius: 30rpx;

				text {
					font-size: 24rpx;
					color: #fff;
					font-weight: 500;
				}
			}
		}

		.plan-nutrition-summary {
			display: flex;
			flex-wrap: wrap;
			gap: 16rpx;

			.summary-item {
				font-size: 26rpx;
				color: #667eea;
				background: #f8f9ff;
				padding: 12rpx 20rpx;
				border-radius: 12rpx;
				font-weight: 500;
			}
		}
	}

	.markdown-content {
		.markdown-text {
			font-size: 28rpx;
			color: #333;
			line-height: 1.8;
			white-space: pre-wrap;
			word-wrap: break-word;
		}
	}
}

.weekly-plan {
	.day-card {
		background: #fff;
		border-radius: 20rpx;
		padding: 24rpx;
		margin-bottom: 20rpx;

		.day-header {
			display: flex;
			justify-content: space-between;
			align-items: center;
			margin-bottom: 16rpx;

			.day-name {
				font-size: 30rpx;
				font-weight: 500;
				color: #333;
			}

			.day-calories {
				font-size: 26rpx;
				color: #667eea;
			}
		}

		.day-meals {
			display: flex;
			flex-wrap: wrap;
			gap: 12rpx;

			.meal-tag {
				font-size: 22rpx;
				color: #666;
				background: #f5f5f5;
				padding: 8rpx 16rpx;
				border-radius: 8rpx;
			}
		}
	}
}
</style>
