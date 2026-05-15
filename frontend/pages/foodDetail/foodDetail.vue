<template>
	<view class="food-detail-container">
		<view class="food-cover">
			<image :src="food?.imageUrl || '/static/c1.png'" mode="aspectFill"></image>
		</view>
		
		<view class="food-info" v-if="food">
			<view class="food-name">{{ food.name }}</view>
			<view class="food-scientific" v-if="food.scientificName">学名: {{ food.scientificName }}</view>
			
			<view class="info-section">
				<view class="section-title">基本信息</view>
				<view class="info-grid">
					<view class="info-item" v-if="food.origin">
						<text class="label">产地</text>
						<text class="value">{{ food.origin }}</text>
					</view>
					<view class="info-item" v-if="food.season">
						<text class="label">季节</text>
						<text class="value">{{ food.season }}</text>
					</view>
					<view class="info-item" v-if="food.shelfLife">
						<text class="label">保质期</text>
						<text class="value">{{ food.shelfLife }}</text>
					</view>
				</view>
			</view>
			
			<view class="info-section" v-if="food.description">
				<view class="section-title">简介</view>
				<text class="description">{{ food.description }}</text>
			</view>
			
			<view class="info-section" v-if="food.suitablePeople">
				<view class="section-title">适宜人群</view>
				<view class="tag-item suitable">
					<text>{{ food.suitablePeople }}</text>
				</view>
			</view>
			
			<view class="info-section" v-if="food.tabooPeople">
				<view class="section-title">禁忌人群</view>
				<view class="tag-item taboo">
					<text>{{ food.tabooPeople }}</text>
				</view>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import api from '@/api/index.js'

const food = ref(null)

const loadDetail = async (id) => {
	try {
		const res = await api.food.getDetail(id)
		food.value = res
	} catch (e) {
		console.error('获取食材详情失败', e)
	}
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
.food-detail-container {
	min-height: 100vh;
	background: #f5f5f5;
	padding-bottom: 40rpx;
}

.food-cover {
	width: 100%;
	height: 400rpx;
	
	image {
		width: 100%;
		height: 100%;
	}
}

.food-info {
	padding: 30rpx;
	
	.food-name {
		font-size: 40rpx;
		font-weight: bold;
		color: #333;
	}
	
	.food-scientific {
		font-size: 24rpx;
		color: #999;
		margin-top: 12rpx;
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
		margin-bottom: 20rpx;
	}
	
	.info-grid {
		display: flex;
		flex-wrap: wrap;
		
		.info-item {
			width: 50%;
			display: flex;
			flex-direction: column;
			padding: 16rpx 0;
			
			.label {
				font-size: 24rpx;
				color: #999;
			}
			
			.value {
				font-size: 26rpx;
				color: #333;
				margin-top: 8rpx;
			}
		}
	}
	
	.description {
		font-size: 26rpx;
		color: #666;
		line-height: 1.8;
	}
	
	.tag-item {
		display: inline-block;
		padding: 12rpx 24rpx;
		border-radius: 30rpx;
		font-size: 24rpx;
		
		&.suitable {
			background: rgba(107, 203, 119, 0.1);
			color: #6BCB77;
		}
		
		&.taboo {
			background: rgba(255, 107, 107, 0.1);
			color: #FF6B6B;
		}
	}
}
</style>
