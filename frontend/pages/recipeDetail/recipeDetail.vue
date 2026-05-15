<template>
	<view class="recipe-detail-container">
		<view class="recipe-cover">
			<image :src="recipe?.coverImageUrl || '/static/c1.png'" mode="aspectFill"></image>
		</view>
		
		<view class="recipe-info" v-if="recipe">
			<view class="recipe-name">{{ recipe.name }}</view>
			<view class="recipe-desc" v-if="recipe.description">{{ recipe.description }}</view>
			
			<view class="recipe-meta">
				<view class="meta-item">
					<text class="meta-icon">⏱</text>
					<text>{{ recipe.cookingTime }}分钟</text>
				</view>
				<view class="meta-item">
					<text class="meta-icon">🔥</text>
					<text>{{ recipe.difficultyText }}</text>
				</view>
				<view class="meta-item">
					<text class="meta-icon">👥</text>
					<text>{{ recipe.servings }}人份</text>
				</view>
				<view class="meta-item">
					<text class="meta-icon">💪</text>
					<text>{{ recipe.totalCalories }}kcal</text>
				</view>
			</view>
			
			<view class="info-section" v-if="recipe.cuisineType || recipe.cookingMethod">
				<view class="section-title">详情</view>
				<view class="detail-grid">
					<view class="detail-item" v-if="recipe.cuisineType">
						<text class="label">菜系</text>
						<text class="value">{{ recipe.cuisineType }}</text>
					</view>
					<view class="detail-item" v-if="recipe.cookingMethod">
						<text class="label">烹饪方式</text>
						<text class="value">{{ recipe.cookingMethod }}</text>
					</view>
					<view class="detail-item">
						<text class="label">适合饮食</text>
						<text class="value">{{ recipe.suitableDietText }}</text>
					</view>
				</view>
			</view>
			
			<view class="info-section">
				<view class="section-title">数据</view>
				<view class="stats-grid">
					<view class="stat-item">
						<text class="stat-value">{{ recipe.views || 0 }}</text>
						<text class="stat-label">浏览</text>
					</view>
					<view class="stat-item">
						<text class="stat-value">{{ recipe.likes || 0 }}</text>
						<text class="stat-label">喜欢</text>
					</view>
				</view>
			</view>
			
			<!-- 烹饪步骤 -->
			<view class="info-section" v-if="recipe.steps && recipe.steps.length > 0">
				<view class="section-title">烹饪步骤</view>
				<view class="steps-list">
					<view class="step-item" v-for="step in recipe.steps" :key="step.id">
						<view class="step-number">{{ step.stepNumber }}</view>
						<view class="step-content">
							<image 
								class="step-image" 
								v-if="step.imageUrl" 
								:src="step.imageUrl" 
								mode="aspectFill"
							></image>
							<text class="step-desc">{{ step.description }}</text>
						</view>
					</view>
				</view>
			</view>
			
			<view class="action-section">
				<button class="action-btn primary" @click="addDietRecord">
					添加到饮食记录
				</button>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import api from '@/api/index.js'

const recipe = ref(null)

const difficultyMap = {
	1: '简单',
	2: '中等',
	3: '困难'
}

const suitableDietMap = {
	1: '减脂',
	2: '增重',
	3: '普通'
}

const loadDetail = async (id) => {
	try {
		const res = await api.recipe.getDetail(id)
		recipe.value = {
			...res,
			difficultyText: difficultyMap[res.difficulty] || '-',
			suitableDietText: suitableDietMap[res.suitableDiet] || '-'
		}
	} catch (e) {
		console.error('获取菜谱详情失败', e)
	}
}

const addDietRecord = () => {
	uni.navigateTo({
		url: `/pages/addDietRecord/addDietRecord?recipeId=${recipe.value.id}`
	})
}

onMounted(() => {
	const pages = getCurrentPages()
	const currentPage = pages[pages.length - 1]
	const options = currentPage.options
	if (options.id) {
		loadDetail(options.id)
	}
})
</script>

<style scoped lang="scss">
.recipe-detail-container {
	min-height: 100vh;
	background: #f5f5f5;
	padding-bottom: 40rpx;
}

.recipe-cover {
	width: 100%;
	height: 400rpx;
	
	image {
		width: 100%;
		height: 100%;
	}
}

.recipe-info {
	padding: 30rpx;
	
	.recipe-name {
		font-size: 40rpx;
		font-weight: bold;
		color: #333;
	}
	
	.recipe-desc {
		font-size: 26rpx;
		color: #666;
		margin-top: 16rpx;
		line-height: 1.6;
	}
}

.recipe-meta {
	display: flex;
	flex-wrap: wrap;
	gap: 20rpx;
	margin-top: 30rpx;
	
	.meta-item {
		flex: 1;
		min-width: calc(50% - 10rpx);
		background: #fff;
		border-radius: 16rpx;
		padding: 24rpx;
		display: flex;
		align-items: center;
		justify-content: center;
		
		.meta-icon {
			font-size: 32rpx;
			margin-right: 8rpx;
		}
		
		text {
			font-size: 26rpx;
			color: #333;
		}
	}
}

.info-section {
	background: #fff;
	border-radius: 20rpx;
	padding: 30rpx;
	margin-top: 20rpx;
	
	.section-title {
		font-size: 28rpx;
		font-weight: 500;
		color: #333;
		margin-bottom: 24rpx;
	}
	
	.detail-grid {
		.detail-item {
			display: flex;
			justify-content: space-between;
			padding: 16rpx 0;
			
			&:not(:last-child) {
				border-bottom: 1rpx solid #f0f0f0;
			}
			
			.label {
				font-size: 26rpx;
				color: #999;
			}
			
			.value {
				font-size: 26rpx;
				color: #333;
			}
		}
	}
	
	.stats-grid {
		display: flex;
		
		.stat-item {
			flex: 1;
			display: flex;
			flex-direction: column;
			align-items: center;
			
			.stat-value {
				font-size: 40rpx;
				font-weight: bold;
				color: #667eea;
			}
			
			.stat-label {
				font-size: 24rpx;
				color: #999;
				margin-top: 8rpx;
			}
		}
	}
}

.action-section {
	margin-top: 30rpx;
	
	.action-btn {
		width: 100%;
		height: 90rpx;
		border: none;
		border-radius: 45rpx;
		font-size: 30rpx;
		
		&.primary {
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
			color: #fff;
		}
		
		&::after {
			border: none;
		}
	}
}

// 烹饪步骤样式
.steps-list {
	.step-item {
		display: flex;
		margin-bottom: 30rpx;
		
		&:last-child {
			margin-bottom: 0;
		}
		
		.step-number {
			width: 48rpx;
			height: 48rpx;
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
			border-radius: 50%;
			display: flex;
			align-items: center;
			justify-content: center;
			font-size: 28rpx;
			font-weight: bold;
			color: #fff;
			margin-right: 20rpx;
			flex-shrink: 0;
		}
		
		.step-content {
			flex: 1;
			
			.step-image {
				width: 100%;
				height: 300rpx;
				border-radius: 16rpx;
				margin-bottom: 16rpx;
			}
			
			.step-desc {
				font-size: 28rpx;
				color: #333;
				line-height: 1.6;
			}
		}
	}
}
</style>
