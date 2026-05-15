<template>
	<view class="family-container">
		<!-- 头部 -->
		<view class="header">
			<view class="header-title">家庭群组</view>
			<view class="header-desc">与家人共享健康饮食</view>
		</view>

		<!-- 加载状态 -->
		<view class="loading-state" v-if="loading">
			<uni-load-more status="loading" text="加载中..."></uni-load-more>
		</view>

		<!-- 无群组状态 -->
		<view class="empty-state" v-else-if="!currentGroup">
			<view class="empty-icon">👨‍👩‍👧‍👦</view>
			<text class="empty-text">暂无家庭群组</text>
			<text class="empty-desc">创建或加入一个家庭群组，与家人共享健康饮食</text>
			<view class="action-btns">
				<button class="create-btn" @click="openCreateModal">创建群组</button>
			</view>
		</view>

		<!-- 有群组状态 -->
		<view class="group-content" v-else>
			<!-- 群组信息卡片 -->
			<view class="group-card">
				<view class="group-header">
					<view class="group-info">
						<text class="group-name">{{ currentGroup.groupName }}</text>
						<text class="group-creator">创建者: {{ currentGroup.creatorNickname }}</text>
					</view>
					<view class="group-actions" v-if="currentGroup.currentUserRole === 1">
					<text class="action-btn" @click="openEditModal">编辑</text>
					<text class="action-btn delete" @click="handleDeleteGroup">解散</text>
				</view>
					<view class="group-actions" v-else>
						<text class="action-btn quit" @click="handleQuitGroup">退出</text>
					</view>
				</view>
				<view class="group-stats">
					<view class="stat-item">
						<text class="stat-value">{{ currentGroup.memberCount || 0 }}</text>
						<text class="stat-label">成员</text>
					</view>
					<view class="stat-item">
						<text class="stat-value">{{ familyFoods.length }}</text>
						<text class="stat-label">食材</text>
					</view>
				</view>
			</view>

			<!-- 成员列表 -->
			<view class="section-card">
				<view class="section-header">
					<text class="section-title">家庭成员</text>
					<text class="add-btn" v-if="currentGroup.currentUserRole === 1" @click="openInviteModal">+ 邀请</text>
				</view>
				<view class="member-list">
					<view class="member-item" v-for="member in groupMembers" :key="member.id">
						<image class="member-avatar" :src="member.avatarUrl || '/static/uni.png'" mode="aspectFill"></image>
						<view class="member-info">
							<text class="member-name">{{ member.nickname }}</text>
							<text class="member-role">{{ member.roleText }}</text>
						</view>
						<text class="remove-btn" v-if="currentGroup.currentUserRole === 1 && member.role !== 1" @click="handleRemoveMember(member.userId)">移除</text>
					</view>
				</view>
			</view>

			<!-- 家庭食材 -->
			<view class="section-card">
				<view class="section-header">
					<text class="section-title">家庭食材</text>
					<text class="add-btn" @click="openAddFoodModal">+ 添加</text>
				</view>
				<view class="food-list" v-if="familyFoods.length > 0">
					<view class="food-item" v-for="food in familyFoods" :key="food.id" :class="{ 'expiring': food.expiringSoon }">
						<image class="food-image" :src="food.foodImage || '/static/c1.png'" mode="aspectFill"></image>
						<view class="food-info">
							<text class="food-name">{{ food.foodName }}</text>
							<text class="food-quantity">{{ food.quantity }} {{ food.unit }}</text>
							<text class="food-expiry" v-if="food.expiringSoon">⚠️ 还有{{ food.daysUntilExpiry }}天过期</text>
							<text class="food-expiry" v-else>保质期至: {{ food.expiryDate }}</text>
						</view>
						<view class="food-actions">
							<text class="edit-btn" @click="handleEditFood(food)">编辑</text>
							<text class="delete-btn" @click="handleDeleteFood(food.id)">删除</text>
						</view>
					</view>
				</view>
				<view class="empty-food" v-else>
					<text>暂无食材，点击添加</text>
				</view>
			</view>
		</view>

		<!-- 创建群组弹窗 -->
		<uni-popup ref="createPopup" type="center">
			<view class="modal-content">
				<view class="modal-title">创建家庭群组</view>
				<input class="modal-input" v-model="createForm.groupName" placeholder="请输入群组名称" />
				<textarea class="modal-textarea" v-model="createForm.description" placeholder="请输入群组描述（可选）" />
				<view class="modal-btns">
					<button class="cancel-btn" @click="closeCreateModal">取消</button>
					<button class="confirm-btn" @click="handleCreateGroup">创建</button>
				</view>
			</view>
		</uni-popup>

		<!-- 编辑群组弹窗 -->
		<uni-popup ref="editPopup" type="center">
			<view class="modal-content">
				<view class="modal-title">编辑群组信息</view>
				<input class="modal-input" v-model="editForm.groupName" placeholder="请输入群组名称" />
				<textarea class="modal-textarea" v-model="editForm.description" placeholder="请输入群组描述（可选）" />
				<view class="modal-btns">
					<button class="cancel-btn" @click="closeEditModal">取消</button>
					<button class="confirm-btn" @click="handleUpdateGroup">保存</button>
				</view>
			</view>
		</uni-popup>

		<!-- 邀请成员弹窗 -->
		<uni-popup ref="invitePopup" type="center">
			<view class="modal-content">
				<view class="modal-title">邀请成员</view>
				<input class="modal-input" v-model="inviteUserId" type="number" placeholder="请输入用户ID" />
				<view class="modal-btns">
					<button class="cancel-btn" @click="closeInviteModal">取消</button>
					<button class="confirm-btn" @click="handleInviteMember">邀请</button>
				</view>
			</view>
		</uni-popup>

		<!-- 添加食材弹窗 -->
		<uni-popup ref="addFoodPopup" type="bottom">
			<view class="food-modal-content">
				<view class="food-modal-header">
					<text class="food-modal-title">添加家庭食材</text>
					<text class="food-modal-close" @click="closeAddFoodModal">✕</text>
				</view>
				
				<!-- 食材选择步骤 -->
				<view v-if="!foodForm.foodId" class="food-select-section">
					<view class="food-search-box">
						<input 
							class="food-search-input" 
							v-model="foodSearchKeyword" 
							placeholder="搜索食材名称" 
							@confirm="searchFoods"
						/>
						<text class="food-search-btn" @click="searchFoods">搜索</text>
					</view>
					
					<!-- 加载状态 -->
					<view class="food-loading" v-if="foodLoading">
						<view class="loading-spinner">
							<view class="spinner-ring"></view>
							<view class="spinner-ring"></view>
						</view>
						<text class="loading-text">加载中...</text>
					</view>
					
					<!-- 食材列表 -->
					<scroll-view class="food-select-list" scroll-y v-else-if="foodList.length > 0">
						<view 
							class="food-select-item" 
							v-for="food in foodList" 
							:key="food.id"
							@click="selectFood(food)"
						>
							<image class="food-select-image" :src="food.imageUrl || '/static/c1.png'" mode="aspectFill"></image>
							<view class="food-select-info">
								<text class="food-select-name">{{ food.name }}</text>
							<text class="food-select-calories">{{ food.calories || 0 }} kcal/100g</text>
							</view>
							<text class="food-select-arrow">→</text>
						</view>
					</scroll-view>
					
					<!-- 空状态 -->
					<view class="food-empty" v-else>
						<text class="food-empty-text">{{ foodSearchKeyword ? '未找到相关食材' : '请输入关键词搜索食材' }}</text>
					</view>
				</view>
				
				<!-- 食材详情填写步骤 -->
				<view v-else class="food-detail-section">
					<view class="selected-food-info">
						<image class="selected-food-image" :src="selectedFood?.imageUrl || '/static/c1.png'" mode="aspectFill"></image>
						<view class="selected-food-text">
							<text class="selected-food-name">{{ selectedFood?.name }}</text>
						<text class="selected-food-calories">{{ selectedFood?.calories || 0 }} kcal/100g</text>
						</view>
						<text class="change-food-btn" @click="changeFood">更换</text>
					</view>
					
					<view class="food-form">
						<view class="form-row">
							<view class="form-item">
								<text class="form-label">数量</text>
								<input class="form-input" v-model="foodForm.quantity" type="digit" placeholder="请输入" />
							</view>
							<view class="form-item">
								<text class="form-label">单位</text>
								<picker class="form-picker" mode="selector" :range="unitOptions" :value="unitIndex" @change="onUnitChange">
									<view class="picker-value">{{ foodForm.unit }}</view>
								</picker>
							</view>
						</view>
						
						<view class="form-row">
							<view class="form-item">
								<text class="form-label">购买日期</text>
								<picker class="form-picker" mode="date" :value="foodForm.purchaseDate" @change="onPurchaseDateChange">
									<view class="picker-value">{{ foodForm.purchaseDate || '请选择' }}</view>
								</picker>
							</view>
							<view class="form-item">
								<text class="form-label">过期日期</text>
								<picker class="form-picker" mode="date" :value="foodForm.expiryDate" @change="onExpiryDateChange">
									<view class="picker-value">{{ foodForm.expiryDate || '请选择' }}</view>
								</picker>
							</view>
						</view>
						
						<view class="form-item full-width">
							<text class="form-label">储存方式</text>
							<picker class="form-picker" mode="selector" :range="storageOptions" :value="storageIndex" @change="onStorageChange">
								<view class="picker-value">{{ foodForm.storageMethod }}</view>
							</picker>
						</view>
					</view>
					
					<view class="food-modal-btns">
						<button class="cancel-btn" @click="closeAddFoodModal">取消</button>
						<button class="confirm-btn" @click="handleAddFood">添加</button>
					</view>
				</view>
			</view>
		</uni-popup>
	</view>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import api from '@/api/index.js'

const loading = ref(false)
const currentGroup = ref(null)
const groupMembers = ref([])
const familyFoods = ref([])
const groupList = ref([])

// 弹窗显示状态
const showCreateModal = ref(false)
const showEditModal = ref(false)
const showInviteModal = ref(false)
const showAddFoodModal = ref(false)

// 表单数据
const createForm = reactive({
	groupName: '',
	description: ''
})

const editForm = reactive({
	groupName: '',
	description: ''
})

const inviteUserId = ref('')

const foodForm = reactive({
	foodId: '',
	quantity: '',
	unit: '克',
	purchaseDate: '',
	expiryDate: '',
	storageMethod: '冷藏'
})

// 食材搜索相关
const foodSearchKeyword = ref('')
const foodList = ref([])
const foodLoading = ref(false)
const selectedFood = ref(null)

// 选项配置
const unitOptions = ['克', '千克', '个', '份', '毫升', '升']
const storageOptions = ['冷藏', '冷冻', '常温', '阴凉干燥']
const unitIndex = computed(() => unitOptions.indexOf(foodForm.unit))
const storageIndex = computed(() => storageOptions.indexOf(foodForm.storageMethod))

// popup ref
const createPopup = ref(null)
const editPopup = ref(null)
const invitePopup = ref(null)
const addFoodPopup = ref(null)

// 打开弹窗方法
const openCreateModal = () => {
	createPopup.value?.open()
}

const openEditModal = () => {
	editForm.groupName = currentGroup.value?.groupName || ''
	editForm.description = currentGroup.value?.description || ''
	editPopup.value?.open()
}

const openInviteModal = () => {
	invitePopup.value?.open()
}

const openAddFoodModal = () => {
	// 重置表单
	foodForm.foodId = ''
	foodForm.quantity = ''
	foodForm.unit = '克'
	foodForm.purchaseDate = ''
	foodForm.expiryDate = ''
	foodForm.storageMethod = '冷藏'
	foodSearchKeyword.value = ''
	foodList.value = []
	selectedFood.value = null
	addFoodPopup.value?.open()
}

// 关闭弹窗方法
const closeCreateModal = () => {
	createPopup.value?.close()
}

const closeEditModal = () => {
	editPopup.value?.close()
}

const closeInviteModal = () => {
	invitePopup.value?.close()
}

const closeAddFoodModal = () => {
	addFoodPopup.value?.close()
}

// 加载家庭群组列表
const loadGroupList = async () => {
	loading.value = true
	try {
		const res = await api.family.getGroupList()
		groupList.value = res || []
		// 如果有群组，默认显示第一个
		if (groupList.value.length > 0) {
			await loadGroupDetail(groupList.value[0].id)
		}
	} catch (e) {
		console.error('获取群组列表失败', e)
	} finally {
		loading.value = false
	}
}

// 加载群组详情
const loadGroupDetail = async (familyId) => {
	try {
		const res = await api.family.getGroupDetail(familyId)
		currentGroup.value = res
		groupMembers.value = res.members || []
		await loadFamilyFoods(familyId)
	} catch (e) {
		console.error('获取群组详情失败', e)
	}
}

// 加载家庭食材
const loadFamilyFoods = async (familyId) => {
	try {
		const res = await api.family.getFoodList(familyId)
		familyFoods.value = res || []
	} catch (e) {
		console.error('获取家庭食材失败', e)
	}
}

// 创建群组
const handleCreateGroup = async () => {
	if (!createForm.groupName.trim()) {
		uni.showToast({ title: '请输入群组名称', icon: 'none' })
		return
	}
	try {
		await api.family.createGroup(createForm)
		uni.showToast({ title: '创建成功', icon: 'success' })
		closeCreateModal()
		createForm.groupName = ''
		createForm.description = ''
		await loadGroupList()
	} catch (e) {
		console.error('创建群组失败', e)
		uni.showToast({ title: '创建失败', icon: 'none' })
	}
}

// 更新群组
const handleUpdateGroup = async () => {
	if (!editForm.groupName.trim()) {
		uni.showToast({ title: '请输入群组名称', icon: 'none' })
		return
	}
	try {
		await api.family.updateGroup(currentGroup.value.id, editForm)
		uni.showToast({ title: '更新成功', icon: 'success' })
		closeEditModal()
		await loadGroupDetail(currentGroup.value.id)
	} catch (e) {
		console.error('更新群组失败', e)
		uni.showToast({ title: '更新失败', icon: 'none' })
	}
}

// 删除群组
const handleDeleteGroup = () => {
	uni.showModal({
		title: '确认解散',
		content: '确定要解散该家庭群组吗？此操作不可恢复',
		success: async (res) => {
			if (res.confirm) {
				try {
					await api.family.deleteGroup(currentGroup.value.id)
					uni.showToast({ title: '已解散', icon: 'success' })
					currentGroup.value = null
					groupMembers.value = []
					familyFoods.value = []
					await loadGroupList()
				} catch (e) {
					console.error('解散群组失败', e)
					uni.showToast({ title: '解散失败', icon: 'none' })
				}
			}
		}
	})
}

// 退出群组
const handleQuitGroup = () => {
	uni.showModal({
		title: '确认退出',
		content: '确定要退出该家庭群组吗？',
		success: async (res) => {
			if (res.confirm) {
				try {
					await api.family.quitGroup(currentGroup.value.id)
					uni.showToast({ title: '已退出', icon: 'success' })
					currentGroup.value = null
					groupMembers.value = []
					familyFoods.value = []
					await loadGroupList()
				} catch (e) {
					console.error('退出群组失败', e)
					uni.showToast({ title: '退出失败', icon: 'none' })
				}
			}
		}
	})
}

// 邀请成员
const handleInviteMember = async () => {
	if (!inviteUserId.value) {
		uni.showToast({ title: '请输入用户ID', icon: 'none' })
		return
	}
	try {
		await api.family.inviteMember(currentGroup.value.id, { userId: parseInt(inviteUserId.value) })
		uni.showToast({ title: '邀请成功', icon: 'success' })
		closeInviteModal()
		inviteUserId.value = ''
		await loadGroupDetail(currentGroup.value.id)
	} catch (e) {
		console.error('邀请成员失败', e)
		uni.showToast({ title: '邀请失败', icon: 'none' })
	}
}

// 移除成员
const handleRemoveMember = (userId) => {
	uni.showModal({
		title: '确认移除',
		content: '确定要移除该成员吗？',
		success: async (res) => {
			if (res.confirm) {
				try {
					await api.family.removeMember(currentGroup.value.id, { userId })
					uni.showToast({ title: '已移除', icon: 'success' })
					await loadGroupDetail(currentGroup.value.id)
				} catch (e) {
					console.error('移除成员失败', e)
					uni.showToast({ title: '移除失败', icon: 'none' })
				}
			}
		}
	})
}

// 添加食材
const handleAddFood = async () => {
	if (!foodForm.foodId || !foodForm.quantity) {
		uni.showToast({ title: '请填写完整信息', icon: 'none' })
		return
	}
	try {
		await api.family.addFood(currentGroup.value.id, {
			foodId: parseInt(foodForm.foodId),
			quantity: parseFloat(foodForm.quantity),
			unit: foodForm.unit,
			purchaseDate: foodForm.purchaseDate,
			expiryDate: foodForm.expiryDate,
			storageMethod: foodForm.storageMethod
		})
		uni.showToast({ title: '添加成功', icon: 'success' })
		closeAddFoodModal()
		// 重置表单
		foodForm.foodId = ''
		foodForm.quantity = ''
		foodForm.purchaseDate = ''
		foodForm.expiryDate = ''
		await loadFamilyFoods(currentGroup.value.id)
	} catch (e) {
		console.error('添加食材失败', e)
		uni.showToast({ title: '添加失败', icon: 'none' })
	}
}

// 编辑食材
const handleEditFood = (food) => {
	// 可以扩展为弹窗编辑
	uni.showToast({ title: '编辑功能待完善', icon: 'none' })
}

// 删除食材
const handleDeleteFood = (foodId) => {
	uni.showModal({
		title: '确认删除',
		content: '确定要删除该食材吗？',
		success: async (res) => {
			if (res.confirm) {
				try {
					await api.family.deleteFood(foodId)
					uni.showToast({ title: '已删除', icon: 'success' })
					await loadFamilyFoods(currentGroup.value.id)
				} catch (e) {
					console.error('删除食材失败', e)
					uni.showToast({ title: '删除失败', icon: 'none' })
				}
			}
		}
	})
}

onMounted(() => {
	loadGroupList()
})

// 搜索食材
const searchFoods = async () => {
	if (!foodSearchKeyword.value.trim()) {
		uni.showToast({ title: '请输入搜索关键词', icon: 'none' })
		return
	}
	foodLoading.value = true
	try {
		const res = await api.food.getList({ 
			keyword: foodSearchKeyword.value,
			pageSize: 50
		})
		foodList.value = res || []
	} catch (e) {
		console.error('搜索食材失败', e)
		uni.showToast({ title: '搜索失败', icon: 'none' })
	} finally {
		foodLoading.value = false
	}
}

// 选择食材
const selectFood = (food) => {
	selectedFood.value = food
	foodForm.foodId = food.id
}

// 更换食材
const changeFood = () => {
	foodForm.foodId = ''
	selectedFood.value = null
}

// 单位选择变化
const onUnitChange = (e) => {
	foodForm.unit = unitOptions[e.detail.value]
}

// 储存方式选择变化
const onStorageChange = (e) => {
	foodForm.storageMethod = storageOptions[e.detail.value]
}

// 购买日期选择变化
const onPurchaseDateChange = (e) => {
	foodForm.purchaseDate = e.detail.value
}

// 过期日期选择变化
const onExpiryDateChange = (e) => {
	foodForm.expiryDate = e.detail.value
}

// 点击 tabBar 时刷新
uni.onTabItemTap?.((e) => {
	if (e.pagePath === 'pages/familyPage/familyPage') {
		loadGroupList()
	}
})
</script>

<style scoped lang="scss">
.family-container {
	min-height: 100vh;
	background: #f5f5f5;
	padding-bottom: 40rpx;
}

.header {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	padding: 60rpx 30rpx 80rpx;

	.header-title {
		font-size: 40rpx;
		font-weight: bold;
		color: #fff;
	}

	.header-desc {
		font-size: 26rpx;
		color: rgba(255, 255, 255, 0.8);
		margin-top: 12rpx;
	}
}

.loading-state {
	padding: 100rpx 0;
}

.empty-state {
	text-align: center;
	padding: 100rpx 60rpx;

	.empty-icon {
		font-size: 100rpx;
		margin-bottom: 30rpx;
	}

	.empty-text {
		font-size: 32rpx;
		color: #333;
		font-weight: 500;
		display: block;
	}

	.empty-desc {
		font-size: 26rpx;
		color: #999;
		display: block;
		margin-top: 16rpx;
	}

	.action-btns {
		margin-top: 60rpx;

		.create-btn {
			width: 300rpx;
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
}

.group-content {
	margin-top: -40rpx;
	padding: 0 30rpx;
}

.group-card {
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;
	margin-bottom: 30rpx;
	box-shadow: 0 8rpx 24rpx rgba(0, 0, 0, 0.06);

	.group-header {
		display: flex;
		justify-content: space-between;
		align-items: flex-start;
		margin-bottom: 30rpx;

		.group-info {
			.group-name {
				font-size: 36rpx;
				font-weight: bold;
				color: #333;
				display: block;
			}

			.group-creator {
				font-size: 24rpx;
				color: #999;
				margin-top: 8rpx;
				display: block;
			}
		}

		.group-actions {
			display: flex;
			gap: 20rpx;

			.action-btn {
				font-size: 24rpx;
				color: #667eea;
				padding: 8rpx 16rpx;

				&.delete {
					color: #FF6B6B;
				}

				&.quit {
					color: #999;
				}
			}
		}
	}

	.group-stats {
		display: flex;
		border-top: 1rpx solid #f0f0f0;
		padding-top: 24rpx;

		.stat-item {
			flex: 1;
			text-align: center;

			.stat-value {
				font-size: 40rpx;
				font-weight: bold;
				color: #667eea;
				display: block;
			}

			.stat-label {
				font-size: 24rpx;
				color: #999;
				margin-top: 8rpx;
				display: block;
			}
		}
	}
}

.section-card {
	background: #fff;
	border-radius: 24rpx;
	padding: 30rpx;
	margin-bottom: 30rpx;

	.section-header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		margin-bottom: 24rpx;

		.section-title {
			font-size: 32rpx;
			font-weight: 500;
			color: #333;
		}

		.add-btn {
			font-size: 26rpx;
			color: #667eea;
			padding: 8rpx 16rpx;
		}
	}
}

.member-list {
	.member-item {
		display: flex;
		align-items: center;
		padding: 20rpx 0;
		border-bottom: 1rpx solid #f0f0f0;

		&:last-child {
			border-bottom: none;
		}

		.member-avatar {
			width: 80rpx;
			height: 80rpx;
			border-radius: 50%;
			margin-right: 20rpx;
		}

		.member-info {
			flex: 1;

			.member-name {
				font-size: 28rpx;
				color: #333;
				display: block;
			}

			.member-role {
				font-size: 24rpx;
				color: #667eea;
				margin-top: 4rpx;
				display: block;
			}
		}

		.remove-btn {
			font-size: 24rpx;
			color: #FF6B6B;
			padding: 8rpx 16rpx;
		}
	}
}

.food-list {
	.food-item {
		display: flex;
		align-items: center;
		padding: 20rpx 0;
		border-bottom: 1rpx solid #f0f0f0;

		&:last-child {
			border-bottom: none;
		}

		&.expiring {
			background: rgba(255, 107, 107, 0.05);
			border-radius: 12rpx;
			padding: 20rpx;
			margin-bottom: 16rpx;
		}

		.food-image {
			width: 100rpx;
			height: 100rpx;
			border-radius: 16rpx;
			margin-right: 20rpx;
		}

		.food-info {
			flex: 1;

			.food-name {
				font-size: 28rpx;
				color: #333;
				font-weight: 500;
				display: block;
			}

			.food-quantity {
				font-size: 24rpx;
				color: #666;
				margin-top: 4rpx;
				display: block;
			}

			.food-expiry {
				font-size: 22rpx;
				color: #FF6B6B;
				margin-top: 4rpx;
				display: block;
			}
		}

		.food-actions {
			display: flex;
			gap: 16rpx;

			.edit-btn {
				font-size: 24rpx;
				color: #667eea;
				padding: 8rpx;
			}

			.delete-btn {
				font-size: 24rpx;
				color: #999;
				padding: 8rpx;
			}
		}
	}
}

.empty-food {
	text-align: center;
	padding: 60rpx 0;

	text {
		font-size: 26rpx;
		color: #999;
	}
}

// 弹窗样式
.modal-content {
	background: #fff;
	border-radius: 24rpx;
	padding: 40rpx;
	width: 600rpx;

	.modal-title {
		font-size: 32rpx;
		font-weight: bold;
		color: #333;
		text-align: center;
		margin-bottom: 30rpx;
	}

	.modal-input {
		width: 100%;
		height: 80rpx;
		background: #f5f5f5;
		border-radius: 12rpx;
		padding: 0 24rpx;
		font-size: 28rpx;
		margin-bottom: 20rpx;
	}

	.modal-textarea {
		width: 100%;
		height: 160rpx;
		background: #f5f5f5;
		border-radius: 12rpx;
		padding: 20rpx 24rpx;
		font-size: 28rpx;
		margin-bottom: 30rpx;
	}

	.modal-btns {
		display: flex;
		gap: 20rpx;

		.cancel-btn {
			flex: 1;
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

		.confirm-btn {
			flex: 1;
			height: 80rpx;
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
			color: #fff;
			border: none;
			border-radius: 40rpx;
			font-size: 28rpx;
			font-weight: bold;

			&::after {
				border: none;
			}
		}
	}
}

// 食材选择弹窗样式
.food-modal-content {
	background: #fff;
	border-radius: 24rpx 24rpx 0 0;
	padding: 30rpx;
	max-height: 80vh;
	display: flex;
	flex-direction: column;

	.food-modal-header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		margin-bottom: 30rpx;

		.food-modal-title {
			font-size: 32rpx;
			font-weight: bold;
			color: #333;
		}

		.food-modal-close {
			font-size: 36rpx;
			color: #999;
			padding: 10rpx;
		}
	}

	.food-select-section {
		flex: 1;
		display: flex;
		flex-direction: column;
		min-height: 500rpx;

		.food-search-box {
			display: flex;
			gap: 16rpx;
			margin-bottom: 20rpx;

			.food-search-input {
				flex: 1;
				height: 80rpx;
				background: #f5f5f5;
				border-radius: 40rpx;
				padding: 0 30rpx;
				font-size: 28rpx;
			}

			.food-search-btn {
				width: 120rpx;
				height: 80rpx;
				background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
				color: #fff;
				border-radius: 40rpx;
				font-size: 28rpx;
				display: flex;
				align-items: center;
				justify-content: center;
			}
		}

		.food-loading {
			display: flex;
			flex-direction: column;
			align-items: center;
			padding: 100rpx 0;

			.loading-spinner {
				position: relative;
				width: 80rpx;
				height: 80rpx;

				.spinner-ring {
					position: absolute;
					width: 100%;
					height: 100%;
					border: 4rpx solid transparent;
					border-top-color: #667eea;
					border-radius: 50%;
					animation: spin 1.5s linear infinite;

					&:nth-child(2) {
						width: 70%;
						height: 70%;
						top: 15%;
						left: 15%;
						border-top-color: #764ba2;
						animation-duration: 1s;
					}
				}

				@keyframes spin {
					0% { transform: rotate(0deg); }
					100% { transform: rotate(360deg); }
				}
			}

			.loading-text {
				font-size: 26rpx;
				color: #999;
				margin-top: 20rpx;
			}
		}

		.food-select-list {
			flex: 1;
			max-height: 600rpx;

			.food-select-item {
				display: flex;
				align-items: center;
				padding: 20rpx;
				background: #f8f9ff;
				border-radius: 16rpx;
				margin-bottom: 16rpx;

				&:active {
					opacity: 0.8;
				}

				.food-select-image {
					width: 100rpx;
					height: 100rpx;
					border-radius: 16rpx;
					margin-right: 20rpx;
				}

				.food-select-info {
					flex: 1;

					.food-select-name {
						font-size: 30rpx;
						color: #333;
						font-weight: 500;
						display: block;
					}

					.food-select-calories {
						font-size: 24rpx;
						color: #999;
						margin-top: 8rpx;
						display: block;
					}
				}

				.food-select-arrow {
					font-size: 32rpx;
					color: #667eea;
				}
			}
		}

		.food-empty {
			text-align: center;
			padding: 100rpx 0;

			.food-empty-text {
				font-size: 28rpx;
				color: #999;
			}
		}
	}

	.food-detail-section {
		.selected-food-info {
			display: flex;
			align-items: center;
			padding: 24rpx;
			background: #f8f9ff;
			border-radius: 16rpx;
			margin-bottom: 30rpx;

			.selected-food-image {
				width: 120rpx;
				height: 120rpx;
				border-radius: 16rpx;
				margin-right: 24rpx;
			}

			.selected-food-text {
				flex: 1;

				.selected-food-name {
					font-size: 32rpx;
					color: #333;
					font-weight: 500;
					display: block;
				}

				.selected-food-calories {
					font-size: 26rpx;
					color: #667eea;
					margin-top: 8rpx;
					display: block;
				}
			}

			.change-food-btn {
				font-size: 26rpx;
				color: #667eea;
				padding: 12rpx 24rpx;
			}
		}

		.food-form {
			.form-row {
				display: flex;
				gap: 20rpx;
				margin-bottom: 20rpx;

				.form-item {
					flex: 1;

					&.full-width {
						width: 100%;
					}

					.form-label {
						font-size: 26rpx;
						color: #666;
						margin-bottom: 12rpx;
						display: block;
					}

					.form-input {
						width: 100%;
						height: 80rpx;
						background: #f5f5f5;
						border-radius: 12rpx;
						padding: 0 24rpx;
						font-size: 28rpx;
					}

					.form-picker {
						width: 100%;
						height: 80rpx;
						background: #f5f5f5;
						border-radius: 12rpx;
						padding: 0 24rpx;
						display: flex;
						align-items: center;

						.picker-value {
							font-size: 28rpx;
							color: #333;
						}
					}
				}
			}
		}

		.food-modal-btns {
			display: flex;
			gap: 20rpx;
			margin-top: 40rpx;

			.cancel-btn {
				flex: 1;
				height: 90rpx;
				background: #f5f5f5;
				color: #666;
				border: none;
				border-radius: 45rpx;
				font-size: 30rpx;

				&::after {
					border: none;
				}
			}

			.confirm-btn {
				flex: 1;
				height: 90rpx;
				background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
				color: #fff;
				border: none;
				border-radius: 45rpx;
				font-size: 30rpx;
				font-weight: bold;

				&::after {
					border: none;
				}
			}
		}
	}
}
</style>
