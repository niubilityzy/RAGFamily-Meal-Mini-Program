<template>
  <view class="report-container">
    <view class="header">
      <view class="header-title">健康报告</view>
      <view class="header-desc">基于您的饮食数据生成的分析报告</view>
    </view>

    <view class="report-tabs">
      <view class="tab-item" :class="{ active: activeTab === 'weekly' }" @click="switchTab('weekly')">
        <text>周报</text>
      </view>
      <view class="tab-item" :class="{ active: activeTab === 'monthly' }" @click="switchTab('monthly')">
        <text>月报</text>
      </view>
    </view>

    <!-- 加载状态 -->
    <view class="loading-section" v-if="loading">
      <view class="ai-loading-spinner">
        <view class="spinner-ring"></view>
        <view class="spinner-ring"></view>
        <view class="spinner-ring"></view>
      </view>
      <view class="loading-text">AI正在生成健康报告</view>
      <view class="loading-hint">请稍候，这可能需要几秒钟...</view>
      <view class="loading-progress">
        <view class="progress-bar">
          <view class="progress-fill" :style="{ width: loadingProgress + '%' }"></view>
        </view>
        <view class="progress-text">{{ loadingProgress }}%</view>
      </view>
    </view>

    <view class="report-content" v-else-if="activeTab === 'weekly'">
      <view class="report-card" v-if="weeklyReport">
        <view class="report-header">
          <view class="report-title-row">
            <text class="report-title">{{ weeklyReport.reportType || '本周健康报告' }}</text>
            <view class="health-score" v-if="weeklyReport.healthScore">
              <text class="score-value">{{ weeklyReport.healthScore }}</text>
              <text class="score-label">健康分</text>
            </view>
          </view>
          <text class="report-date">{{ formatDateRange(weeklyReport.startDate, weeklyReport.endDate) }}</text>
        </view>
        
        <!-- 统计数据 -->
        <view class="stats-grid" v-if="weeklyReport.statistics">
          <view class="stat-item">
            <text class="stat-value">{{ weeklyReport.statistics.avgCalories || 0 }}</text>
            <text class="stat-label">日均热量(kcal)</text>
          </view>
          <view class="stat-item">
            <text class="stat-value">{{ weeklyReport.statistics.avgProtein || 0 }}</text>
            <text class="stat-label">日均蛋白质(g)</text>
          </view>
          <view class="stat-item">
            <text class="stat-value">{{ weeklyReport.statistics.avgCarbs || 0 }}</text>
            <text class="stat-label">日均碳水(g)</text>
          </view>
          <view class="stat-item">
            <text class="stat-value">{{ weeklyReport.statistics.avgFat || 0 }}</text>
            <text class="stat-label">日均脂肪(g)</text>
          </view>
          <view class="stat-item">
            <text class="stat-value">{{ weeklyReport.statistics.recordDays || 0 }}</text>
            <text class="stat-label">记录天数</text>
          </view>
        </view>

        <!-- AI生成的Markdown报告 -->
        <view class="markdown-report" v-if="weeklyReport.generatedReport">
          <text class="markdown-text">{{ weeklyReport.generatedReport }}</text>
        </view>
      </view>
      <view class="empty-state" v-else>
        <text class="empty-text">暂无周报数据</text>
        <text class="empty-hint">坚持记录饮食，生成您的专属报告</text>
      </view>
    </view>

    <view class="report-content" v-else-if="activeTab === 'monthly'">
      <view class="report-card" v-if="monthlyReport">
        <view class="report-header">
          <view class="report-title-row">
            <text class="report-title">{{ monthlyReport.reportType || '本月健康报告' }}</text>
            <view class="health-score" v-if="monthlyReport.healthScore">
              <text class="score-value">{{ monthlyReport.healthScore }}</text>
              <text class="score-label">健康分</text>
            </view>
          </view>
          <text class="report-date">{{ formatDateRange(monthlyReport.startDate, monthlyReport.endDate) }}</text>
        </view>
        
        <!-- 统计数据 -->
        <view class="stats-grid" v-if="monthlyReport.statistics">
          <view class="stat-item">
            <text class="stat-value">{{ monthlyReport.statistics.avgCalories || 0 }}</text>
            <text class="stat-label">日均热量(kcal)</text>
          </view>
          <view class="stat-item">
            <text class="stat-value">{{ monthlyReport.statistics.avgProtein || 0 }}</text>
            <text class="stat-label">日均蛋白质(g)</text>
          </view>
          <view class="stat-item">
            <text class="stat-value">{{ monthlyReport.statistics.avgCarbs || 0 }}</text>
            <text class="stat-label">日均碳水(g)</text>
          </view>
          <view class="stat-item">
            <text class="stat-value">{{ monthlyReport.statistics.avgFat || 0 }}</text>
            <text class="stat-label">日均脂肪(g)</text>
          </view>
          <view class="stat-item">
            <text class="stat-value">{{ monthlyReport.statistics.recordDays || 0 }}</text>
            <text class="stat-label">记录天数</text>
          </view>
        </view>

        <!-- AI生成的Markdown报告 -->
        <view class="markdown-report" v-if="monthlyReport.generatedReport">
          <text class="markdown-text">{{ monthlyReport.generatedReport }}</text>
        </view>
      </view>
      <view class="empty-state" v-else>
        <text class="empty-text">暂无月报数据</text>
        <text class="empty-hint">坚持记录饮食，生成您的专属报告</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import api from '@/api/index.js'

const activeTab = ref('weekly')
const weeklyReport = ref(null)
const monthlyReport = ref(null)
const loading = ref(false)
const loadingProgress = ref(0)
let loadingTimer = null

// 启动加载进度动画
const startLoadingProgress = () => {
  loadingProgress.value = 10
  loadingTimer = setInterval(() => {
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
  if (loadingTimer) {
    clearInterval(loadingTimer)
    loadingTimer = null
  }
  loadingProgress.value = 100
  setTimeout(() => {
    loadingProgress.value = 0
  }, 300)
}

const loadWeeklyReport = async () => {
  loading.value = true
  startLoadingProgress()
  try {
    const res = await api.rag.getWeeklyReport()
    weeklyReport.value = res
  } catch (e) {
    console.error('获取周报失败', e)
  } finally {
    stopLoadingProgress()
    loading.value = false
  }
}

const loadMonthlyReport = async () => {
  loading.value = true
  startLoadingProgress()
  try {
    const res = await api.rag.getMonthlyReport()
    monthlyReport.value = res
  } catch (e) {
    console.error('获取月报失败', e)
  } finally {
    stopLoadingProgress()
    loading.value = false
  }
}

// 切换标签页
const switchTab = (tab) => {
  activeTab.value = tab
  if (tab === 'weekly' && !weeklyReport.value) {
    loadWeeklyReport()
  } else if (tab === 'monthly' && !monthlyReport.value) {
    loadMonthlyReport()
  }
}

// 格式化日期范围
const formatDateRange = (startDate, endDate) => {
  if (!startDate || !endDate) return ''
  const start = new Date(startDate)
  const end = new Date(endDate)
  const format = (date) => {
    return `${date.getMonth() + 1}月${date.getDate()}日`
  }
  return `${format(start)} - ${format(end)}`
}

onMounted(() => {
  loadWeeklyReport()
})
</script>

<style scoped lang="scss">
.report-container {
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

.report-tabs {
  display: flex;
  background: #fff;
  margin: -30rpx 30rpx 30rpx;
  border-radius: 16rpx;
  padding: 10rpx;
  box-shadow: 0 4rpx 16rpx rgba(0, 0, 0, 0.06);

  .tab-item {
    flex: 1;
    text-align: center;
    padding: 20rpx 0;
    font-size: 28rpx;
    color: #666;
    border-radius: 12rpx;

    &.active {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: #fff;
      font-weight: 500;
    }
  }
}

.report-content {
  padding: 0 30rpx;
}

.report-card {
  background: #fff;
  border-radius: 24rpx;
  padding: 30rpx;

  .report-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 24rpx;
    padding-bottom: 24rpx;
    border-bottom: 1rpx solid #f0f0f0;

    .report-title {
      font-size: 32rpx;
      font-weight: bold;
      color: #333;
    }

    .report-date {
      font-size: 24rpx;
      color: #999;
    }
  }
}

.summary-text {
  font-size: 28rpx;
  color: #666;
  line-height: 1.8;
  margin-bottom: 30rpx;
}

.stats-grid {
  display: flex;
  gap: 20rpx;
  margin-bottom: 30rpx;

  .stat-item {
    flex: 1;
    background: #f8f9ff;
    border-radius: 16rpx;
    padding: 24rpx;
    text-align: center;

    .stat-value {
      font-size: 36rpx;
      font-weight: bold;
      color: #667eea;
      display: block;
    }

    .stat-label {
      font-size: 22rpx;
      color: #999;
      margin-top: 8rpx;
      display: block;
    }
  }
}

.suggestions {
  background: #f8f9ff;
  border-radius: 16rpx;
  padding: 24rpx;

  .suggestion-title {
    font-size: 28rpx;
    font-weight: 500;
    color: #333;
    margin-bottom: 16rpx;
  }

  .suggestion-list {
    .suggestion-item {
      font-size: 26rpx;
      color: #666;
      line-height: 1.8;
      display: block;
      margin-bottom: 12rpx;
    }
  }
}

.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 100rpx 60rpx;
  background: #fff;
  border-radius: 24rpx;

  .empty-text {
    font-size: 32rpx;
    color: #333;
    margin-bottom: 16rpx;
  }

  .empty-hint {
    font-size: 26rpx;
    color: #999;
    text-align: center;
  }
}

// 加载状态样式
.loading-section {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 100rpx 60rpx;
  background: #fff;
  border-radius: 24rpx;
  margin: 0 30rpx;

  .ai-loading-spinner {
    position: relative;
    width: 120rpx;
    height: 120rpx;

    .spinner-ring {
      position: absolute;
      width: 100%;
      height: 100%;
      border: 6rpx solid transparent;
      border-top-color: #667eea;
      border-radius: 50%;
      animation: spin 1.5s linear infinite;

      &:nth-child(2) {
        width: 80%;
        height: 80%;
        top: 10%;
        left: 10%;
        border-top-color: #764ba2;
        animation-duration: 1s;
      }

      &:nth-child(3) {
        width: 60%;
        height: 60%;
        top: 20%;
        left: 20%;
        border-top-color: #667eea;
        animation-duration: 0.75s;
      }
    }

    @keyframes spin {
      0% { transform: rotate(0deg); }
      100% { transform: rotate(360deg); }
    }
  }

  .loading-text {
    font-size: 32rpx;
    font-weight: 500;
    color: #333;
    margin-top: 40rpx;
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

// 报告头部样式
.report-header {
  .report-title-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 16rpx;

    .report-title {
      font-size: 32rpx;
      font-weight: bold;
      color: #333;
    }

    .health-score {
      display: flex;
      flex-direction: column;
      align-items: center;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      border-radius: 16rpx;
      padding: 12rpx 24rpx;

      .score-value {
        font-size: 36rpx;
        font-weight: bold;
        color: #fff;
      }

      .score-label {
        font-size: 20rpx;
        color: rgba(255, 255, 255, 0.9);
        margin-top: 4rpx;
      }
    }
  }
}

// Markdown报告样式
.markdown-report {
  margin-top: 30rpx;
  padding-top: 30rpx;
  border-top: 2rpx solid #f0f0f0;

  .markdown-text {
    font-size: 28rpx;
    color: #333;
    line-height: 1.8;
    white-space: pre-wrap;
    word-wrap: break-word;
  }
}
</style>
