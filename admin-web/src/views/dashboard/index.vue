<template>
  <div class="dashboard">
    <el-row :gutter="20">
      <el-col :span="6" v-for="item in statistics" :key="item.title">
        <el-card class="stat-card">
          <div class="stat-item">
            <div class="stat-icon" :style="{ backgroundColor: item.color }">
              <el-icon :size="24" color="#fff">
                <component :is="item.icon" />
              </el-icon>
            </div>
            <div class="stat-info">
              <p class="stat-title">{{ item.title }}</p>
              <p class="stat-value">{{ item.value }}</p>
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="20" style="margin-top: 20px;">
      <el-col :span="12">
        <el-card>
          <template #header>
            <span>用户增长趋势</span>
          </template>
          <div ref="userChart" style="height: 300px;"></div>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card>
          <template #header>
            <span>菜谱分类分布</span>
          </template>
          <div ref="recipeChart" style="height: 300px;"></div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="20" style="margin-top: 20px;">
      <el-col :span="12">
        <el-card>
          <template #header>
            <span>最新反馈</span>
          </template>
          <el-table :data="latestFeedback" style="width: 100%">
            <el-table-column prop="content" label="内容" show-overflow-tooltip />
            <el-table-column prop="feedbackType" label="类型" width="100">
              <template #default="{ row }">
                <el-tag :type="getFeedbackTypeType(row.feedbackType)">
                  {{ getFeedbackTypeText(row.feedbackType) }}
                </el-tag>
              </template>
            </el-table-column>
            <el-table-column prop="status" label="状态" width="100">
              <template #default="{ row }">
                <el-tag :type="row.status === 0 ? 'danger' : 'success'">
                  {{ row.status === 0 ? '未处理' : '已处理' }}
                </el-tag>
              </template>
            </el-table-column>
            <el-table-column prop="createdTime" label="时间" width="180" />
          </el-table>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card>
          <template #header>
            <span>热门菜谱</span>
          </template>
          <el-table :data="popularRecipes" style="width: 100%">
            <el-table-column prop="name" label="菜谱名称" />
            <el-table-column prop="views" label="浏览量" width="100" />
            <el-table-column prop="likes" label="点赞数" width="100" />
          </el-table>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import * as echarts from 'echarts'

const statistics = ref([
  { title: '总用户数', value: 1234, icon: 'User', color: '#409EFF' },
  { title: '菜谱总数', value: 567, icon: 'Food', color: '#67C23A' },
  { title: '食材总数', value: 890, icon: 'Grape', color: '#E6A23C' },
  { title: '待处理反馈', value: 12, icon: 'ChatDotRound', color: '#F56C6C' }
])

const latestFeedback = ref([])
const popularRecipes = ref([])

const userChart = ref(null)
const recipeChart = ref(null)

const getFeedbackTypeType = (type) => {
  const types = { 1: 'success', 2: 'warning', 3: 'danger', 4: 'info' }
  return types[type] || 'info'
}

const getFeedbackTypeText = (type) => {
  const texts = { 1: '建议', 2: 'Bug', 3: '投诉', 4: '其他' }
  return texts[type] || '其他'
}

onMounted(() => {
  // 初始化用户增长图表
  const userChartInstance = echarts.init(userChart.value)
  userChartInstance.setOption({
    xAxis: {
      type: 'category',
      data: ['1月', '2月', '3月', '4月', '5月', '6月']
    },
    yAxis: { type: 'value' },
    series: [{
      data: [120, 200, 150, 80, 70, 110],
      type: 'line',
      smooth: true
    }]
  })

  // 初始化菜谱分类图表
  const recipeChartInstance = echarts.init(recipeChart.value)
  recipeChartInstance.setOption({
    tooltip: { trigger: 'item' },
    series: [{
      type: 'pie',
      radius: '50%',
      data: [
        { value: 1048, name: '蔬菜类' },
        { value: 735, name: '肉类' },
        { value: 580, name: '水产类' },
        { value: 484, name: '蛋奶类' },
        { value: 300, name: '其他' }
      ]
    }]
  })
})
</script>

<style scoped>
.stat-card {
  .stat-item {
    display: flex;
    align-items: center;
  }
  
  .stat-icon {
    width: 60px;
    height: 60px;
    border-radius: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-right: 15px;
  }
  
  .stat-info {
    .stat-title {
      color: #999;
      font-size: 14px;
      margin: 0 0 5px;
    }
    
    .stat-value {
      color: #333;
      font-size: 24px;
      font-weight: bold;
      margin: 0;
    }
  }
}
</style>
