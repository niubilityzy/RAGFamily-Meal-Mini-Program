<template>
  <view class="feedback-container">
    <view class="header">
      <view class="header-title">意见反馈</view>
      <view class="header-desc">您的建议是我们改进的动力</view>
    </view>

    <view class="form-section">
      <view class="form-item">
        <view class="form-label">反馈类型</view>
        <view class="type-grid">
          <view
            class="type-item"
            v-for="type in feedbackTypes"
            :key="type.value"
            :class="{ active: formData.feedbackType === type.value }"
            @click="formData.feedbackType = type.value"
          >
            <text class="type-icon">{{ type.icon }}</text>
            <text class="type-name">{{ type.label }}</text>
          </view>
        </view>
      </view>

      <view class="form-item">
        <view class="form-label">反馈内容</view>
        <textarea
          class="content-input"
          v-model="formData.content"
          placeholder="请详细描述您的问题或建议..."
          maxlength="500"
        />
        <text class="char-count">{{ formData.content.length }}/500</text>
      </view>

      <view class="form-item">
        <view class="form-label">联系方式（可选）</view>
        <input
          class="contact-input"
          v-model="formData.contactInfo"
          placeholder="手机号或邮箱，方便我们联系您"
        />
      </view>

      <button class="submit-btn" :loading="loading" @click="handleSubmit">
        提交反馈
      </button>
    </view>
  </view>
</template>

<script setup>
import { reactive, ref } from 'vue'
import api from '@/api/index.js'

const loading = ref(false)

const feedbackTypes = [
  { value: 1, label: '功能建议', icon: '💡' },
  { value: 2, label: 'Bug反馈', icon: '🐛' },
  { value: 3, label: '投诉', icon: '📢' },
  { value: 4, label: '其他', icon: '📝' }
]

const formData = reactive({
  feedbackType: 1,
  content: '',
  contactInfo: ''
})

const handleSubmit = async () => {
  if (!formData.content.trim()) {
    uni.showToast({
      title: '请输入反馈内容',
      icon: 'none'
    })
    return
  }

  loading.value = true
  try {
    await api.feedback.submit(formData)
    uni.showToast({
      title: '提交成功，感谢您的反馈',
      icon: 'success'
    })
    // 重置表单
    formData.content = ''
    formData.contactInfo = ''
    setTimeout(() => {
      uni.navigateBack()
    }, 1500)
  } catch (e) {
    console.error('提交失败', e)
  } finally {
    loading.value = false
  }
}
</script>

<style scoped lang="scss">
.feedback-container {
  min-height: 100vh;
  background: #f5f5f5;
  padding-bottom: 40rpx;
}

.header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  padding: 40rpx 30rpx 60rpx;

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

.form-section {
  margin: -30rpx 30rpx 30rpx;
  background: #fff;
  border-radius: 24rpx;
  padding: 30rpx;
  box-shadow: 0 8rpx 24rpx rgba(0, 0, 0, 0.06);
}

.form-item {
  margin-bottom: 30rpx;

  .form-label {
    font-size: 28rpx;
    font-weight: 500;
    color: #333;
    margin-bottom: 16rpx;
    display: block;
  }
}

.type-grid {
  display: flex;
  flex-wrap: wrap;
  gap: 16rpx;

  .type-item {
    flex: 1;
    min-width: calc(25% - 12rpx);
    background: #f5f5f5;
    border-radius: 16rpx;
    padding: 24rpx 16rpx;
    display: flex;
    flex-direction: column;
    align-items: center;

    .type-icon {
      font-size: 40rpx;
      margin-bottom: 8rpx;
    }

    .type-name {
      font-size: 24rpx;
      color: #666;
    }

    &.active {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);

      .type-name {
        color: #fff;
      }
    }
  }
}

.content-input {
  width: 100%;
  min-height: 240rpx;
  background: #f5f5f5;
  border-radius: 16rpx;
  padding: 20rpx;
  font-size: 28rpx;
  box-sizing: border-box;
}

.char-count {
  font-size: 24rpx;
  color: #999;
  text-align: right;
  display: block;
  margin-top: 12rpx;
}

.contact-input {
  width: 100%;
  height: 90rpx;
  background: #f5f5f5;
  border-radius: 16rpx;
  padding: 0 20rpx;
  font-size: 28rpx;
  box-sizing: border-box;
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
  margin-top: 20rpx;

  &::after {
    border: none;
  }
}
</style>
