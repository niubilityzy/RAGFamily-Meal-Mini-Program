<template>
	<view class="ai-container">
		<view class="header">
			<view class="nav-bar">
				<view class="back-btn" @click="goBack">
					<text class="back-icon">←</text>
				</view>
			</view>
			<view class="header-title">AI 智能推荐</view>
			<view class="header-desc">基于您的健康目标和偏好，为您推荐最适合的菜谱</view>
		</view>
		
		<view class="input-section">
			<view class="section-title">您有什么食材？</view>
			<view class="input-hint">输入您现有的食材，用逗号分隔</view>
			<textarea 
				class="ingredients-input" 
				v-model="formData.ingredients"
				placeholder="例如：鸡胸肉、胡萝卜、西兰花"
				maxlength="200"
				:disabled="loading"
			/>
			
			<view class="section-title" style="margin-top: 30rpx;">饮食偏好</view>
			<view class="tags-container">
				<view 
					class="tag-item" 
					v-for="tag in dietaryTags" 
					:key="tag"
					:class="{ active: selectedDietary.includes(tag), disabled: loading }"
					@click="!loading && toggleDietary(tag)"
				>
					{{ tag }}
				</view>
			</view>
			
			<view class="section-title" style="margin-top: 30rpx;">用餐场景</view>
			<view class="scene-container">
				<view 
					class="scene-item" 
					v-for="scene in mealScenes" 
					:key="scene.value"
					:class="{ active: formData.mealScene === scene.value, disabled: loading }"
					@click="!loading && (formData.mealScene = scene.value)"
				>
					<text class="scene-icon">{{ scene.icon }}</text>
					<text class="scene-name">{{ scene.label }}</text>
				</view>
			</view>
			
			<button class="recommend-btn" :loading="loading" :disabled="loading" @click="getRecommendations">
				{{ loading ? 'AI思考中...' : '获取智能推荐' }}
			</button>
		</view>
		
		<!-- 加载状态展示 -->
		<view class="loading-section" v-if="loading">
			<view class="loading-animation">
				<view class="loading-dot"></view>
				<view class="loading-dot"></view>
				<view class="loading-dot"></view>
			</view>
			<view class="loading-text">{{ loadingText }}</view>
			<view class="loading-hint">AI正在分析食材搭配，请稍候...</view>
			<view class="loading-progress">
				<view class="progress-bar">
					<view class="progress-fill" :style="{ width: progressPercent + '%' }"></view>
				</view>
				<text class="progress-text">{{ progressPercent }}%</text>
			</view>
			<button class="cancel-btn" @click="cancelRequest">取消</button>
		</view>
		
		<view class="result-section" v-if="!loading && recommendations.length > 0">
			<view class="result-header">
				<text class="section-title">为您推荐</text>
				<text class="result-time">⏱ {{ responseTime }}秒</text>
			</view>
			<view class="recipe-list">
				<view class="recipe-item" v-for="recipe in recommendations" :key="recipe.id || recipe.recipeId" @click="goToDetail(recipe.id || recipe.recipeId)">
					<image class="recipe-cover" :src="recipe.coverImageUrl || '/static/c1.png'" mode="aspectFill"></image>
					<view class="recipe-info">
						<text class="recipe-name">{{ recipe.name || recipe.recipeName }}</text>
						<text class="recipe-desc" v-if="recipe.description || recipe.ragGeneratedContent">{{ recipe.description || recipe.ragGeneratedContent }}</text>
						<view class="recipe-meta">
							<text class="meta-item" v-if="recipe.totalCalories">🔥 {{ recipe.totalCalories }} kcal</text>
							<text class="meta-item" v-if="recipe.cookingTime">⏱ {{ recipe.cookingTime }}分钟</text>
							<text class="meta-item" v-if="recipe.matchScore">⭐ 匹配度: {{ (recipe.matchScore * 100).toFixed(1) }}%</text>
						</view>
					</view>
				</view>
			</view>
		</view>
		
		<!-- 缓存结果提示 -->
		<view class="cache-notice" v-if="isCacheResult">
			<text class="cache-text">📦 这是缓存的推荐结果</text>
			<button class="refresh-btn" size="mini" @click="getRecommendations(true)">刷新</button>
		</view>
		
		<view class="popular-section" v-if="!loading">
			<view class="section-title">热门菜谱</view>
			<view class="recipe-list">
				<view class="recipe-item" v-for="recipe in popularRecipes" :key="recipe.id" @click="goToDetail(recipe.id)">
					<image class="recipe-cover" :src="recipe.coverImageUrl || '/static/c1.png'" mode="aspectFill"></image>
					<view class="recipe-info">
						<text class="recipe-name">{{ recipe.name }}</text>
						<view class="recipe-meta">
							<text class="meta-item">👁 {{ recipe.views || 0 }}</text>
							<text class="meta-item">❤️ {{ recipe.likes || 0 }}</text>
						</view>
					</view>
				</view>
			</view>
		</view>
	</view>
</template>

<script setup>
import { ref, reactive, onMounted, onUnmounted } from 'vue'
import api from '@/api/index.js'

const loading = ref(false)
const recommendations = ref([])
const popularRecipes = ref([])
const selectedDietary = ref([])
const loadingText = ref('正在分析...')
const progressPercent = ref(0)
const responseTime = ref(0)
const isCacheResult = ref(false)
const requestTask = ref(null)
const progressTimer = ref(null)
const loadingTexts = [
	'正在分析食材...',
	'检索相似菜谱...',
	'AI生成推荐...',
	'优化搭配方案...',
	'即将完成...'
]

const formData = reactive({
	ingredients: '',
	mealScene: '午餐',
	topK: 5
})

const dietaryTags = ['低盐', '低糖', '低脂', '高蛋白', '素食', '清淡']

const mealScenes = [
	{ value: '早餐', label: '早餐', icon: '🌅' },
	{ value: '午餐', label: '午餐', icon: '☀️' },
	{ value: '晚餐', label: '晚餐', icon: '🌙' },
	{ value: '加餐', label: '加餐', icon: '🍪' }
]

const toggleDietary = (tag) => {
	const index = selectedDietary.value.indexOf(tag)
	if (index > -1) {
		selectedDietary.value.splice(index, 1)
	} else {
		selectedDietary.value.push(tag)
	}
}

// 模拟进度条
const startProgress = () => {
	progressPercent.value = 0
	let textIndex = 0
	
	progressTimer.value = setInterval(() => {
		// 进度条增长速度逐渐变慢
		const increment = Math.max(1, 5 - Math.floor(progressPercent.value / 20))
		progressPercent.value = Math.min(95, progressPercent.value + increment)
		
		// 更新加载文字
		if (progressPercent.value > (textIndex + 1) * 20 && textIndex < loadingTexts.length - 1) {
			textIndex++
			loadingText.value = loadingTexts[textIndex]
		}
	}, 500)
}

const stopProgress = () => {
	if (progressTimer.value) {
		clearInterval(progressTimer.value)
		progressTimer.value = null
	}
	progressPercent.value = 100
}

const getRecommendations = async (forceRefresh = false) => {
	if (!formData.ingredients.trim()) {
		uni.showToast({
			title: '请输入食材',
			icon: 'none'
		})
		return
	}
	
	// 检查缓存
	const cacheKey = `recommend_${formData.ingredients}_${selectedDietary.value.join(',')}_${formData.mealScene}`
	if (!forceRefresh) {
		const cached = uni.getStorageSync(cacheKey)
		if (cached && Date.now() - cached.timestamp < 5 * 60 * 1000) { // 5分钟缓存
			recommendations.value = cached.data
			isCacheResult.value = true
			responseTime.value = 0.1
			uni.showToast({
				title: '已加载缓存结果',
				icon: 'none'
			})
			return
		}
	}
	
	isCacheResult.value = false
	loading.value = true
	loadingText.value = loadingTexts[0]
	const startTime = Date.now()
	
	// 启动进度条
	startProgress()
	
	// 保存请求任务用于取消
	let currentRequest = null
	
	try {
		const ingredients = formData.ingredients.split(/[,，]/).map(s => s.trim()).filter(s => s)
		
		// 使用 Promise 包装 uni.request 以支持取消
		const res = await new Promise((resolve, reject) => {
			const token = uni.getStorageSync('token')
			currentRequest = uni.request({
				url: 'http://localhost:8080/api/rag/recipe/recommend',
				method: 'POST',
				data: {
					availableIngredients: ingredients,
					dietaryRestrictions: selectedDietary.value,
					mealScene: formData.mealScene,
					topK: formData.topK
				},
				timeout: 60000,
				header: {
					'Content-Type': 'application/json',
					...(token ? { 'Authorization': 'Bearer ' + token } : {})
				},
				success: (res) => {
					if (res.statusCode === 200 && res.data.code === 200) {
						resolve(res.data.data)
					} else {
						reject(new Error(res.data.message || '请求失败'))
					}
				},
				fail: (err) => {
					if (err.errMsg && err.errMsg.includes('abort')) {
						reject(new Error('请求已取消'))
					} else {
						reject(err)
					}
				}
			})
		})
		
		requestTask.value = currentRequest
		recommendations.value = res || []
		responseTime.value = ((Date.now() - startTime) / 1000).toFixed(1)
		
		// 缓存结果
		if (recommendations.value.length > 0) {
			uni.setStorageSync(cacheKey, {
				data: recommendations.value,
				timestamp: Date.now()
			})
		}
		
		if (recommendations.value.length === 0) {
			uni.showToast({
				title: '暂无推荐结果',
				icon: 'none'
			})
		}
	} catch (e) {
		if (e.message === '请求已取消') {
			uni.showToast({
				title: '已取消',
				icon: 'none'
			})
		} else {
			console.error('获取推荐失败', e)
			uni.showToast({
				title: '获取失败，请重试',
				icon: 'none'
			})
		}
	} finally {
		stopProgress()
		loading.value = false
		requestTask.value = null
	}
}

const cancelRequest = () => {
	if (requestTask.value) {
		requestTask.value.abort()
	}
}

const loadPopularRecipes = async () => {
	try {
		const res = await api.rag.getPopularRecipes(6)
		popularRecipes.value = res || []
	} catch (e) {
		console.error('获取热门菜谱失败', e)
	}
}

const goToDetail = (id) => {
	uni.navigateTo({
		url: `/pages/recipeDetail/recipeDetail?id=${id}`
	})
}

const goBack = () => {
	uni.navigateBack()
}

onMounted(() => {
	loadPopularRecipes()
})

onUnmounted(() => {
	if (progressTimer.value) {
		clearInterval(progressTimer.value)
	}
})
</script>

<style scoped lang="scss">
.ai-container {
	min-height: 100vh;
	background: #f5f5f5;
	padding-bottom: 40rpx;
}

.header {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	padding: 20rpx 30rpx 60rpx;
	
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
	
	.header-title {
		font-size: 40rpx;
		font-weight: bold;
		color: #fff;
	}
	
	.header-desc {
		font-size: 24rpx;
		color: rgba(255, 255, 255, 0.8);
		margin-top: 16rpx;
	}
}

.input-section {
	margin: -30rpx 30rpx 30rpx;
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;
	box-shadow: 0 8rpx 24rpx rgba(0, 0, 0, 0.06);
}

.section-title {
	font-size: 30rpx;
	font-weight: 500;
	color: #333;
	margin-bottom: 20rpx;
}

.input-hint {
	font-size: 24rpx;
	color: #999;
	margin-bottom: 16rpx;
}

.ingredients-input {
	width: 100%;
	min-height: 120rpx;
	background: #f5f5f5;
	border-radius: 16rpx;
	padding: 20rpx;
	font-size: 28rpx;
	box-sizing: border-box;
	
	&:disabled {
		opacity: 0.6;
	}
}

.tags-container {
	display: flex;
	flex-wrap: wrap;
	gap: 16rpx;
	
	.tag-item {
		padding: 12rpx 24rpx;
		background: #f5f5f5;
		border-radius: 30rpx;
		font-size: 26rpx;
		color: #666;
		
		&.active {
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
			color: #fff;
		}
		
		&.disabled {
			opacity: 0.5;
			pointer-events: none;
		}
	}
}

.scene-container {
	display: flex;
	gap: 20rpx;
	
	.scene-item {
		flex: 1;
		background: #f5f5f5;
		border-radius: 16rpx;
		padding: 24rpx 16rpx;
		display: flex;
		flex-direction: column;
		align-items: center;
		
		.scene-icon {
			font-size: 40rpx;
		}
		
		.scene-name {
			font-size: 24rpx;
			color: #666;
			margin-top: 8rpx;
		}
		
		&.active {
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
			
			.scene-name {
				color: #fff;
			}
		}
		
		&.disabled {
			opacity: 0.5;
			pointer-events: none;
		}
	}
}

.recommend-btn {
	width: 100%;
	height: 90rpx;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: #fff;
	border: none;
	border-radius: 45rpx;
	font-size: 32rpx;
	font-weight: bold;
	margin-top: 40rpx;
	
	&:disabled {
		opacity: 0.7;
	}
	
	&::after {
		border: none;
	}
}

// 加载状态样式
.loading-section {
	margin: 0 30rpx 30rpx;
	background: #fff;
	border-radius: 24rpx;
	padding: 60rpx 40rpx;
	display: flex;
	flex-direction: column;
	align-items: center;
	box-shadow: 0 8rpx 24rpx rgba(0, 0, 0, 0.06);
	
	.loading-animation {
		display: flex;
		gap: 16rpx;
		margin-bottom: 30rpx;
		
		.loading-dot {
			width: 20rpx;
			height: 20rpx;
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
			border-radius: 50%;
			animation: bounce 1.4s infinite ease-in-out both;
			
			&:nth-child(1) {
				animation-delay: -0.32s;
			}
			&:nth-child(2) {
				animation-delay: -0.16s;
			}
		}
	}
	
	.loading-text {
		font-size: 32rpx;
		font-weight: 500;
		color: #333;
		margin-bottom: 16rpx;
	}
	
	.loading-hint {
		font-size: 26rpx;
		color: #999;
		margin-bottom: 40rpx;
	}
	
	.loading-progress {
		width: 100%;
		display: flex;
		align-items: center;
		gap: 20rpx;
		margin-bottom: 30rpx;
		
		.progress-bar {
			flex: 1;
			height: 12rpx;
			background: #f0f0f0;
			border-radius: 6rpx;
			overflow: hidden;
			
			.progress-fill {
				height: 100%;
				background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
				border-radius: 6rpx;
				transition: width 0.3s ease;
			}
		}
		
		.progress-text {
			font-size: 24rpx;
			color: #667eea;
			font-weight: 500;
			min-width: 60rpx;
			text-align: right;
		}
	}
	
	.cancel-btn {
		width: 200rpx;
		height: 70rpx;
		background: #f5f5f5;
		color: #666;
		border: none;
		border-radius: 35rpx;
		font-size: 28rpx;
		
		&::after {
			border: none;
		}
	}
}

@keyframes bounce {
	0%, 80%, 100% {
		transform: scale(0);
	}
	40% {
		transform: scale(1);
	}
}

.result-section {
	margin: 0 30rpx 30rpx;
	
	.result-header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		margin-bottom: 20rpx;
		
		.result-time {
			font-size: 24rpx;
			color: #999;
		}
	}
}

.cache-notice {
	margin: 0 30rpx 30rpx;
	background: #fff8e6;
	border-radius: 16rpx;
	padding: 20rpx 30rpx;
	display: flex;
	justify-content: space-between;
	align-items: center;
	
	.cache-text {
		font-size: 26rpx;
		color: #ff9500;
	}
	
	.refresh-btn {
		margin: 0;
		background: #ff9500;
		color: #fff;
		font-size: 24rpx;
	}
}

.popular-section {
	margin: 0 30rpx;
}

.recipe-list {
	display: flex;
	flex-wrap: wrap;
	gap: 20rpx;
	
	.recipe-item {
		width: calc(50% - 10rpx);
		background: #fff;
		border-radius: 20rpx;
		overflow: hidden;
		
		.recipe-cover {
			width: 100%;
			height: 240rpx;
		}
		
		.recipe-info {
			padding: 20rpx;
			
			.recipe-name {
				font-size: 28rpx;
				color: #333;
				font-weight: 500;
				display: block;
				overflow: hidden;
				text-overflow: ellipsis;
				white-space: nowrap;
			}
			
			.recipe-desc {
				font-size: 22rpx;
				color: #999;
				margin-top: 8rpx;
				display: block;
				overflow: hidden;
				text-overflow: ellipsis;
				white-space: nowrap;
			}
			
			.recipe-meta {
				display: flex;
				gap: 16rpx;
				margin-top: 12rpx;
				
				.meta-item {
					font-size: 22rpx;
					color: #999;
				}
			}
		}
	}
}
</style>