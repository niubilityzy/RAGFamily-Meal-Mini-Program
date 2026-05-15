<template>
  <div class="food-page">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>食材管理</span>
          <el-button type="primary" @click="handleAdd">添加食材</el-button>
        </div>
      </template>

      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item label="关键词">
          <el-input v-model="searchForm.keyword" placeholder="食材名称" clearable />
        </el-form-item>
        <el-form-item label="分类">
          <el-select v-model="searchForm.categoryId" placeholder="请选择" clearable>
            <el-option v-for="cat in categoryList" :key="cat.id" :label="cat.name" :value="cat.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="时令">
          <el-select v-model="searchForm.season" placeholder="请选择" clearable>
            <el-option label="春季" value="春季" />
            <el-option label="夏季" value="夏季" />
            <el-option label="秋季" value="秋季" />
            <el-option label="冬季" value="冬季" />
            <el-option label="全年" value="全年" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleSearch">查询</el-button>
          <el-button @click="resetSearch">重置</el-button>
        </el-form-item>
      </el-form>

      <el-table :data="foodList" v-loading="loading" border>
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column label="图片" width="80">
          <template #default="{ row }">
            <el-image :src="row.imageUrl" style="width: 50px; height: 50px;" fit="cover" />
          </template>
        </el-table-column>
        <el-table-column prop="name" label="食材名称" min-width="120" />
        <el-table-column prop="scientificName" label="学名" min-width="150" />
        <el-table-column prop="categoryName" label="分类" width="100" />
        <el-table-column prop="origin" label="产地" width="120" />
        <el-table-column prop="season" label="时令" width="80" />
        <el-table-column prop="shelfLife" label="保质期" width="100">
          <template #default="{ row }">
            {{ row.shelfLife }}天
          </template>
        </el-table-column>
        <el-table-column label="热量(大卡/100g)" width="130">
          <template #default="{ row }">
            {{ row.calories || '-' }}
          </template>
        </el-table-column>
        <el-table-column label="蛋白质(g/100g)" width="130">
          <template #default="{ row }">
            {{ row.protein || '-' }}
          </template>
        </el-table-column>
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
import { getFoodList, deleteFood } from '@/api/food'
import { getCategoryList } from '@/api/category'

const router = useRouter()
const loading = ref(false)
const foodList = ref([])

const searchForm = reactive({
  keyword: '',
  categoryId: null,
  season: null
})

const page = reactive({
  current: 1,
  size: 10,
  total: 0
})

const categoryList = ref([])

const fetchCategoryList = async () => {
  try {
    const res = await getCategoryList()
    if (res.code === 200) {
      categoryList.value = res.data || []
    }
  } catch (error) {
    console.error('获取分类列表失败', error)
  }
}

const fetchFoodList = async () => {
  loading.value = true
  try {
    const params = {
      pageNum: page.current,
      pageSize: page.size,
      keyword: searchForm.keyword || undefined,
      categoryId: searchForm.categoryId || undefined,
      season: searchForm.season || undefined
    }
    const res = await getFoodList(params)
    if (res.code === 200) {
      foodList.value = res.data.list || []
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
  fetchFoodList()
}

const resetSearch = () => {
  searchForm.keyword = ''
  searchForm.categoryId = null
  searchForm.season = null
  handleSearch()
}

const handleAdd = () => {
  router.push('/food/add')
}

const handleEdit = (row) => {
  router.push(`/food/edit/${row.id}`)
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确定要删除这个食材吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      const res = await deleteFood(row.id)
      if (res.code === 200) {
        ElMessage.success('删除成功')
        fetchFoodList()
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
  fetchFoodList()
}

const handleCurrentChange = (val) => {
  page.current = val
  fetchFoodList()
}

onMounted(() => {
  fetchCategoryList()
  fetchFoodList()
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
