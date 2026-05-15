<template>
	<view class="health-container">
		<view class="header-card">
			<view class="header-title">今日营养分析</view>
			<view class="update-time">数据更新于 {{ updateTime }}</view>
		</view>

		<!-- 加载状态 -->
		<view class="loading-section" v-if="loading">
			<view class="loading-spinner">
				<view class="spinner-ring"></view>
				<view class="spinner-ring"></view>
				<view class="spinner-ring"></view>
			</view>
			<view class="loading-text">正在加载数据...</view>
		</view>

		<!-- 今日营养摄入总览 -->
		<view class="today-summary-card" v-if="todayAnalysis && !loading">
			<view class="card-title">今日摄入总览</view>
			<view class="summary-content">
				<view class="summary-main">
					<view class="summary-circle">
						<text class="circle-value">{{ todayAnalysis.caloriesProgress || 0 }}%</text>
						<text class="circle-label">热量完成度</text>
					</view>
					<view class="summary-info">
						<view class="info-row">
							<text class="info-label">已摄入</text>
							<text class="info-value">{{ todayAnalysis.consumedCalories || 0 }} kcal</text>
						</view>
						<view class="info-row">
							<text class="info-label">目标</text>
							<text class="info-value">{{ todayAnalysis.targetCalories || 0 }} kcal</text>
						</view>
						<view class="info-row">
							<text class="info-label">还需</text>
							<text class="info-value" :class="{ 'over-target': (todayAnalysis.caloriesGap || 0) < 0 }">
								{{ formatGap(todayAnalysis.caloriesGap) }} kcal
							</text>
						</view>
					</view>
				</view>
			</view>
		</view>

		<!-- 营养素详情 -->
		<view class="nutrition-detail-card" v-if="todayAnalysis && !loading">
			<view class="card-title">营养素详情</view>
			<view class="nutrition-list">
				<view class="nutrition-row">
					<view class="nutrition-icon" style="background: #FF6B6B;">🔥</view>
					<view class="nutrition-info">
						<view class="nutrition-header">
							<text class="nutrition-name">热量</text>
							<text class="nutrition-progress">{{ todayAnalysis.caloriesProgress || 0 }}%</text>
						</view>
						<view class="progress-bar">
							<view class="progress-fill" :style="{ width: Math.min(todayAnalysis.caloriesProgress || 0, 100) + '%', background: '#FF6B6B' }"></view>
						</view>
						<view class="nutrition-values">
							<text>已摄入: {{ todayAnalysis.consumedCalories || 0 }} / 目标: {{ todayAnalysis.targetCalories || 0 }} kcal</text>
							<text class="gap-text" :class="{ 'over': (todayAnalysis.caloriesGap || 0) < 0 }">还需: {{ formatGap(todayAnalysis.caloriesGap) }} kcal</text>
						</view>
					</view>
				</view>
				<view class="nutrition-row">
					<view class="nutrition-icon" style="background: #4D96FF;">🥩</view>
					<view class="nutrition-info">
						<view class="nutrition-header">
							<text class="nutrition-name">蛋白质</text>
							<text class="nutrition-progress">{{ todayAnalysis.proteinProgress || 0 }}%</text>
						</view>
						<view class="progress-bar">
							<view class="progress-fill" :style="{ width: Math.min(todayAnalysis.proteinProgress || 0, 100) + '%', background: '#4D96FF' }"></view>
						</view>
						<view class="nutrition-values">
							<text>已摄入: {{ todayAnalysis.consumedProtein || 0 }} / 目标: {{ todayAnalysis.targetProtein || 0 }} g</text>
							<text class="gap-text" :class="{ 'over': (todayAnalysis.proteinGap || 0) < 0 }">还需: {{ formatGap(todayAnalysis.proteinGap) }} g</text>
						</view>
					</view>
				</view>
				<view class="nutrition-row">
					<view class="nutrition-icon" style="background: #6BCB77;">🍞</view>
					<view class="nutrition-info">
						<view class="nutrition-header">
							<text class="nutrition-name">碳水</text>
							<text class="nutrition-progress">{{ todayAnalysis.carbsProgress || 0 }}%</text>
						</view>
						<view class="progress-bar">
							<view class="progress-fill" :style="{ width: Math.min(todayAnalysis.carbsProgress || 0, 100) + '%', background: '#6BCB77' }"></view>
						</view>
						<view class="nutrition-values">
							<text>已摄入: {{ todayAnalysis.consumedCarbs || 0 }} / 目标: {{ todayAnalysis.targetCarbs || 0 }} g</text>
							<text class="gap-text" :class="{ 'over': (todayAnalysis.carbsGap || 0) < 0 }">还需: {{ formatGap(todayAnalysis.carbsGap) }} g</text>
						</view>
					</view>
				</view>
				<view class="nutrition-row">
					<view class="nutrition-icon" style="background: #FFD93D;">🥑</view>
					<view class="nutrition-info">
						<view class="nutrition-header">
							<text class="nutrition-name">脂肪</text>
							<text class="nutrition-progress">{{ todayAnalysis.fatProgress || 0 }}%</text>
						</view>
						<view class="progress-bar">
							<view class="progress-fill" :style="{ width: Math.min(todayAnalysis.fatProgress || 0, 100) + '%', background: '#FFD93D' }"></view>
						</view>
						<view class="nutrition-values">
							<text>已摄入: {{ todayAnalysis.consumedFat || 0 }} / 目标: {{ todayAnalysis.targetFat || 0 }} g</text>
							<text class="gap-text" :class="{ 'over': (todayAnalysis.fatGap || 0) < 0 }">还需: {{ formatGap(todayAnalysis.fatGap) }} g</text>
						</view>
					</view>
				</view>
			</view>
		</view>

		<!-- 今日饮食记录 -->
		<view class="today-records-card" v-if="todayAnalysis?.todayRecords?.length > 0 && !loading">
			<view class="card-title">今日饮食记录 ({{ todayAnalysis.recordCount || 0 }}条)</view>
			<view class="records-list">
				<view class="record-item" v-for="record in todayAnalysis.todayRecords" :key="record.recordId">
					<view class="record-header">
						<text class="meal-type">{{ record.mealTypeText }}</text>
						<text class="record-time">{{ record.recordTime }}</text>
					</view>
					<text class="recipe-name">{{ record.recipeName || '自定义记录' }}</text>
					<view class="record-nutrients">
						<text>🔥 {{ record.calories || 0 }} kcal</text>
						<text v-if="record.protein">🥩 {{ record.protein }}g</text>
						<text v-if="record.carbs">🍞 {{ record.carbs }}g</text>
						<text v-if="record.fat">🥑 {{ record.fat }}g</text>
					</view>
				</view>
			</view>
		</view>

		<!-- AI 建议 -->
		<view class="ai-advice-card" v-if="todayAnalysis?.aiRecommendations && !loading">
			<view class="card-title">🤖 AI 营养建议</view>
			<view class="advice-content">
				<view class="advice-section" v-if="todayAnalysis.dietEvaluation">
					<text class="advice-label">今日评价</text>
					<text class="advice-text">{{ todayAnalysis.dietEvaluation }}</text>
				</view>
				<view class="advice-section" v-if="todayAnalysis.aiRecommendations">
					<text class="advice-label">营养建议</text>
					<text class="advice-text">{{ todayAnalysis.aiRecommendations }}</text>
				</view>
				<view class="advice-section" v-if="todayAnalysis.nextSteps">
					<text class="advice-label">下一步建议</text>
					<text class="advice-text">{{ todayAnalysis.nextSteps }}</text>
				</view>
			</view>
		</view>

		<!-- 基础营养目标 -->
		<view class="nutrition-card" v-if="!loading">
			<view class="card-title">每日营养目标</view>
			<view class="nutrition-grid">
				<view class="nutrition-item">
					<view class="nutrition-value">{{ nutritionData?.bmr || 0 }}</view>
					<view class="nutrition-label">基础代谢</view>
					<view class="nutrition-unit">kcal</view>
				</view>
				<view class="nutrition-item">
					<view class="nutrition-value">{{ nutritionData?.tdee || 0 }}</view>
					<view class="nutrition-label">总消耗</view>
					<view class="nutrition-unit">kcal</view>
				</view>
				<view class="nutrition-item">
					<view class="nutrition-value">{{ nutritionData?.protein || 0 }}</view>
					<view class="nutrition-label">蛋白质</view>
					<view class="nutrition-unit">g</view>
				</view>
				<view class="nutrition-item">
					<view class="nutrition-value">{{ nutritionData?.carbs || 0 }}</view>
					<view class="nutrition-label">碳水</view>
					<view class="nutrition-unit">g</view>
				</view>
				<view class="nutrition-item">
					<view class="nutrition-value">{{ nutritionData?.fat || 0 }}</view>
					<view class="nutrition-label">脂肪</view>
					<view class="nutrition-unit">g</view>
				</view>
			</view>
		</view>

		<view class="user-info-card" v-if="userInfo && !loading">
			<view class="card-title">身体数据</view>
			<view class="info-grid">
				<view class="info-item">
					<text class="info-label">性别</text>
					<text class="info-value">{{ genderText }}</text>
				</view>
				<view class="info-item">
					<text class="info-label">年龄</text>
					<text class="info-value">{{ userInfo.age || '-' }}岁</text>
				</view>
				<view class="info-item">
					<text class="info-label">身高</text>
					<text class="info-value">{{ userInfo.height || '-' }}m</text>
				</view>
				<view class="info-item">
					<text class="info-label">体重</text>
					<text class="info-value">{{ userInfo.weight || '-' }}kg</text>
				</view>
				<view class="info-item">
					<text class="info-label">活动量</text>
					<text class="info-value">{{ activityLevelText }}</text>
				</view>
				<view class="info-item">
					<text class="info-label">健康目标</text>
					<text class="info-value">{{ healthGoalText }}</text>
				</view>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import api from '@/api/index.js'

const nutritionData = ref(null)
const userInfo = ref(null)
const updateTime = ref('')
const todayAnalysis = ref(null)
const loading = ref(false)

const genderText = computed(() => {
	const g = userInfo.value?.gender
	if (g === 1) return '男'
	if (g === 2) return '女'
	return '未知'
})

const activityLevelText = computed(() => {
	const level = userInfo.value?.activityLevel
	const map = {
		1: '久坐',
		2: '轻度活动',
		3: '中度活动',
		4: '高度活动',
		5: '极高活动'
	}
	return map[level] || '-'
})

const healthGoalText = computed(() => {
	const goal = userInfo.value?.healthGoal
	const map = {
		1: '减脂',
		2: '增重',
		3: '维持健康'
	}
	return map[goal] || '-'
})

const loadData = async () => {
	loading.value = true
	try {
		const [nutritionRes, userRes, analysisRes] = await Promise.all([
			api.nutrition.calculate(),
			api.user.getInfo(),
			api.rag.getTodayAnalysis()
		])
		nutritionData.value = nutritionRes
		userInfo.value = userRes
		todayAnalysis.value = analysisRes
		updateTime.value = new Date().toLocaleString('zh-CN')
	} catch (e) {
		console.error('加载数据失败', e)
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

onMounted(() => {
	loadData()
	
	// 监听 tabBar 点击事件
	uni.onTabItemTap((e) => {
		if (e.pagePath === 'pages/healthPage/healthPage') {
			loadData()
		}
	})
})
</script>

<style scoped lang="scss">
.health-container {
	min-height: 100vh;
	background: #f5f5f5;
	padding-bottom: 40rpx;
}

// 加载状态样式
.loading-section {
	display: flex;
	flex-direction: column;
	align-items: center;
	padding: 100rpx 60rpx;

	.loading-spinner {
		position: relative;
		width: 100rpx;
		height: 100rpx;

		.spinner-ring {
			position: absolute;
			width: 100%;
			height: 100%;
			border: 4rpx solid transparent;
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

	.loading-text {
		font-size: 28rpx;
		color: #999;
		margin-top: 30rpx;
	}
}

.header-card {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	padding: 40rpx 30rpx 60rpx;
	
	.header-title {
		font-size: 36rpx;
		font-weight: bold;
		color: #fff;
	}
	
	.update-time {
		font-size: 24rpx;
		color: rgba(255, 255, 255, 0.8);
		margin-top: 12rpx;
	}
}

.nutrition-card {
	margin: -30rpx 30rpx 30rpx;
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;
	box-shadow: 0 8rpx 24rpx rgba(0, 0, 0, 0.06);
	
	.card-title {
		font-size: 30rpx;
		font-weight: 500;
		color: #333;
		margin-bottom: 30rpx;
	}
	
	.nutrition-grid {
		display: flex;
		flex-wrap: wrap;
		gap: 20rpx;
		
		.nutrition-item {
			width: calc(33.333% - 14rpx);
			background: #f8f9ff;
			border-radius: 16rpx;
			padding: 24rpx 16rpx;
			display: flex;
			flex-direction: column;
			align-items: center;
			
			.nutrition-value {
				font-size: 36rpx;
				font-weight: bold;
				color: #667eea;
			}
			
			.nutrition-label {
				font-size: 22rpx;
				color: #666;
				margin-top: 8rpx;
			}
			
			.nutrition-unit {
				font-size: 20rpx;
				color: #999;
				margin-top: 4rpx;
			}
		}
	}
}

.user-info-card {
	margin: 0 30rpx 30rpx;
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;
	
	.card-title {
		font-size: 30rpx;
		font-weight: 500;
		color: #333;
		margin-bottom: 30rpx;
	}
	
	.info-grid {
		display: flex;
		flex-wrap: wrap;
		
		.info-item {
			width: 50%;
			display: flex;
			flex-direction: column;
			padding: 20rpx 0;
			
			.info-label {
				font-size: 24rpx;
				color: #999;
			}
			
			.info-value {
				font-size: 28rpx;
				color: #333;
				margin-top: 8rpx;
				font-weight: 500;
			}
		}
	}
}

// 今日摄入总览卡片
.today-summary-card {
	margin: -30rpx 30rpx 30rpx;
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;
	box-shadow: 0 8rpx 24rpx rgba(0, 0, 0, 0.06);

	.card-title {
		font-size: 30rpx;
		font-weight: 500;
		color: #333;
		margin-bottom: 30rpx;
	}

	.summary-content {
		.summary-main {
			display: flex;
			align-items: center;

			.summary-circle {
				width: 160rpx;
				height: 160rpx;
				border-radius: 50%;
				background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
				display: flex;
				flex-direction: column;
				align-items: center;
				justify-content: center;
				margin-right: 40rpx;

				.circle-value {
					font-size: 40rpx;
					font-weight: bold;
					color: #fff;
				}

				.circle-label {
					font-size: 22rpx;
					color: rgba(255, 255, 255, 0.9);
					margin-top: 8rpx;
				}
			}

			.summary-info {
				flex: 1;

				.info-row {
					display: flex;
					justify-content: space-between;
					padding: 16rpx 0;
					border-bottom: 1rpx solid #f0f0f0;

					&:last-child {
						border-bottom: none;
					}

					.info-label {
						font-size: 26rpx;
						color: #666;
					}

					.info-value {
						font-size: 26rpx;
						font-weight: 500;
						color: #333;

						&.over-target {
							color: #FF6B6B;
						}
					}
				}
			}
		}
	}
}

// 营养素详情卡片
.nutrition-detail-card {
	margin: 0 30rpx 30rpx;
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;

	.card-title {
		font-size: 30rpx;
		font-weight: 500;
		color: #333;
		margin-bottom: 30rpx;
	}

	.nutrition-list {
		.nutrition-row {
			display: flex;
			align-items: flex-start;
			padding: 24rpx 0;
			border-bottom: 1rpx solid #f0f0f0;

			&:last-child {
				border-bottom: none;
			}

			.nutrition-icon {
				width: 60rpx;
				height: 60rpx;
				border-radius: 16rpx;
				display: flex;
				align-items: center;
				justify-content: center;
				font-size: 32rpx;
				margin-right: 20rpx;
			}

			.nutrition-info {
				flex: 1;

				.nutrition-header {
					display: flex;
					justify-content: space-between;
					align-items: center;
					margin-bottom: 12rpx;

					.nutrition-name {
						font-size: 28rpx;
						font-weight: 500;
						color: #333;
					}

					.nutrition-progress {
						font-size: 26rpx;
						font-weight: 500;
						color: #667eea;
					}
				}

				.progress-bar {
					width: 100%;
					height: 8rpx;
					background: #f0f0f0;
					border-radius: 4rpx;
					overflow: hidden;
					margin-bottom: 12rpx;

					.progress-fill {
						height: 100%;
						border-radius: 4rpx;
						transition: width 0.3s ease;
					}
				}

				.nutrition-values {
					display: flex;
					justify-content: space-between;
					font-size: 24rpx;
					color: #999;

					.gap-text {
						color: #667eea;
						font-weight: 500;

						&.over {
							color: #FF6B6B;
						}
					}
				}
			}
		}
	}
}

// 今日饮食记录卡片
.today-records-card {
	margin: 0 30rpx 30rpx;
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;

	.card-title {
		font-size: 30rpx;
		font-weight: 500;
		color: #333;
		margin-bottom: 24rpx;
	}

	.records-list {
		.record-item {
			padding: 20rpx 0;
			border-bottom: 1rpx solid #f0f0f0;

			&:last-child {
				border-bottom: none;
			}

			.record-header {
				display: flex;
				justify-content: space-between;
				margin-bottom: 8rpx;

				.meal-type {
					font-size: 26rpx;
					font-weight: 500;
					color: #667eea;
				}

				.record-time {
					font-size: 22rpx;
					color: #999;
				}
			}

			.recipe-name {
				font-size: 28rpx;
				color: #333;
				margin-bottom: 8rpx;
				display: block;
			}

			.record-nutrients {
				display: flex;
				gap: 20rpx;
				font-size: 24rpx;
				color: #999;
			}
		}
	}
}

// AI 建议卡片
.ai-advice-card {
	margin: 0 30rpx 30rpx;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	border-radius: 24rpx;
	padding: 30rpx;

	.card-title {
		font-size: 30rpx;
		font-weight: 500;
		color: #fff;
		margin-bottom: 24rpx;
	}

	.advice-content {
		.advice-section {
			margin-bottom: 24rpx;

			&:last-child {
				margin-bottom: 0;
			}

			.advice-label {
				font-size: 26rpx;
				font-weight: 500;
				color: rgba(255, 255, 255, 0.9);
				display: block;
				margin-bottom: 12rpx;
			}

			.advice-text {
				font-size: 26rpx;
				color: rgba(255, 255, 255, 0.85);
				line-height: 1.6;
				display: block;
			}
		}
	}
}
</style>
