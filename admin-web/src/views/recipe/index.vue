<template>
  <div class="recipe-page">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>菜谱管理</span>
          <el-button type="primary" @click="handleAdd">添加菜谱</el-button>
        </div>
      </template>

      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item label="关键词">
          <el-input v-model="searchForm.keyword" placeholder="菜谱名称" clearable />
        </el-form-item>
        <el-form-item label="难度">
          <el-select v-model="searchForm.difficulty" placeholder="请选择" clearable>
            <el-option label="简单" :value="1" />
            <el-option label="中等" :value="2" />
            <el-option label="困难" :value="3" />
          </el-select>
        </el-form-item>
        <el-form-item label="适合目标">
          <el-select v-model="searchForm.suitableDiet" placeholder="请选择" clearable>
            <el-option label="减脂" :value="1" />
            <el-option label="增重" :value="2" />
            <el-option label="维持健康" :value="3" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleSearch">查询</el-button>
          <el-button @click="resetSearch">重置</el-button>
        </el-form-item>
      </el-form>

      <el-table :data="recipeList" v-loading="loading" border>
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column label="封面" width="100">
          <template #default="{ row }">
            <el-image :src="row.coverImageUrl" style="width: 60px; height: 60px;" fit="cover" />
          </template>
        </el-table-column>
        <el-table-column prop="name" label="菜谱名称" min-width="150" />
        <el-table-column prop="cuisineType" label="菜系" width="100" />
        <el-table-column prop="cookingMethod" label="烹饪方式" width="100" />
        <el-table-column prop="difficulty" label="难度" width="80">
          <template #default="{ row }">
            <el-tag :type="getDifficultyType(row.difficulty)">
              {{ getDifficultyText(row.difficulty) }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="totalCalories" label="热量(大卡)" width="100" />
        <el-table-column prop="views" label="浏览量" width="80" />
        <el-table-column prop="likes" label="点赞数" width="80" />
        <el-table-column label="操作" width="150" fixed="right">
          <template #default="{ row }">
            <el-button type="primary" size="small" @click="handleEdit(row)">编辑</el-button>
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
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { getRecipeList, deleteRecipe } from '@/api/recipe'

const router = useRouter()
const loading = ref(false)
const recipeList = ref([])

const searchForm = reactive({
  keyword: '',
  difficulty: null,
  suitableDiet: null
})

const page = reactive({
  current: 1,
  size: 10,
  total: 0
})

const getDifficultyType = (difficulty) => {
  const types = { 1: 'success', 2: 'warning', 3: 'danger' }
  return types[difficulty] || 'info'
}

const getDifficultyText = (difficulty) => {
  const texts = { 1: '简单', 2: '中等', 3: '困难' }
  return texts[difficulty] || '未知'
}

const fetchRecipeList = async () => {
  loading.value = true
  try {
    const params = {
      pageNum: page.current,
      pageSize: page.size,
      keyword: searchForm.keyword || undefined,
      difficulty: searchForm.difficulty || undefined,
      suitableDiet: searchForm.suitableDiet || undefined
    }
    const res = await getRecipeList(params)
    if (res.code === 200) {
      recipeList.value = res.data.list || []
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
  fetchRecipeList()
}

const resetSearch = () => {
  searchForm.keyword = ''
  searchForm.difficulty = null
  searchForm.suitableDiet = null
  handleSearch()
}

const handleAdd = () => {
  router.push('/recipe/add')
}

const handleEdit = (row) => {
  router.push(`/recipe/edit/${row.id}`)
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确定要删除这个菜谱吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      const res = await deleteRecipe(row.id)
      if (res.code === 200) {
        ElMessage.success('删除成功')
        fetchRecipeList()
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
  fetchRecipeList()
}

const handleCurrentChange = (val) => {
  page.current = val
  fetchRecipeList()
}

onMounted(() => {
  fetchRecipeList()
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
