<template>
  <div class="feedback-page">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>用户反馈管理</span>
        </div>
      </template>

      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item label="反馈类型">
          <el-select v-model="searchForm.feedbackType" placeholder="请选择" clearable>
            <el-option label="建议" :value="1" />
            <el-option label="Bug" :value="2" />
            <el-option label="投诉" :value="3" />
            <el-option label="其他" :value="4" />
          </el-select>
        </el-form-item>
        <el-form-item label="处理状态">
          <el-select v-model="searchForm.status" placeholder="请选择" clearable>
            <el-option label="未处理" :value="0" />
            <el-option label="已处理" :value="1" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleSearch">查询</el-button>
          <el-button @click="resetSearch">重置</el-button>
        </el-form-item>
      </el-form>

      <el-table :data="feedbackList" v-loading="loading" border>
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="content" label="反馈内容" show-overflow-tooltip min-width="200" />
        <el-table-column prop="feedbackType" label="类型" width="100">
          <template #default="{ row }">
            <el-tag :type="getFeedbackTypeType(row.feedbackType)">
              {{ getFeedbackTypeText(row.feedbackType) }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="contactInfo" label="联系方式" width="150" />
        <el-table-column prop="status" label="状态" width="100">
          <template #default="{ row }">
            <el-tag :type="row.status === 0 ? 'danger' : 'success'">
              {{ row.status === 0 ? '未处理' : '已处理' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="reply" label="回复内容" show-overflow-tooltip min-width="150" />
        <el-table-column prop="createdTime" label="提交时间" width="180" />
        <el-table-column label="操作" width="200" fixed="right">
          <template #default="{ row }">
            <el-button type="primary" size="small" @click="handleReply(row)">回复</el-button>
            <el-button
              :type="row.status === 0 ? 'success' : 'warning'"
              size="small"
              @click="handleToggleStatus(row)"
            >
              {{ row.status === 0 ? '标记处理' : '标记未处理' }}
            </el-button>
            <el-button type="danger" size="small" @click="handleDelete(row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        v-model:current-page="page.current"
        v-model:page-size="page.size"
        :total="page.total"
        :page-sizes="[10, 20, 50]"
        layout="total, sizes, prev, pager, next"
        @size-change="handleSizeChange"
        @current-change="handleCurrentChange"
        style="margin-top: 20px;"
      />
    </el-card>

    <!-- 回复对话框 -->
    <el-dialog v-model="dialogVisible" title="回复反馈" width="500px">
      <el-form :model="replyForm" label-width="80px">
        <el-form-item label="反馈内容">
          <el-input v-model="currentFeedback.content" type="textarea" :rows="3" disabled />
        </el-form-item>
        <el-form-item label="回复内容">
          <el-input v-model="replyForm.reply" type="textarea" :rows="4" placeholder="请输入回复内容" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submitReply">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { getFeedbackList, replyFeedback, updateFeedbackStatus, deleteFeedback } from '@/api/feedback'

const loading = ref(false)
const feedbackList = ref([])
const dialogVisible = ref(false)
const currentFeedback = ref({})

const searchForm = reactive({
  feedbackType: null,
  status: null
})

const page = reactive({
  current: 1,
  size: 10,
  total: 0
})

const replyForm = reactive({
  reply: ''
})

const getFeedbackTypeType = (type) => {
  const types = { 1: 'success', 2: 'warning', 3: 'danger', 4: 'info' }
  return types[type] || 'info'
}

const getFeedbackTypeText = (type) => {
  const texts = { 1: '建议', 2: 'Bug', 3: '投诉', 4: '其他' }
  return texts[type] || '其他'
}

const fetchFeedbackList = async () => {
  loading.value = true
  try {
    const params = {
      pageNum: page.current,
      pageSize: page.size,
      feedbackType: searchForm.feedbackType || undefined,
      status: searchForm.status !== null ? searchForm.status : undefined
    }
    const res = await getFeedbackList(params)
    if (res.code === 200) {
      feedbackList.value = res.data.list || []
      page.total = res.data.total || 0
    } else {
      ElMessage.error(res.message || '获取数据失败')
    }
  } catch (error) {
    ElMessage.error('获取数据失败：' + error.message)
  } finally {
    loading.value = false
  }
}

const handleSearch = () => {
  page.current = 1
  fetchFeedbackList()
}

const resetSearch = () => {
  searchForm.feedbackType = null
  searchForm.status = null
  handleSearch()
}

const handleReply = (row) => {
  currentFeedback.value = row
  replyForm.reply = row.reply || ''
  dialogVisible.value = true
}

const submitReply = async () => {
  try {
    const res = await replyFeedback(currentFeedback.value.id, { reply: replyForm.reply })
    if (res.code === 200) {
      ElMessage.success('回复成功')
      dialogVisible.value = false
      fetchFeedbackList()
    } else {
      ElMessage.error(res.message || '回复失败')
    }
  } catch (error) {
    ElMessage.error('回复失败：' + error.message)
  }
}

const handleToggleStatus = async (row) => {
  const newStatus = row.status === 0 ? 1 : 0
  try {
    const res = await updateFeedbackStatus(row.id, { status: newStatus })
    if (res.code === 200) {
      ElMessage.success(newStatus === 1 ? '已标记为已处理' : '已标记为未处理')
      fetchFeedbackList()
    } else {
      ElMessage.error(res.message || '操作失败')
    }
  } catch (error) {
    ElMessage.error('操作失败：' + error.message)
  }
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确定要删除这条反馈吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      const res = await deleteFeedback(row.id)
      if (res.code === 200) {
        ElMessage.success('删除成功')
        fetchFeedbackList()
      } else {
        ElMessage.error(res.message || '删除失败')
      }
    } catch (error) {
      ElMessage.error('删除失败：' + error.message)
    }
  })
}

const handleSizeChange = (val) => {
  page.size = val
  fetchFeedbackList()
}

const handleCurrentChange = (val) => {
  page.current = val
  fetchFeedbackList()
}

onMounted(() => {
  fetchFeedbackList()
})
</script>

<style scoped>
.search-form {
  margin-bottom: 20px;
}
</style>
