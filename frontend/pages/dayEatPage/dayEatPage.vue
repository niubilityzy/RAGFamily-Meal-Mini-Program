<template>
	<view class="diet-container">
		<view class="date-picker">
			<view class="date-btn" @click="prevDay">
				<text>⇽</text>
			</view>
			<text class="current-date" @click="showCalendar = true">{{ formatDisplayDate() }}</text>
			<view class="date-btn" @click="nextDay">
				<text>⇾</text>
			</view>
		</view>
		
		<view class="nutrition-summary">
			<view class="summary-item">
				<text class="summary-value">{{ totalCalories }}</text>
				<text class="summary-label">总热量(kcal)</text>
			</view>
		</view>
		
		<view class="meal-section" v-for="meal in mealTypes" :key="meal.type">
			<view class="meal-header">
				<view class="meal-title">
					<text class="meal-icon">{{ meal.icon }}</text>
					<text>{{ meal.name }}</text>
				</view>
				<view class="add-btn" @click="addRecord(meal.type)">
					<text>+ 添加</text>
				</view>
			</view>
			<view class="record-list">
				<view class="record-item" v-for="record in getRecordsByMeal(meal.type)" :key="record.id" @click="goToRecipeDetail(record.recipeId)">
					<view class="record-info">
						<text class="record-name">{{ getRecordName(record) }}</text>
						<text class="record-time">{{ record.recordTime || '' }}</text>
					</view>
					<view class="record-calories">
						<text>{{ record.totalCalories || 0 }} kcal</text>
					</view>
				</view>
				<view class="empty-record" v-if="getRecordsByMeal(meal.type).length === 0">
					<text>暂无记录</text>
				</view>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import api from '@/api/index.js'

const currentDate = ref(new Date())
const dietRecords = ref([])

const mealTypes = [
	{ type: 1, name: '早餐', icon: '🌅' },
	{ type: 2, name: '午餐', icon: '☀️' },
	{ type: 3, name: '晚餐', icon: '🌙' },
	{ type: 4, name: '加餐', icon: '🍪' }
]

const totalCalories = computed(() => {
	return dietRecords.value.reduce((sum, r) => sum + (r.totalCalories || 0), 0)
})

const formatDisplayDate = () => {
	const date = currentDate.value
	const month = date.getMonth() + 1
	const day = date.getDate()
	const weekDays = ['周日', '周一', '周二', '周三', '周四', '周五', '周六']
	return `${month}月${day}日 ${weekDays[date.getDay()]}`
}

const formatDateString = (date) => {
	return date.toISOString().split('T')[0]
}

const prevDay = () => {
	currentDate.value = new Date(currentDate.value.getTime() - 24 * 60 * 60 * 1000)
	loadRecords()
}

const nextDay = () => {
	currentDate.value = new Date(currentDate.value.getTime() + 24 * 60 * 60 * 1000)
	loadRecords()
}

const getRecordsByMeal = (mealType) => {
	return dietRecords.value.filter(r => r.mealType === mealType)
}

const recipeMap = ref(new Map())

const loadRecords = async () => {
	try {
		const dateStr = formatDateString(currentDate.value)
		const res = await api.diet.getRecords({
			startDate: dateStr,
			endDate: dateStr
		})
		dietRecords.value = res || []
		// 加载关联的菜谱信息
		await loadRecipeNames(dietRecords.value)
	} catch (e) {
		console.error('获取饮食记录失败', e)
	}
}

// 加载菜谱名称
const loadRecipeNames = async (records) => {
	const recipeIds = [...new Set(records.filter(r => r.recipeId).map(r => r.recipeId))]
	if (recipeIds.length === 0) return
	
	for (const recipeId of recipeIds) {
		if (!recipeMap.value.has(recipeId)) {
			try {
				const recipe = await api.recipe.getDetail(recipeId)
				if (recipe) {
					recipeMap.value.set(recipeId, recipe.name)
				}
			} catch (e) {
				console.error(`获取菜谱${recipeId}详情失败`, e)
			}
		}
	}
}

// 获取记录显示名称
const getRecordName = (record) => {
	if (record.recipeId && recipeMap.value.has(record.recipeId)) {
		return recipeMap.value.get(record.recipeId)
	}
	return record.notes || `记录 #${record.id}`
}

// 跳转到菜谱详情
const goToRecipeDetail = (recipeId) => {
	if (recipeId) {
		uni.navigateTo({
			url: `/pages/recipeDetail/recipeDetail?id=${recipeId}`
		})
	}
}

const addRecord = (mealType) => {
	uni.navigateTo({
		url: `/pages/addDietRecord/addDietRecord?mealType=${mealType}&date=${formatDateString(currentDate.value)}`
	})
}

onMounted(() => {
	loadRecords()
	
	// 监听 tabBar 点击事件
	uni.onTabItemTap((e) => {
		if (e.pagePath === 'pages/dayEatPage/dayEatPage') {
			loadRecords()
		}
	})
})
</script>

<style scoped lang="scss">
.diet-container {
	min-height: 100vh;
	background: #f5f5f5;
	padding-bottom: 40rpx;
}

.date-picker {
	display: flex;
	align-items: center;
	justify-content: center;
	background: #fff;
	padding: 30rpx;
	margin-bottom: 20rpx;
	
	.date-btn {
		width: 60rpx;
		height: 60rpx;
		display: flex;
		align-items: center;
		justify-content: center;
		background: #f5f5f5;
		border-radius: 50%;
		font-size: 32rpx;
		color: #666;
	}
	
	.current-date {
		margin: 0 40rpx;
		font-size: 32rpx;
		font-weight: 500;
		color: #333;
	}
}

.nutrition-summary {
	margin: 0 30rpx 30rpx;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	border-radius: 24rpx;
	padding: 40rpx;
	display: flex;
	justify-content: center;
	
	.summary-item {
		display: flex;
		flex-direction: column;
		align-items: center;
		
		.summary-value {
			font-size: 56rpx;
			font-weight: bold;
			color: #fff;
		}
		
		.summary-label {
			font-size: 24rpx;
			color: rgba(255, 255, 255, 0.8);
			margin-top: 8rpx;
		}
	}
}

.meal-section {
	margin: 0 30rpx 30rpx;
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;
	
	.meal-header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		margin-bottom: 24rpx;
		
		.meal-title {
			display: flex;
			align-items: center;
			
			.meal-icon {
				font-size: 36rpx;
				margin-right: 12rpx;
			}
			
			text {
				font-size: 30rpx;
				font-weight: 500;
				color: #333;
			}
		}
		
		.add-btn {
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
			color: #fff;
			padding: 12rpx 24rpx;
			border-radius: 30rpx;
			font-size: 24rpx;
		}
	}
	
	.record-list {
		.record-item {
			display: flex;
			justify-content: space-between;
			align-items: center;
			padding: 20rpx 0;
			border-bottom: 1rpx solid #f0f0f0;
			
			&:last-child {
				border-bottom: none;
			}
			
			.record-info {
				display: flex;
				flex-direction: column;
				
				.record-name {
					font-size: 28rpx;
					color: #333;
				}
				
				.record-time {
					font-size: 24rpx;
					color: #999;
					margin-top: 6rpx;
				}
			}
			
			.record-calories {
				font-size: 28rpx;
				font-weight: 500;
				color: #667eea;
			}
		}
		
		.empty-record {
			text-align: center;
			padding: 40rpx 0;
			
			text {
				font-size: 26rpx;
				color: #999;
			}
		}
	}
}
</style>
