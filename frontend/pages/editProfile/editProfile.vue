<template>
	<view class="edit-profile-container">
		<view class="avatar-section">
			<image class="avatar" :src="formData.avatarUrl || '/static/uni.png'" mode="aspectFill"></image>
			<text class="change-avatar">更换头像</text>
		</view>
		
		<view class="form-section">
			<view class="form-item">
				<view class="form-label">昵称</view>
				<input 
					class="form-input" 
					v-model="formData.nickname" 
					placeholder="请输入昵称"
				/>
			</view>
			
			<view class="form-item">
				<view class="form-label">性别</view>
				<picker :range="genderOptions" range-key="label" :value="genderIndex" @change="onGenderChange">
					<view class="picker-value">{{ currentGenderLabel }}</view>
				</picker>
			</view>
			
			<view class="form-item">
				<view class="form-label">年龄</view>
				<input 
					class="form-input" 
					v-model="formData.age" 
					type="number" 
					placeholder="请输入年龄"
				/>
			</view>
			
			<view class="form-item">
				<view class="form-label">身高（米）</view>
				<input 
					class="form-input" 
					v-model="formData.height" 
					type="digit" 
					placeholder="请输入身高，如1.75"
				/>
			</view>
			
			<view class="form-item">
				<view class="form-label">体重（千克）</view>
				<input 
					class="form-input" 
					v-model="formData.weight" 
					type="digit" 
					placeholder="请输入体重，如70.0"
				/>
			</view>
			
			<view class="form-item">
				<view class="form-label">活动量</view>
				<picker :range="activityOptions" range-key="label" :value="activityIndex" @change="onActivityChange">
					<view class="picker-value">{{ currentActivityLabel }}</view>
				</picker>
			</view>
			
			<view class="form-item">
				<view class="form-label">健康目标</view>
				<picker :range="goalOptions" range-key="label" :value="goalIndex" @change="onGoalChange">
					<view class="picker-value">{{ currentGoalLabel }}</view>
				</picker>
			</view>
			
			<view class="form-item">
				<view class="form-label">目标体重（千克）</view>
				<input 
					class="form-input" 
					v-model="formData.targetWeight" 
					type="digit" 
					placeholder="请输入目标体重"
				/>
			</view>
			
			<view class="form-item">
				<view class="form-label">手机</view>
				<input 
					class="form-input" 
					v-model="formData.phone" 
					type="number" 
					placeholder="请输入手机号"
				/>
			</view>
			
			<view class="form-item">
				<view class="form-label">邮箱</view>
				<input 
					class="form-input" 
					v-model="formData.email" 
					type="text" 
					placeholder="请输入邮箱"
				/>
			</view>
		</view>
		
		<view class="submit-section">
			<button class="submit-btn" :loading="loading" @click="handleSubmit">
				保存
			</button>
		</view>
	</view>
</template>

<script setup>
import { ref, computed, reactive, onMounted } from 'vue'
import api from '@/api/index.js'

const genderOptions = [
	{ value: 0, label: '未知' },
	{ value: 1, label: '男' },
	{ value: 2, label: '女' }
]

const activityOptions = [
	{ value: 1, label: '久坐' },
	{ value: 2, label: '轻度活动' },
	{ value: 3, label: '中度活动' },
	{ value: 4, label: '高度活动' },
	{ value: 5, label: '极高活动' }
]

const goalOptions = [
	{ value: 1, label: '减脂' },
	{ value: 2, label: '增重' },
	{ value: 3, label: '维持健康' }
]

const loading = ref(false)
const genderIndex = ref(0)
const activityIndex = ref(0)
const goalIndex = ref(2)

const formData = reactive({
	nickname: '',
	avatarUrl: '',
	gender: 0,
	age: '',
	height: '',
	weight: '',
	activityLevel: 1,
	healthGoal: 3,
	targetWeight: '',
	phone: '',
	email: ''
})

const currentGenderLabel = computed(() => genderOptions[genderIndex.value]?.label || '')
const currentActivityLabel = computed(() => activityOptions[activityIndex.value]?.label || '')
const currentGoalLabel = computed(() => goalOptions[goalIndex.value]?.label || '')

const onGenderChange = (e) => {
	genderIndex.value = parseInt(e.detail.value)
	formData.gender = genderOptions[genderIndex.value].value
}

const onActivityChange = (e) => {
	activityIndex.value = parseInt(e.detail.value)
	formData.activityLevel = activityOptions[activityIndex.value].value
}

const onGoalChange = (e) => {
	goalIndex.value = parseInt(e.detail.value)
	formData.healthGoal = goalOptions[goalIndex.value].value
}

const loadUserInfo = async () => {
	try {
		const res = await api.user.getInfo()
		Object.assign(formData, {
			nickname: res.nickname || '',
			avatarUrl: res.avatarUrl || '',
			gender: res.gender || 0,
			age: res.age || '',
			height: res.height || '',
			weight: res.weight || '',
			activityLevel: res.activityLevel || 1,
			healthGoal: res.healthGoal || 3,
			targetWeight: res.targetWeight || '',
			phone: res.phone || '',
			email: res.email || ''
		})
		genderIndex.value = genderOptions.findIndex(g => g.value === formData.gender)
		activityIndex.value = activityOptions.findIndex(a => a.value === formData.activityLevel)
		goalIndex.value = goalOptions.findIndex(g => g.value === formData.healthGoal)
	} catch (e) {
		console.error('获取用户信息失败', e)
	}
}

const handleSubmit = async () => {
	loading.value = true
	try {
		const data = {
			...formData,
			age: formData.age ? parseInt(formData.age) : undefined,
			height: formData.height ? parseFloat(formData.height) : undefined,
			weight: formData.weight ? parseFloat(formData.weight) : undefined,
			targetWeight: formData.targetWeight ? parseFloat(formData.targetWeight) : undefined
		}
		await api.user.updateInfo(data)
		uni.showToast({
			title: '保存成功',
			icon: 'success'
		})
		uni.setStorageSync('userInfo', { ...uni.getStorageSync('userInfo'), ...data })
		setTimeout(() => {
			uni.navigateBack()
		}, 1500)
	} catch (e) {
		console.error('保存失败', e)
	} finally {
		loading.value = false
	}
}

onMounted(() => {
	loadUserInfo()
})
</script>

<style scoped lang="scss">
.edit-profile-container {
	min-height: 100vh;
	background: #f5f5f5;
	padding-bottom: 40rpx;
}

.avatar-section {
	background: #fff;
	padding: 50rpx 30rpx;
	display: flex;
	flex-direction: column;
	align-items: center;
	margin-bottom: 20rpx;
	
	.avatar {
		width: 160rpx;
		height: 160rpx;
		border-radius: 50%;
		background: #f0f0f0;
	}
	
	.change-avatar {
		font-size: 26rpx;
		color: #667eea;
		margin-top: 20rpx;
	}
}

.form-section {
	background: #fff;
	margin: 0 30rpx;
	border-radius: 20rpx;
	padding: 0 30rpx;
	
	.form-item {
		padding: 30rpx 0;
		display: flex;
		justify-content: space-between;
		align-items: center;
		
		&:not(:last-child) {
			border-bottom: 1rpx solid #f0f0f0;
		}
		
		.form-label {
			font-size: 28rpx;
			color: #333;
			width: 200rpx;
		}
		
		.picker-value {
			font-size: 28rpx;
			color: #666;
			flex: 1;
			text-align: right;
		}
		
		.form-input {
			flex: 1;
			font-size: 28rpx;
			text-align: right;
		}
	}
}

.submit-section {
	padding: 50rpx 30rpx;
	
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
