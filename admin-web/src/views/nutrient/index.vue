<template>
  <div class="nutrient-page">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>营养成分管理</span>
          <el-button type="primary" @click="handleAdd">添加营养素</el-button>
        </div>
      </template>

      <el-table :data="nutrientList" v-loading="loading" border>
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="name" label="营养素名称" min-width="150" />
        <el-table-column prop="unit" label="单位" width="100" />
        <el-table-column prop="description" label="描述" min-width="200" show-overflow-tooltip />
        <el-table-column prop="sortOrder" label="排序" width="80" />
        <el-table-column label="操作" width="150" fixed="right">
          <template #default="{ row }">
            <el-button type="primary" size="small" @click="handleEdit(row)">编辑</el-button>
            <el-button type="danger" size="small" @click="handleDelete(row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-card>

    <!-- 添加/编辑对话框 -->
    <el-dialog v-model="dialogVisible" :title="isEdit ? '编辑营养素' : '添加营养素'" width="500px">
      <el-form :model="form" :rules="rules" ref="formRef" label-width="100px">
        <el-form-item label="营养素名称" prop="name">
          <el-input v-model="form.name" placeholder="请输入营养素名称" />
        </el-form-item>
        <el-form-item label="单位" prop="unit">
          <el-input v-model="form.unit" placeholder="如：g、mg、μg" />
        </el-form-item>
        <el-form-item label="描述" prop="description">
          <el-input v-model="form.description" type="textarea" :rows="3" placeholder="请输入描述" />
        </el-form-item>
        <el-form-item label="排序" prop="sortOrder">
          <el-input-number v-model="form.sortOrder" :min="0" style="width: 100%;" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="handleSubmit">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { getNutrientList, createNutrient, updateNutrient, deleteNutrient } from '@/api/nutrient'

const loading = ref(false)
const nutrientList = ref([])
const dialogVisible = ref(false)
const isEdit = ref(false)
const currentId = ref(null)
const formRef = ref(null)

const form = reactive({
  name: '',
  unit: '',
  description: '',
  sortOrder: 0
})

const rules = {
  name: [{ required: true, message: '请输入营养素名称', trigger: 'blur' }],
  unit: [{ required: true, message: '请输入单位', trigger: 'blur' }]
}

const fetchNutrientList = async () => {
  loading.value = true
  try {
    const res = await getNutrientList()
    if (res.code === 200) {
      nutrientList.value = res.data || []
    } else {
      ElMessage.error(res.message || '获取数据失败')
    }
  } catch (error) {
    ElMessage.error('获取数据失败：' + error.message)
  } finally {
    loading.value = false
  }
}

const handleAdd = () => {
  isEdit.value = false
  currentId.value = null
  form.name = ''
  form.unit = ''
  form.description = ''
  form.sortOrder = 0
  dialogVisible.value = true
}

const handleEdit = (row) => {
  isEdit.value = true
  currentId.value = row.id
  form.name = row.name
  form.unit = row.unit
  form.description = row.description
  form.sortOrder = row.sortOrder || 0
  dialogVisible.value = true
}

const handleSubmit = async () => {
  if (!formRef.value) return

  await formRef.value.validate(async (valid) => {
    if (valid) {
      try {
        let res
        if (isEdit.value) {
          res = await updateNutrient(currentId.value, form)
        } else {
          res = await createNutrient(form)
        }

        if (res.code === 200) {
          ElMessage.success(isEdit.value ? '修改成功' : '添加成功')
          dialogVisible.value = false
          fetchNutrientList()
        } else {
          ElMessage.error(res.message || (isEdit.value ? '修改失败' : '添加失败'))
        }
      } catch (error) {
        ElMessage.error((isEdit.value ? '修改失败：' : '添加失败：') + error.message)
      }
    }
  })
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确定要删除这个营养素吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      const res = await deleteNutrient(row.id)
      if (res.code === 200) {
        ElMessage.success('删除成功')
        fetchNutrientList()
      } else {
        ElMessage.error(res.message || '删除失败')
      }
    } catch (error) {
      ElMessage.error('删除失败：' + error.message)
    }
  })
}

onMounted(() => {
  fetchNutrientList()
})
</script>

<style scoped>
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>
