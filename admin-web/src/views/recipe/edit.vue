<template>
  <div class="recipe-edit-page">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>{{ isEdit ? '编辑菜谱' : '添加菜谱' }}</span>
        </div>
      </template>

      <el-form :model="form" :rules="rules" ref="formRef" label-width="100px">
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="菜谱名称" prop="name">
              <el-input v-model="form.name" placeholder="请输入菜谱名称" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="封面图片" prop="coverImageUrl">
              <el-input v-model="form.coverImageUrl" placeholder="请输入图片URL" />
            </el-form-item>
          </el-col>
        </el-row>

        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="菜系" prop="cuisineType">
              <el-input v-model="form.cuisineType" placeholder="如：川菜、粤菜" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="烹饪方式" prop="cookingMethod">
              <el-select v-model="form.cookingMethod" placeholder="请选择" style="width: 100%;">
                <el-option label="炒" value="炒" />
                <el-option label="蒸" value="蒸" />
                <el-option label="煮" value="煮" />
                <el-option label="烤" value="烤" />
                <el-option label="炸" value="炸" />
                <el-option label="炖" value="炖" />
                <el-option label="红烧" value="红烧" />
                <el-option label="凉拌" value="凉拌" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row :gutter="20">
          <el-col :span="8">
            <el-form-item label="难度" prop="difficulty">
              <el-select v-model="form.difficulty" placeholder="请选择" style="width: 100%;">
                <el-option label="简单" :value="1" />
                <el-option label="中等" :value="2" />
                <el-option label="困难" :value="3" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="烹饪时间" prop="cookingTime">
              <el-input-number v-model="form.cookingTime" :min="1" :max="300" style="width: 100%;" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="份量" prop="servings">
              <el-input-number v-model="form.servings" :min="1" :max="20" style="width: 100%;" />
            </el-form-item>
          </el-col>
        </el-row>

        <el-row :gutter="20">
          <el-col :span="8">
            <el-form-item label="热量" prop="totalCalories">
              <el-input-number v-model="form.totalCalories" :min="0" style="width: 100%;" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="适合目标" prop="suitableDiet">
              <el-select v-model="form.suitableDiet" placeholder="请选择" style="width: 100%;">
                <el-option label="减脂" :value="1" />
                <el-option label="增重" :value="2" />
                <el-option label="维持健康" :value="3" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="状态" prop="status">
              <el-radio-group v-model="form.status">
                <el-radio :label="1">上架</el-radio>
                <el-radio :label="0">下架</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>

        <el-form-item label="描述" prop="description">
          <el-input v-model="form.description" type="textarea" :rows="3" placeholder="请输入菜谱描述" />
        </el-form-item>

        <el-form-item label="食材">
          <div v-for="(item, index) in form.foods" :key="index" class="food-item">
            <el-row :gutter="10">
              <el-col :span="8">
                <el-select v-model="item.foodId" placeholder="选择食材" filterable>
                  <el-option v-for="food in foodList" :key="food.id" :label="food.name" :value="food.id" />
                </el-select>
              </el-col>
              <el-col :span="6">
                <el-input v-model="item.quantity" placeholder="用量">
                  <template #append>g</template>
                </el-input>
              </el-col>
              <el-col :span="6">
                <el-input v-model="item.usageDesc" placeholder="用途描述" />
              </el-col>
              <el-col :span="4">
                <el-button type="danger" @click="removeFood(index)">删除</el-button>
              </el-col>
            </el-row>
          </div>
          <el-button type="primary" @click="addFood">添加食材</el-button>
        </el-form-item>

        <el-form-item label="烹饪步骤">
          <div v-for="(item, index) in form.steps" :key="index" class="step-item">
            <el-row :gutter="10">
              <el-col :span="2">
                <span class="step-number">{{ index + 1 }}</span>
              </el-col>
              <el-col :span="18">
                <el-input v-model="item.description" type="textarea" :rows="2" placeholder="步骤描述" />
              </el-col>
              <el-col :span="4">
                <el-button type="danger" @click="removeStep(index)">删除</el-button>
              </el-col>
            </el-row>
          </div>
          <el-button type="primary" @click="addStep">添加步骤</el-button>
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
import { getRecipeDetail, createRecipe, updateRecipe } from '@/api/recipe'
import { getFoodList } from '@/api/food'

const route = useRoute()
const router = useRouter()
const formRef = ref(null)
const loading = ref(false)

const isEdit = computed(() => !!route.params.id)

const form = reactive({
  name: '',
  coverImageUrl: '',
  description: '',
  cookingTime: 30,
  difficulty: 1,
  servings: 2,
  totalCalories: 0,
  cuisineType: '',
  cookingMethod: '',
  suitableDiet: 3,
  status: 1,
  foods: [],
  steps: []
})

const rules = {
  name: [{ required: true, message: '请输入菜谱名称', trigger: 'blur' }],
  cookingMethod: [{ required: true, message: '请选择烹饪方式', trigger: 'change' }],
  difficulty: [{ required: true, message: '请选择难度', trigger: 'change' }]
}

const foodList = ref([])

const fetchFoodList = async () => {
  try {
    const res = await getFoodList({ pageSize: 1000 })
    if (res.code === 200) {
      foodList.value = res.data.list || []
    }
  } catch (error) {
    console.error('获取食材列表失败', error)
  }
}

const addFood = () => {
  form.foods.push({ foodId: null, quantity: '', unit: 'g', usageDesc: '' })
}

const removeFood = (index) => {
  form.foods.splice(index, 1)
}

const addStep = () => {
  form.steps.push({ stepNumber: form.steps.length + 1, description: '' })
}

const removeStep = (index) => {
  form.steps.splice(index, 1)
  form.steps.forEach((step, idx) => {
    step.stepNumber = idx + 1
  })
}

const fetchRecipeDetail = async (id) => {
  loading.value = true
  try {
    const res = await getRecipeDetail(id)
    if (res.code === 200) {
      const data = res.data
      Object.assign(form, {
        name: data.name || '',
        coverImageUrl: data.coverImageUrl || '',
        description: data.description || '',
        cookingTime: data.cookingTime || 30,
        difficulty: data.difficulty || 1,
        servings: data.servings || 2,
        totalCalories: data.totalCalories || 0,
        cuisineType: data.cuisineType || '',
        cookingMethod: data.cookingMethod || '',
        suitableDiet: data.suitableDiet || 3,
        status: data.status || 1,
        foods: data.foods || [],
        steps: data.steps || []
      })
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
        const submitData = {
          ...form,
          foods: form.foods.map(f => ({
            ...f,
            quantity: parseFloat(f.quantity) || 0
          })),
          steps: form.steps.map((s, idx) => ({
            ...s,
            stepNumber: idx + 1
          }))
        }

        let res
        if (isEdit.value) {
          res = await updateRecipe(route.params.id, submitData)
        } else {
          res = await createRecipe(submitData)
        }

        if (res.code === 200) {
          ElMessage.success(isEdit.value ? '修改成功' : '添加成功')
          router.push('/recipe')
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
  router.push('/recipe')
}

onMounted(() => {
  fetchFoodList()
  if (isEdit.value) {
    fetchRecipeDetail(route.params.id)
  }
})
</script>

<style scoped>
.card-header {
  font-weight: bold;
}

.food-item, .step-item {
  margin-bottom: 10px;
  padding: 10px;
  background-color: #f5f7fa;
  border-radius: 4px;
}

.step-number {
  display: inline-block;
  width: 24px;
  height: 24px;
  line-height: 24px;
  text-align: center;
  background-color: #409eff;
  color: #fff;
  border-radius: 50%;
}
</style>
