<template>
	<view class="mine-container">
		<view class="header">
			<view class="user-info" @click="goToEditProfile">
				<image class="avatar" :src="userInfo?.avatarUrl || '/static/uni.png'" mode="aspectFill"></image>
				<view class="info">
					<text class="nickname">{{ userInfo?.nickname || userInfo?.username || '用户' }}</text>
					<text class="username">@{{ userInfo?.username || '' }}</text>
				</view>
				<uni-icons type="right" size="18" color="#999"></uni-icons>
			</view>
		</view>
		
		<view class="menu-list">
			<view class="menu-section">
				<view class="menu-item" @click="goToFamily">
					<view class="menu-left">
						<view class="menu-icon" style="background: #667eea;">
							<text>👨‍👩‍👧‍👦</text>
						</view>
						<text class="menu-text">家庭群组</text>
					</view>
					<uni-icons type="right" size="18" color="#ccc"></uni-icons>
				</view>
				<view class="menu-item" @click="goToHealth">
					<view class="menu-left">
						<view class="menu-icon" style="background: #6BCB77;">
							<text>📊</text>
						</view>
						<text class="menu-text">健康分析</text>
					</view>
					<uni-icons type="right" size="18" color="#ccc"></uni-icons>
				</view>
			</view>
			
			<view class="menu-section">
				<view class="menu-item" @click="goToEditProfile">
					<view class="menu-left">
						<view class="menu-icon" style="background: #4D96FF;">
							<text>⚙️</text>
						</view>
						<text class="menu-text">编辑资料</text>
					</view>
					<uni-icons type="right" size="18" color="#ccc"></uni-icons>
				</view>
				<view class="menu-item" @click="goToFeedback">
					<view class="menu-left">
						<view class="menu-icon" style="background: #FF9F43;">
							<text>💬</text>
						</view>
						<text class="menu-text">意见反馈</text>
					</view>
					<uni-icons type="right" size="18" color="#ccc"></uni-icons>
				</view>
				<view class="menu-item">
					<view class="menu-left">
						<view class="menu-icon" style="background: #FFD93D;">
							<text>❓</text>
						</view>
						<text class="menu-text">帮助中心</text>
					</view>
					<uni-icons type="right" size="18" color="#ccc"></uni-icons>
				</view>
				<view class="menu-item">
					<view class="menu-left">
						<view class="menu-icon" style="background: #FF6B6B;">
							<text>ℹ️</text>
						</view>
						<text class="menu-text">关于我们</text>
					</view>
					<uni-icons type="right" size="18" color="#ccc"></uni-icons>
				</view>
			</view>
			
			<view class="logout-section">
				<button class="logout-btn" @click="handleLogout">退出登录</button>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import api from '@/api/index.js'

const userInfo = ref(null)

const loadUserInfo = async () => {
	try {
		// 先从缓存读取用户信息，立即显示
		const cached = uni.getStorageSync('userInfo')
		if (cached) {
			userInfo.value = cached
		}
		// 然后从服务器获取最新数据并更新缓存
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

const goToEditProfile = () => {
	uni.navigateTo({
		url: '/pages/editProfile/editProfile'
	})
}

const goToFamily = () => {
	uni.navigateTo({
		url: '/pages/familyPage/familyPage'
	})
}

const goToHealth = () => {
	uni.switchTab({
		url: '/pages/healthPage/healthPage'
	})
}

const goToFeedback = () => {
	uni.navigateTo({
		url: '/pages/feedback/feedback'
	})
}

const handleLogout = () => {
	uni.showModal({
		title: '提示',
		content: '确定要退出登录吗？',
		success: (res) => {
			if (res.confirm) {
				uni.removeStorageSync('token')
				uni.removeStorageSync('userInfo')
				uni.reLaunch({
					url: '/pages/loginPage/loginPage'
				})
			}
		}
	})
}

onMounted(() => {
	loadUserInfo()
	
	// 监听 tabBar 点击事件
	uni.onTabItemTap((e) => {
		if (e.pagePath === 'pages/minePage/minePage') {
			loadUserInfo()
		}
	})
})
</script>

<style scoped lang="scss">
.mine-container {
	min-height: 100vh;
	background: #f5f5f5;
}

.header {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	padding: 60rpx 30rpx 40rpx;
	
	.user-info {
		display: flex;
		align-items: center;
		
		.avatar {
			width: 120rpx;
			height: 120rpx;
			border-radius: 50%;
			background: #fff;
			margin-right: 24rpx;
		}
		
		.info {
			flex: 1;
			display: flex;
			flex-direction: column;
			
			.nickname {
				font-size: 36rpx;
				font-weight: bold;
				color: #fff;
			}
			
			.username {
				font-size: 24rpx;
				color: rgba(255, 255, 255, 0.7);
				margin-top: 8rpx;
			}
		}
	}
}

.menu-list {
	margin-top: 20rpx;
	
	.menu-section {
		background: #fff;
		margin-bottom: 20rpx;
		
		.menu-item {
			display: flex;
			align-items: center;
			justify-content: space-between;
			padding: 30rpx;
			
			&:not(:last-child) {
				border-bottom: 1rpx solid #f0f0f0;
			}
			
			.menu-left {
				display: flex;
				align-items: center;
				
				.menu-icon {
					width: 70rpx;
					height: 70rpx;
					border-radius: 16rpx;
					display: flex;
					align-items: center;
					justify-content: center;
					font-size: 32rpx;
					margin-right: 20rpx;
				}
				
				.menu-text {
					font-size: 28rpx;
					color: #333;
				}
			}
		}
	}
	
	.logout-section {
		padding: 40rpx 30rpx;
		
		.logout-btn {
			width: 100%;
			height: 90rpx;
			background: #fff;
			color: #FF6B6B;
			border: none;
			border-radius: 45rpx;
			font-size: 30rpx;
			
			&::after {
				border: none;
			}
		}
	}
}
</style>
