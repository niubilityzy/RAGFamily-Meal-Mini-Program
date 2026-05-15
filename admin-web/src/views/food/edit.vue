<template>
  <div class="food-edit-page">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>{{ isEdit ? '编辑食材' : '添加食材' }}</span>
        </div>
      </template>

      <el-form :model="form" :rules="rules" ref="formRef" label-width="100px">
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="食材名称" prop="name">
              <el-input v-model="form.name" placeholder="请输入食材名称" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="学名" prop="scientificName">
              <el-input v-model="form.scientificName" placeholder="请输入学名" />
            </el-form-item>
          </el-col>
        </el-row>

        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="分类" prop="categoryId">
              <el-select v-model="form.categoryId" placeholder="请选择分类" style="width: 100%;">
                <el-option v-for="cat in categoryList" :key="cat.id" :label="cat.name" :value="cat.id" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="图片" prop="imageUrl">
              <el-input v-model="form.imageUrl" placeholder="请输入图片URL" />
            </el-form-item>
          </el-col>
        </el-row>

        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="产地" prop="origin">
              <el-input v-model="form.origin" placeholder="请输入产地" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="时令" prop="season">
              <el-select v-model="form.season" placeholder="请选择时令" style="width: 100%;">
                <el-option label="春季" value="春季" />
                <el-option label="夏季" value="夏季" />
                <el-option label="秋季" value="秋季" />
                <el-option label="冬季" value="冬季" />
                <el-option label="全年" value="全年" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="保质期" prop="shelfLife">
              <el-input-number v-model="form.shelfLife" :min="1" style="width: 100%;">
                <template #append>天</template>
              </el-input-number>
            </el-form-item>
          </el-col>
        </el-row>

        <el-form-item label="适宜人群" prop="suitablePeople">
          <el-input v-model="form.suitablePeople" type="textarea" :rows="2" placeholder="请输入适宜人群" />
        </el-form-item>

        <el-form-item label="禁忌人群" prop="tabooPeople">
          <el-input v-model="form.tabooPeople" type="textarea" :rows="2" placeholder="请输入禁忌人群" />
        </el-form-item>

        <el-form-item label="描述" prop="description">
          <el-input v-model="form.description" type="textarea" :rows="3" placeholder="请输入食材描述" />
        </el-form-item>

        <!-- 营养成分 -->
        <el-form-item label="营养成分">
          <div class="nutrient-section">
            <el-row :gutter="10" class="nutrient-header">
              <el-col :span="10">营养素</el-col>
              <el-col :span="8">含量(每100g)</el-col>
              <el-col :span="6">操作</el-col>
            </el-row>
            <div v-for="(item, index) in nutrients" :key="index" class="nutrient-item">
              <el-row :gutter="10">
                <el-col :span="10">
                  <el-select v-model="item.nutrientId" placeholder="选择营养素" filterable style="width: 100%;">
                    <el-option v-for="nutrient in nutrientList" :key="nutrient.id" :label="nutrient.name + ' (' + nutrient.unit + ')'" :value="nutrient.id" />
                  </el-select>
                </el-col>
                <el-col :span="8">
                  <el-input-number v-model="item.content" :min="0" :precision="2" style="width: 100%;" />
                </el-col>
                <el-col :span="6">
                  <el-button type="danger" size="small" @click="removeNutrient(index)">删除</el-button>
                </el-col>
              </el-row>
            </div>
            <el-button type="primary" size="small" @click="addNutrient" style="margin-top: 10px;">添加营养成分</el-button>
          </div>
        </el-form-item>

        <el-form-item>
          <el-button type="primary" @click="handleSubmit">保存</el-button>
          <el-button @click="handleCancel">取消</el-button>
        </el-form-item>
      </el-form>
    </el-card>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { getFoodDetail, createFood, updateFood, saveFoodNutrients } from '@/api/food'
import { getCategoryList } from '@/api/category'
import { getNutrientList } from '@/api/nutrient'

const route = useRoute()
const router = useRouter()
const formRef = ref(null)
const loading = ref(false)

const isEdit = computed(() => !!route.params.id)

const form = reactive({
  name: '',
  scientificName: '',
  categoryId: null,
  imageUrl: '',
  origin: '',
  season: '全年',
  shelfLife: 7,
  suitablePeople: '',
  tabooPeople: '',
  description: ''
})

const rules = {
  name: [{ required: true, message: '请输入食材名称', trigger: 'blur' }],
  categoryId: [{ required: true, message: '请选择分类', trigger: 'change' }]
}

const categoryList = ref([])
const nutrientList = ref([])
const nutrients = ref([])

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

const fetchNutrientList = async () => {
  try {
    const res = await getNutrientList()
    if (res.code === 200) {
      nutrientList.value = res.data || []
    }
  } catch (error) {
    console.error('获取营养素列表失败', error)
  }
}

const addNutrient = () => {
  nutrients.value.push({ nutrientId: null, content: 0 })
}

const removeNutrient = (index) => {
  nutrients.value.splice(index, 1)
}

const fetchFoodDetail = async (id) => {
  loading.value = true
  try {
    const res = await getFoodDetail(id)
    if (res.code === 200) {
      const data = res.data
      Object.assign(form, {
        name: data.name || '',
        scientificName: data.scientificName || '',
        categoryId: data.categoryId || null,
        imageUrl: data.imageUrl || '',
        origin: data.origin || '',
        season: data.season || '全年',
        shelfLife: data.shelfLife || 7,
        suitablePeople: data.suitablePeople || '',
        tabooPeople: data.tabooPeople || '',
        description: data.description || ''
      })
      // 营养成分直接从详情中获取，确保数据格式正确
      nutrients.value = (data.nutrients || []).map(n => ({
        nutrientId: n.nutrientId,
        content: n.content
      }))
    } else {
      ElMessage.error(res.message || '获取详情失败')
    }
  } catch (error) {
    ElMessage.error('获取详情失败：' + error.message)
  } finally {
    loading.value = false
  }
}

const handleSubmit = async () => {
  if (!formRef.value) return

  await formRef.value.validate(async (valid) => {
    if (valid) {
      try {
        let res
        let foodId
        if (isEdit.value) {
          foodId = route.params.id
          res = await updateFood(foodId, form)
        } else {
          res = await createFood(form)
          if (res.code === 200 && res.data) {
            foodId = res.data
          }
        }

        if (res.code === 200) {
          // 保存营养成分
          if (foodId) {
            await saveFoodNutrients(foodId, nutrients.value)
          }
          ElMessage.success(isEdit.value ? '修改成功' : '添加成功')
          router.push('/food')
        } else {
          ElMessage.error(res.message || (isEdit.value ? '修改失败' : '添加失败'))
        }
      } catch (error) {
        ElMessage.error((isEdit.value ? '修改失败：' : '添加失败：') + error.message)
      }
    }
  })
}

const handleCancel = () => {
  router.push('/food')
}

onMounted(() => {
  fetchCategoryList()
  fetchNutrientList()
  if (isEdit.value) {
    fetchFoodDetail(route.params.id)
  }
})
</script>

<style scoped>
.card-header {
  font-weight: bold;
}

.nutrient-section {
  border: 1px solid #dcdfe6;
  border-radius: 4px;
  padding: 15px;
  background-color: #f5f7fa;
}

.nutrient-header {
  font-weight: bold;
  margin-bottom: 10px;
  color: #606266;
}

.nutrient-item {
  margin-bottom: 10px;
}
</style>
