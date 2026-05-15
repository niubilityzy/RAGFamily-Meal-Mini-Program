<template>
  <div class="user-page">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>用户管理</span>
        </div>
      </template>

      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item label="用户名">
          <el-input v-model="searchForm.username" placeholder="请输入用户名" clearable />
        </el-form-item>
        <el-form-item label="手机号">
          <el-input v-model="searchForm.phone" placeholder="请输入手机号" clearable />
        </el-form-item>
        <el-form-item label="状态">
          <el-select v-model="searchForm.status" placeholder="请选择" clearable>
            <el-option label="正常" :value="1" />
            <el-option label="禁用" :value="0" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleSearch">查询</el-button>
          <el-button @click="resetSearch">重置</el-button>
        </el-form-item>
      </el-form>

      <el-table :data="userList" v-loading="loading" border>
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="username" label="用户名" min-width="120" />
        <el-table-column prop="nickname" label="昵称" min-width="120" />
        <el-table-column prop="email" label="邮箱" min-width="180" />
        <el-table-column prop="phone" label="手机号" width="120" />
        <el-table-column prop="gender" label="性别" width="80">
          <template #default="{ row }">
            {{ row.gender === 1 ? '男' : row.gender === 2 ? '女' : '未知' }}
          </template>
        </el-table-column>
        <el-table-column prop="age" label="年龄" width="80" />
        <el-table-column prop="healthGoal" label="健康目标" width="100">
          <template #default="{ row }">
            <el-tag :type="getGoalType(row.healthGoal)">
              {{ getGoalText(row.healthGoal) }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="status" label="状态" width="80">
          <template #default="{ row }">
            <el-tag :type="row.status === 1 ? 'success' : 'danger'">
              {{ row.status === 1 ? '正常' : '禁用' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="createdTime" label="注册时间" width="180" />
        <el-table-column label="操作" width="150" fixed="right">
          <template #default="{ row }">
            <el-button type="primary" size="small" @click="handleView(row)">查看</el-button>
            <el-button
              :type="row.status === 1 ? 'danger' : 'success'"
              size="small"
              @click="handleToggleStatus(row)"
            >
              {{ row.status === 1 ? '禁用' : '启用' }}
            </el-button>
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

    <!-- 用户详情对话框 -->
    <el-dialog v-model="dialogVisible" title="用户详情" width="600px">
      <el-descriptions :column="2" border>
        <el-descriptions-item label="用户名">{{ currentUser.username }}</el-descriptions-item>
        <el-descriptions-item label="昵称">{{ currentUser.nickname }}</el-descriptions-item>
        <el-descriptions-item label="邮箱">{{ currentUser.email }}</el-descriptions-item>
        <el-descriptions-item label="手机号">{{ currentUser.phone }}</el-descriptions-item>
        <el-descriptions-item label="性别">
          {{ currentUser.gender === 1 ? '男' : currentUser.gender === 2 ? '女' : '未知' }}
        </el-descriptions-item>
        <el-descriptions-item label="年龄">{{ currentUser.age }}</el-descriptions-item>
        <el-descriptions-item label="身高">{{ currentUser.height }} cm</el-descriptions-item>
        <el-descriptions-item label="体重">{{ currentUser.weight }} kg</el-descriptions-item>
        <el-descriptions-item label="健康目标">
          {{ getGoalText(currentUser.healthGoal) }}
        </el-descriptions-item>
        <el-descriptions-item label="活动等级">
          {{ getActivityText(currentUser.activityLevel) }}
        </el-descriptions-item>
        <el-descriptions-item label="注册时间" :span="2">{{ currentUser.createdTime }}</el-descriptions-item>
      </el-descriptions>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { getUserList, updateUserStatus } from '@/api/user'

const loading = ref(false)
const userList = ref([])
const dialogVisible = ref(false)
const currentUser = ref({})

const searchForm = reactive({
  username: '',
  phone: '',
  status: null
})

const page = reactive({
  current: 1,
  size: 10,
  total: 0
})

const getGoalType = (goal) => {
  const types = { 1: 'success', 2: 'warning', 3: 'info' }
  return types[goal] || 'info'
}

const getGoalText = (goal) => {
  const texts = { 1: '减脂', 2: '增重', 3: '维持' }
  return texts[goal] || '未知'
}

const getActivityText = (level) => {
  const texts = { 1: '久坐', 2: '轻度活动', 3: '中度活动', 4: '高度活动', 5: '极高活动' }
  return texts[level] || '未知'
}

const fetchUserList = async () => {
  loading.value = true
  try {
    const params = {
      pageNum: page.current,
      pageSize: page.size,
      username: searchForm.username || undefined,
      phone: searchForm.phone || undefined,
      status: searchForm.status !== null ? searchForm.status : undefined
    }
    const res = await getUserList(params)
    if (res.code === 200) {
      userList.value = res.data.list || []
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
  fetchUserList()
}

const resetSearch = () => {
  searchForm.username = ''
  searchForm.phone = ''
  searchForm.status = null
  handleSearch()
}

const handleView = (row) => {
  currentUser.value = row
  dialogVisible.value = true
}

const handleToggleStatus = async (row) => {
  const newStatus = row.status === 1 ? 0 : 1
  try {
    const res = await updateUserStatus(row.id, { status: newStatus })
    if (res.code === 200) {
      ElMessage.success(newStatus === 1 ? '已启用' : '已禁用')
      fetchUserList()
    } else {
      ElMessage.error(res.message || '操作失败')
    }
  } catch (error) {
    ElMessage.error('操作失败：' + error.message)
  }
}

const handleSizeChange = (val) => {
  page.size = val
  fetchUserList()
}

const handleCurrentChange = (val) => {
  page.current = val
  fetchUserList()
}

onMounted(() => {
  fetchUserList()
})
</script>

<style scoped>
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.search-form {
  margin-bottom: 20px;
}
</style>
