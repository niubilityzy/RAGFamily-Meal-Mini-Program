<template>
	<view class="search-container">
		<view class="search-header">
			<view class="nav-bar">
				<view class="back-btn" @click="goBack">
					<text class="back-icon">←</text>
				</view>
			</view>
			<view class="search-box">
				<uni-icons type="search" size="18" color="#999"></uni-icons>
				<input 
					class="search-input" 
					v-model="keyword" 
					placeholder="输入食材或菜谱，AI智能理解您的需求"
					@confirm="handleSearch"
				/>
				<view class="search-btn" @click="handleSearch">
					<text>搜索</text>
				</view>
			</view>
		</view>
		
		<view class="search-type">
			<view 
				class="type-item" 
				:class="{ active: searchType === 'recipe' }"
				@click="searchType = 'recipe'"
			>
				<text>菜谱</text>
			</view>
			<view 
				class="type-item" 
				:class="{ active: searchType === 'food' }"
				@click="searchType = 'food'"
			>
				<text>食材</text>
			</view>
		</view>
		
		<!-- 加载状态 -->
		<view class="loading-section" v-if="loading">
			<view class="loading-spinner"></view>
			<view class="loading-text">{{ loadingText }}</view>
			<view class="loading-hint">AI正在理解您的需求，请稍候...</view>
			<view class="loading-progress" v-if="loadingProgress > 0">
				<view class="progress-bar">
					<view class="progress-fill" :style="{ width: loadingProgress + '%' }"></view>
				</view>
				<view class="progress-text">{{ loadingProgress }}%</view>
			</view>
		</view>
		
		<view class="result-section" v-if="!loading && searchResults.length > 0">
			<view class="result-title">
				<text>搜索结果</text>
				<text class="result-count">共 {{ searchResults.length }} 条</text>
			</view>
			
			<view class="recipe-list" v-if="searchType === 'recipe'">
				<view class="recipe-item" v-for="recipe in searchResults" :key="recipe.recipeId" @click="goToRecipeDetail(recipe.recipeId)">
					<image class="recipe-cover" :src="recipe.coverImageUrl || '/static/c1.png'" mode="aspectFill"></image>
					<view class="recipe-info">
						<text class="recipe-name">{{ recipe.recipeName }}</text>
						<text class="recipe-desc" v-if="recipe.ragGeneratedContent">{{ recipe.ragGeneratedContent }}</text>
						<view class="recipe-meta">
							<text class="meta-item">⭐ 匹配度: {{ (recipe.matchScore * 100).toFixed(1) }}%</text>
						</view>
					</view>
				</view>
			</view>
			
			<view class="food-list" v-if="searchType === 'food'">
				<view class="food-item" v-for="food in searchResults" :key="food.foodId" @click="goToFoodDetail(food.foodId)">
					<image class="food-image" :src="food.imageUrl || '/static/c1.png'" mode="aspectFill"></image>
					<view class="food-info">
						<text class="food-name">{{ food.foodName }}</text>
						<text class="food-category" v-if="food.categoryName">{{ food.categoryName }}</text>
						<text class="food-desc" v-if="food.ragGeneratedInfo">{{ food.ragGeneratedInfo.substring(0, 100) }}...</text>
						<view class="food-meta">
							<text class="meta-item">⭐ 匹配度: {{ (food.matchScore * 100).toFixed(1) }}%</text>
						</view>
					</view>
				</view>
			</view>
		</view>
		
		<view class="empty-state" v-if="!loading && hasSearched && searchResults.length === 0">
			<image class="empty-icon" src="/static/uni.png" mode="aspectFit"></image>
			<text class="empty-text">未找到相关结果</text>
			<text class="empty-hint">试试其他关键词，如"低热量晚餐"、"高蛋白食材"</text>
		</view>
		
		<view class="hot-search" v-if="!hasSearched && !loading">
			<view class="hot-title">热门搜索</view>
			<view class="hot-tags">
				<text 
					class="hot-tag" 
					v-for="tag in hotSearchTags" 
					:key="tag"
					@click="quickSearch(tag)"
				>
					{{ tag }}
				</text>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref } from 'vue'
import api from '@/api/index.js'

const keyword = ref('')
const searchType = ref('recipe')
const searchResults = ref([])
const loading = ref(false)
const hasSearched = ref(false)
const loadingText = ref('搜索中...')
const loadingProgress = ref(0)
const loadingTimer = ref(null)

const hotSearchTags = [
	'减脂餐',
	'高蛋白',
	'快手菜',
	'低卡路里',
	'鸡胸肉',
	'西兰花',
	'早餐',
	'晚餐'
]

const handleSearch = async () => {
	if (!keyword.value.trim()) {
		uni.showToast({
			title: '请输入搜索内容',
			icon: 'none'
		})
		return
	}
	
	loading.value = true
	hasSearched.value = true
	searchResults.value = []
	loadingProgress.value = 0
	loadingText.value = '正在连接AI服务...'
	
	// 启动进度条动画
	startLoadingProgress()
	
	try {
		if (searchType.value === 'recipe') {
			loadingText.value = '正在搜索菜谱...'
			const res = await api.rag.searchRecipe(keyword.value, 20)
			searchResults.value = res || []
		} else {
			loadingText.value = 'AI正在分析食材语义...'
			const res = await api.rag.searchFood(keyword.value, 20)
			searchResults.value = res || []
		}
	} catch (e) {
		console.error('搜索失败', e)
		uni.showToast({
			title: '搜索失败，请稍后重试',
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

const quickSearch = (tag) => {
	keyword.value = tag
	handleSearch()
}

const goToRecipeDetail = (id) => {
	uni.navigateTo({
		url: `/pages/recipeDetail/recipeDetail?id=${id}`
	})
}

const goToFoodDetail = (id) => {
	uni.navigateTo({
		url: `/pages/foodDetail/foodDetail?id=${id}`
	})
}

const goBack = () => {
	uni.navigateBack()
}
</script>

<style scoped lang="scss">
.search-container {
	min-height: 100vh;
	background: #f5f5f5;
}

.search-header {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	padding: 20rpx 30rpx 30rpx;
	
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
	
	.search-box {
		display: flex;
		align-items: center;
		background: #fff;
		border-radius: 40rpx;
		padding: 16rpx 20rpx;
		
		.search-input {
			flex: 1;
			margin-left: 16rpx;
			font-size: 28rpx;
		}
		
		.search-btn {
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
			color: #fff;
			padding: 12rpx 30rpx;
			border-radius: 30rpx;
			font-size: 26rpx;
			margin-left: 16rpx;
		}
	}
}

.search-type {
	display: flex;
	background: #fff;
	padding: 20rpx 30rpx;
	border-bottom: 1rpx solid #f0f0f0;
	
	.type-item {
		flex: 1;
		text-align: center;
		padding: 16rpx 0;
		font-size: 28rpx;
		color: #666;
		position: relative;
		
		&.active {
			color: #667eea;
			font-weight: 500;
			
			&::after {
				content: '';
				position: absolute;
				bottom: 0;
				left: 50%;
				transform: translateX(-50%);
				width: 40rpx;
				height: 4rpx;
				background: #667eea;
				border-radius: 2rpx;
			}
		}
	}
}

// 加载状态样式
.loading-section {
	display: flex;
	flex-direction: column;
	align-items: center;
	padding: 100rpx 60rpx;
	
	.loading-spinner {
		width: 80rpx;
		height: 80rpx;
		border: 6rpx solid #f0f0f0;
		border-top-color: #667eea;
		border-radius: 50%;
		animation: spin 1s linear infinite;
	}
	
	@keyframes spin {
		0% { transform: rotate(0deg); }
		100% { transform: rotate(360deg); }
	}
	
	.loading-text {
		font-size: 32rpx;
		color: #333;
		margin-top: 40rpx;
		font-weight: 500;
	}
	
	.loading-hint {
		font-size: 26rpx;
		color: #999;
		margin-top: 16rpx;
	}
	
	.loading-progress {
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

.result-section {
	padding: 20rpx 30rpx;
	
	.result-title {
		display: flex;
		justify-content: space-between;
		align-items: center;
		margin-bottom: 20rpx;
		
		text {
			font-size: 30rpx;
			font-weight: 500;
			color: #333;
		}
		
		.result-count {
			font-size: 24rpx;
			color: #999;
		}
	}
}

.recipe-list {
	.recipe-item {
		display: flex;
		background: #fff;
		border-radius: 20rpx;
		padding: 24rpx;
		margin-bottom: 20rpx;
		
		.recipe-cover {
			width: 180rpx;
			height: 180rpx;
			border-radius: 16rpx;
			margin-right: 24rpx;
		}
		
		.recipe-info {
			flex: 1;
			display: flex;
			flex-direction: column;
			
			.recipe-name {
				font-size: 30rpx;
				font-weight: 500;
				color: #333;
			}
			
			.recipe-desc {
				font-size: 24rpx;
				color: #999;
				margin-top: 12rpx;
				overflow: hidden;
				text-overflow: ellipsis;
				display: -webkit-box;
				-webkit-line-clamp: 2;
				-webkit-box-orient: vertical;
			}
			
			.recipe-tags {
				display: flex;
				gap: 12rpx;
				margin-top: 16rpx;
				
				.tag {
					font-size: 22rpx;
					color: #667eea;
					background: rgba(102, 126, 234, 0.1);
					padding: 6rpx 16rpx;
					border-radius: 8rpx;
				}
			}
			
			.recipe-meta {
				display: flex;
				gap: 20rpx;
				margin-top: 16rpx;
				
				.meta-item {
					font-size: 24rpx;
					color: #999;
				}
			}
		}
	}
}

.food-list {
	.food-item {
		display: flex;
		background: #fff;
		border-radius: 20rpx;
		padding: 24rpx;
		margin-bottom: 20rpx;
		
		.food-image {
			width: 160rpx;
			height: 160rpx;
			border-radius: 16rpx;
			margin-right: 24rpx;
		}
		
		.food-info {
			flex: 1;
			display: flex;
			flex-direction: column;
			
			.food-name {
				font-size: 30rpx;
				font-weight: 500;
				color: #333;
			}
			
			.food-category {
				font-size: 24rpx;
				color: #667eea;
				margin-top: 12rpx;
			}
			
			.food-desc {
				font-size: 24rpx;
				color: #999;
				margin-top: 12rpx;
				overflow: hidden;
				text-overflow: ellipsis;
				display: -webkit-box;
				-webkit-line-clamp: 2;
				-webkit-box-orient: vertical;
			}
			
			.food-meta {
				display: flex;
				gap: 20rpx;
				margin-top: 16rpx;
				
				.meta-item {
					font-size: 24rpx;
					color: #999;
				}
			}
		}
	}
}

.empty-state {
	display: flex;
	flex-direction: column;
	align-items: center;
	padding: 100rpx 60rpx;
	
	.empty-icon {
		width: 200rpx;
		height: 200rpx;
		opacity: 0.5;
	}
	
	.empty-text {
		font-size: 32rpx;
		color: #333;
		margin-top: 30rpx;
	}
	
	.empty-hint {
		font-size: 26rpx;
		color: #999;
		margin-top: 16rpx;
		text-align: center;
	}
}

.hot-search {
	padding: 30rpx;
	
	.hot-title {
		font-size: 30rpx;
		font-weight: 500;
		color: #333;
		margin-bottom: 20rpx;
	}
	
	.hot-tags {
		display: flex;
		flex-wrap: wrap;
		gap: 16rpx;
		
		.hot-tag {
			padding: 16rpx 30rpx;
			background: #fff;
			border-radius: 30rpx;
			font-size: 26rpx;
			color: #666;
		}
	}
}
</style>
