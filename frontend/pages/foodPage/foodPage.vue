<template>
	<view class="food-container">
		<view class="search-section">
			<view class="search-bar">
				<uni-icons type="search" size="18" color="#999"></uni-icons>
				<input 
					class="search-input" 
					v-model="keyword" 
					placeholder="搜索食材" 
					@confirm="searchFood"
				/>
			</view>
		</view>
		
		<view class="food-list">
			<view v-if="loading" class="loading-container">
				<uni-load-more status="loading"></uni-load-more>
			</view>
			<view v-else>
				<view 
					class="food-item" 
					v-for="food in foodList" 
					:key="food.id"
					@click="goToDetail(food.id)"
				>
					<image class="food-image" :src="food.imageUrl || '/static/c1.png'" mode="aspectFill"></image>
					<view class="food-info">
						<text class="food-name">{{ food.name }}</text>
						<text class="food-desc" v-if="food.description">{{ food.description }}</text>
						<view class="food-tags" v-if="food.suitablePeople">
							<text class="tag">适宜: {{ food.suitablePeople }}</text>
						</view>
					</view>
				</view>
			</view>
		</view>
		
		<view class="empty" v-if="!loading && foodList.length === 0">
			<text>暂无食材数据</text>
		</view>
	</view>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import api from '@/api/index.js'

const keyword = ref('')
const foodList = ref([])
const loading = ref(false)

const loadFoodList = async () => {
	loading.value = true
	try {
		const res = await api.food.getList({
			keyword: keyword.value || ""
		})
		foodList.value = res || []
	} catch (e) {
		console.error('获取食材列表失败', e)
	} finally {
		loading.value = false
	}
}

const searchFood = () => {
	loadFoodList()
}

const goToDetail = (id) => {
	uni.navigateTo({
		url: `/pages/foodDetail/foodDetail?id=${id}`
	})
}

onMounted(() => {
	loadFoodList()
	
	// 监听 tabBar 点击事件
	uni.onTabItemTap((e) => {
		if (e.pagePath === 'pages/foodPage/foodPage') {
			loadFoodList()
		}
	})
})
</script>

<style scoped lang="scss">
.food-container {
	min-height: 100vh;
	background: #f5f5f5;
}

.search-section {
	background: #fff;
	padding: 20rpx 30rpx;
	
	.search-bar {
		display: flex;
		align-items: center;
		background: #f5f5f5;
		border-radius: 40rpx;
		padding: 20rpx 30rpx;
		
		.search-input {
			flex: 1;
			margin-left: 16rpx;
			font-size: 28rpx;
		}
	}
}

.food-list {
	padding: 20rpx 30rpx;
	
	.loading-container {
		padding: 60rpx 0;
	}
	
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
			background: #f0f0f0;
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
			
			.food-tags {
				margin-top: 16rpx;
				
				.tag {
					font-size: 22rpx;
					color: #667eea;
					background: rgba(102, 126, 234, 0.1);
					padding: 6rpx 16rpx;
					border-radius: 8rpx;
				}
			}
		}
	}
}

.empty {
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 100rpx 0;
	
	text {
		font-size: 28rpx;
		color: #999;
	}
}
</style>
