<template>
	<view class="login-container">
		<view class="logo-section">
			<image class="logo" src="/static/logo.png" mode="aspectFit"></image>
			<text class="app-name">家庭营养膳食</text>
		</view>
		
		<view class="form-section">
			<view class="tab-bar">
				<view 
					class="tab-item" 
					:class="{ active: isLogin }" 
					@click="switchTab(true)"
				>
					登录
				</view>
				<view 
					class="tab-item" 
					:class="{ active: !isLogin }" 
					@click="switchTab(false)"
				>
					注册
				</view>
			</view>
			
			<view class="form-item">
				<view class="input-wrapper">
					<text class="input-label">用户名</text>
					<input 
						class="input" 
						v-model="formData.username" 
						placeholder="请输入用户名"
					/>
				</view>
			</view>
			
			<view class="form-item">
				<view class="input-wrapper">
					<text class="input-label">密码</text>
					<input 
						class="input" 
						v-model="formData.password" 
						type="password" 
						placeholder="请输入密码"
					/>
				</view>
			</view>
			
			<view class="form-item" v-if="!isLogin">
				<view class="input-wrapper">
					<text class="input-label">昵称</text>
					<input 
						class="input" 
						v-model="formData.nickname" 
						placeholder="请输入昵称（可选）"
					/>
				</view>
			</view>
			
			<button class="submit-btn" :loading="loading" @click="handleSubmit">
				{{ isLogin ? '登录' : '注册' }}
			</button>
		</view>
	</view>
</template>

<script setup>
import { ref, reactive } from 'vue'
import api from '@/api/index.js'

const isLogin = ref(true)
const loading = ref(false)

const formData = reactive({
	username: '',
	password: '',
	nickname: ''
})

const switchTab = (login) => {
	isLogin.value = login
	formData.username = ''
	formData.password = ''
	formData.nickname = ''
}

const validateForm = () => {
	if (!formData.username.trim()) {
		uni.showToast({
			title: '请输入用户名',
			icon: 'none'
		})
		return false
	}
	if (!formData.password.trim()) {
		uni.showToast({
			title: '请输入密码',
			icon: 'none'
		})
		return false
	}
	return true
}

const handleSubmit = async () => {
	if (!validateForm()) return
	
	loading.value = true
	try {
		if (isLogin.value) {
			const res = await api.user.login({
				username: formData.username,
				password: formData.password
			})
			uni.setStorageSync('token', res.token)
			uni.setStorageSync('userInfo', res.userInfo)
			uni.showToast({
				title: '登录成功',
				icon: 'success'
			})
			setTimeout(() => {
				uni.switchTab({
					url: '/pages/mainPage/mainPage'
				})
			}, 1500)
		} else {
			await api.user.register({
				username: formData.username,
				password: formData.password,
				nickname: formData.nickname || undefined
			})
			uni.showToast({
				title: '注册成功，请登录',
				icon: 'success'
			})
			switchTab(true)
		}
	} catch (e) {
		console.error(e)
	} finally {
		loading.value = false
	}
}
</script>

<style scoped lang="scss">
.login-container {
	min-height: 100vh;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	padding: 40rpx;
	display: flex;
	flex-direction: column;
}

.logo-section {
	flex: 1;
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	
	.logo {
		width: 200rpx;
		height: 200rpx;
		border-radius: 40rpx;
		background: #fff;
	}
	
	.app-name {
		margin-top: 30rpx;
		font-size: 40rpx;
		font-weight: bold;
		color: #fff;
	}
}

.form-section {
	background: #fff;
	border-radius: 30rpx;
	padding: 40rpx;
	box-shadow: 0 10rpx 40rpx rgba(0, 0, 0, 0.1);
}

.tab-bar {
	display: flex;
	margin-bottom: 50rpx;
	border-bottom: 2rpx solid #f0f0f0;
	
	.tab-item {
		flex: 1;
		text-align: center;
		padding: 20rpx 0;
		font-size: 32rpx;
		color: #999;
		position: relative;
		
		&.active {
			color: #667eea;
			font-weight: bold;
			
			&::after {
				content: '';
				position: absolute;
				bottom: -2rpx;
				left: 50%;
				transform: translateX(-50%);
				width: 60rpx;
				height: 4rpx;
				background: #667eea;
				border-radius: 2rpx;
			}
		}
	}
}

.form-item {
	margin-bottom: 30rpx;
	
	.input-wrapper {
		display: flex;
		align-items: center;
		background: #f5f5f5;
		border-radius: 16rpx;
		padding: 20rpx 30rpx;
		
		.input-label {
			font-size: 28rpx;
			color: #666;
			margin-right: 20rpx;
			width: 120rpx;
		}
		
		.input {
			flex: 1;
			font-size: 28rpx;
		}
	}
}

.submit-btn {
	width: 100%;
	height: 90rpx;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: #fff;
	border: none;
	border-radius: 45rpx;
	font-size: 32rpx;
	font-weight: bold;
	margin-top: 30rpx;
	
	&::after {
		border: none;
	}
}
</style>
