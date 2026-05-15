<template>
	<view class="add-record-container">
		<view class="header">
			<view class="nav-bar">
				<view class="back-btn" @click="goBack">
					<text class="back-icon">←</text>
				</view>
				<text class="header-title">添加饮食记录</text>
			</view>
		</view>
		
		<view class="form-section">
			<view class="form-item">
				<view class="form-label">记录日期</view>
				<picker mode="date" :value="formData.recordDate" @change="onDateChange">
					<view class="picker-value">{{ formData.recordDate }}</view>
				</picker>
			</view>
			
			<view class="form-item">
				<view class="form-label">餐次</view>
				<picker :range="mealOptions" range-key="label" :value="mealIndex" @change="onMealChange">
					<view class="picker-value">{{ currentMealLabel }}</view>
				</picker>
			</view>
			
			<!-- 菜谱搜索选择 -->
			<view class="form-item">
				<view class="form-label">选择菜谱（可选）</view>
				<view class="recipe-search-box" @click="showRecipeSelector">
					<view class="search-input-placeholder" v-if="!selectedRecipe">
						<text class="placeholder-icon">🔍</text>
						<text class="placeholder-text">点击搜索并选择菜谱</text>
					</view>
					<view class="selected-recipe" v-else>
						<image class="recipe-thumb" :src="selectedRecipe.coverImageUrl || '/static/c1.png'" mode="aspectFill"></image>
						<view class="recipe-info">
							<text class="recipe-name">{{ selectedRecipe.name }}</text>
							<text class="recipe-calories">{{ selectedRecipe.totalCalories }} kcal</text>
						</view>
						<text class="change-btn">更换</text>
					</view>
				</view>
			</view>
			
			<view class="form-item">
				<view class="form-label">总热量（大卡）</view>
				<input 
					class="form-input" 
					v-model="formData.totalCalories" 
					type="digit" 
					placeholder="请输入总热量，或选择菜谱自动填充"
				/>
			</view>
			
			<view class="form-item">
				<view class="form-label">备注</view>
				<textarea 
					class="form-textarea" 
					v-model="formData.notes" 
					placeholder="请输入备注"
					maxlength="200"
				/>
			</view>
		</view>
		
		<view class="submit-section">
			<button class="submit-btn" :loading="loading" @click="handleSubmit">
				保存记录
			</button>
		</view>
		
		<!-- 菜谱选择弹窗 -->
		<uni-popup ref="recipePopup" type="bottom">
			<view class="recipe-selector">
				<view class="selector-header">
					<text class="selector-title">选择菜谱</text>
					<text class="close-btn" @click="closeRecipeSelector">✕</text>
				</view>
				
				<view class="search-box">
					<uni-icons type="search" size="18" color="#999"></uni-icons>
					<input 
						class="search-input" 
						v-model="searchKeyword" 
						placeholder="搜索菜谱名称"
						@confirm="searchRecipes"
					/>
					<text class="search-btn" @click="searchRecipes">搜索</text>
				</view>
				
				<scroll-view class="recipe-list" scroll-y>
					<view class="recipe-option" v-for="recipe in recipeList" :key="recipe.id" @click="selectRecipe(recipe)">
						<image class="recipe-image" :src="recipe.coverImageUrl || '/static/c1.png'" mode="aspectFill"></image>
						<view class="recipe-detail">
							<text class="recipe-name">{{ recipe.name }}</text>
							<view class="recipe-tags">
								<text class="tag" v-if="recipe.cuisineType">{{ recipe.cuisineType }}</text>
								<text class="tag" v-if="recipe.difficulty === 1">简单</text>
								<text class="tag" v-if="recipe.difficulty === 2">中等</text>
								<text class="tag" v-if="recipe.difficulty === 3">困难</text>
							</view>
							<text class="recipe-calories">🔥 {{ recipe.totalCalories || 0 }} kcal · ⏱ {{ recipe.cookingTime }}分钟</text>
						</view>
					</view>
					
					<view class="empty-tip" v-if="recipeList.length === 0">
						<text>{{ hasSearched ? '未找到相关菜谱' : '暂无菜谱数据' }}</text>
					</view>
				</scroll-view>
				
				<view class="selector-footer">
					<button class="clear-btn" @click="clearRecipe">不选菜谱</button>
				</view>
			</view>
		</uni-popup>
	</view>
</template>

<script setup>
import { ref, computed, reactive, onMounted } from 'vue'
import api from '@/api/index.js'

const mealOptions = [
	{ value: 1, label: '早餐' },
	{ value: 2, label: '午餐' },
	{ value: 3, label: '晚餐' },
	{ value: 4, label: '加餐' }
]

const loading = ref(false)
const mealIndex = ref(0)
const recipePopup = ref(null)
const searchKeyword = ref('')
const recipeList = ref([])
const hasSearched = ref(false)
const selectedRecipe = ref(null)

const formData = reactive({
	recordDate: new Date().toISOString().split('T')[0],
	mealType: 1,
	recipeId: '',
	totalCalories: '',
	notes: ''
})

const currentMealLabel = computed(() => {
	return mealOptions[mealIndex.value]?.label || ''
})

const onDateChange = (e) => {
	formData.recordDate = e.detail.value
}

const onMealChange = (e) => {
	mealIndex.value = parseInt(e.detail.value)
	formData.mealType = mealOptions[mealIndex.value].value
}

// 显示菜谱选择器
const showRecipeSelector = () => {
	recipePopup.value.open()
	// 首次打开时加载热门菜谱
	if (recipeList.value.length === 0) {
		loadPopularRecipes()
	}
}

// 关闭菜谱选择器
const closeRecipeSelector = () => {
	recipePopup.value.close()
}

// 搜索菜谱
const searchRecipes = async () => {
	hasSearched.value = true
	try {
		const res = await api.recipe.getList({
			keyword: searchKeyword.value
		})
		recipeList.value = res || []
	} catch (e) {
		console.error('搜索菜谱失败', e)
	}
}

// 加载热门菜谱
const loadPopularRecipes = async () => {
	try {
		const res = await api.recipe.getList({})
		recipeList.value = res || []
	} catch (e) {
		console.error('加载热门菜谱失败', e)
	}
}

// 选择菜谱
const selectRecipe = (recipe) => {
	selectedRecipe.value = recipe
	formData.recipeId = recipe.id
	// 使用 nextTick 确保响应式更新
	setTimeout(() => {
		formData.totalCalories = recipe.totalCalories ? String(recipe.totalCalories) : ''
	}, 0)
	closeRecipeSelector()
}

// 清除选择
const clearRecipe = () => {
	selectedRecipe.value = null
	formData.recipeId = ''
	closeRecipeSelector()
}

const handleSubmit = async () => {
	if (!formData.recordDate) {
		uni.showToast({
			title: '请选择记录日期',
			icon: 'none'
		})
		return
	}
	
	loading.value = true
	try {
		await api.diet.addRecord({
			...formData,
			recipeId: formData.recipeId ? parseInt(formData.recipeId) : undefined,
			totalCalories: formData.totalCalories ? parseFloat(formData.totalCalories) : undefined
		})
		uni.showToast({
			title: '保存成功',
			icon: 'success'
		})
		setTimeout(() => {
			uni.navigateBack()
		}, 1500)
	} catch (e) {
		console.error('保存失败', e)
	} finally {
		loading.value = false
	}
}

const goBack = () => {
	uni.navigateBack()
}

onMounted(() => {
	const pages = getCurrentPages()
	const currentPage = pages[pages.length - 1]
	const options = currentPage.options
	
	if (options.mealType) {
		const type = parseInt(options.mealType)
		formData.mealType = type
		mealIndex.value = mealOptions.findIndex(m => m.value === type)
	}
	if (options.date) {
		formData.recordDate = options.date
	}
	if (options.recipeId) {
		formData.recipeId = options.recipeId
		// 如果有传入recipeId，加载菜谱详情
		loadRecipeDetail(options.recipeId)
	}
})

// 加载菜谱详情
const loadRecipeDetail = async (id) => {
	try {
		const res = await api.recipe.getDetail(id)
		selectedRecipe.value = res
		formData.totalCalories = res.totalCalories || ''
	} catch (e) {
		console.error('加载菜谱详情失败', e)
	}
}
</script>

<style scoped lang="scss">
.add-record-container {
	min-height: 100vh;
	background: #f5f5f5;
	padding-bottom: 40rpx;
}

.header {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	padding: 20rpx 30rpx 40rpx;
	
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
		
		.header-title {
			font-size: 36rpx;
			font-weight: bold;
			color: #fff;
			margin-left: 20rpx;
		}
	}
}

.form-section {
	background: #fff;
	margin: 20rpx 30rpx;
	border-radius: 20rpx;
	padding: 30rpx;
	
	.form-item {
		padding: 20rpx 0;
		
		&:not(:last-child) {
			border-bottom: 1rpx solid #f0f0f0;
		}
		
		.form-label {
			font-size: 28rpx;
			color: #333;
			margin-bottom: 16rpx;
			display: block;
		}
		
		.picker-value {
			font-size: 28rpx;
			color: #666;
			padding: 20rpx 0;
		}
		
		.form-input {
			width: 100%;
			font-size: 28rpx;
			padding: 20rpx 0;
		}
		
		.form-textarea {
			width: 100%;
			min-height: 150rpx;
			font-size: 28rpx;
			padding: 20rpx 0;
		}
	}
}

// 菜谱搜索选择框
.recipe-search-box {
	background: #f5f5f5;
	border-radius: 16rpx;
	padding: 24rpx;
	
	.search-input-placeholder {
		display: flex;
		align-items: center;
		
		.placeholder-icon {
			font-size: 32rpx;
			margin-right: 12rpx;
		}
		
		.placeholder-text {
			font-size: 28rpx;
			color: #999;
		}
	}
	
	.selected-recipe {
		display: flex;
		align-items: center;
		
		.recipe-thumb {
			width: 100rpx;
			height: 100rpx;
			border-radius: 12rpx;
			margin-right: 20rpx;
		}
		
		.recipe-info {
			flex: 1;
			
			.recipe-name {
				font-size: 28rpx;
				color: #333;
				font-weight: 500;
				display: block;
			}
			
			.recipe-calories {
				font-size: 24rpx;
				color: #667eea;
				margin-top: 8rpx;
				display: block;
			}
		}
		
		.change-btn {
			font-size: 26rpx;
			color: #667eea;
			padding: 12rpx 24rpx;
		}
	}
}

// 菜谱选择弹窗
.recipe-selector {
	background: #fff;
	border-radius: 24rpx 24rpx 0 0;
	max-height: 80vh;
	display: flex;
	flex-direction: column;
	
	.selector-header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		padding: 30rpx;
		border-bottom: 1rpx solid #f0f0f0;
		
		.selector-title {
			font-size: 32rpx;
			font-weight: bold;
			color: #333;
		}
		
		.close-btn {
			font-size: 36rpx;
			color: #999;
			padding: 10rpx;
		}
	}
	
	.search-box {
		display: flex;
		align-items: center;
		padding: 20rpx 30rpx;
		border-bottom: 1rpx solid #f0f0f0;
		
		.search-input {
			flex: 1;
			margin-left: 16rpx;
			font-size: 28rpx;
		}
		
		.search-btn {
			font-size: 28rpx;
			color: #667eea;
			margin-left: 20rpx;
		}
	}
	
	.recipe-list {
		flex: 1;
		max-height: 600rpx;
		padding: 20rpx 30rpx;
		
		.recipe-option {
			display: flex;
			padding: 20rpx 0;
			border-bottom: 1rpx solid #f0f0f0;
			
			.recipe-image {
				width: 140rpx;
				height: 140rpx;
				border-radius: 16rpx;
				margin-right: 24rpx;
			}
			
			.recipe-detail {
				flex: 1;
				display: flex;
				flex-direction: column;
				justify-content: center;
				
				.recipe-name {
					font-size: 30rpx;
					color: #333;
					font-weight: 500;
				}
				
				.recipe-tags {
					display: flex;
					gap: 12rpx;
					margin-top: 12rpx;
					
					.tag {
						font-size: 22rpx;
						color: #667eea;
						background: rgba(102, 126, 234, 0.1);
						padding: 4rpx 12rpx;
						border-radius: 6rpx;
					}
				}
				
				.recipe-calories {
					font-size: 24rpx;
					color: #999;
					margin-top: 12rpx;
				}
			}
		}
		
		.empty-tip {
			text-align: center;
			padding: 60rpx 0;
			
			text {
				font-size: 28rpx;
				color: #999;
			}
		}
		
		.load-more {
			text-align: center;
			padding: 30rpx 0;
			
			text {
				font-size: 26rpx;
				color: #667eea;
			}
		}
	}
	
	.selector-footer {
		padding: 20rpx 30rpx;
		border-top: 1rpx solid #f0f0f0;
		
		.clear-btn {
			width: 100%;
			height: 80rpx;
			background: #f5f5f5;
			color: #666;
			border: none;
			border-radius: 40rpx;
			font-size: 28rpx;
			
			&::after {
				border: none;
			}
		}
	}
}

.submit-section {
	padding: 40rpx 30rpx;
	
	.submit-btn {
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
}
</style>