import { createRouter, createWebHistory } from 'vue-router'
import { useUserStore } from '@/store/user'

const routes = [
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/login/index.vue'),
    meta: { public: true }
  },
  {
    path: '/',
    name: 'Layout',
    component: () => import('@/views/layout/index.vue'),
    redirect: '/dashboard',
    children: [
      {
        path: 'dashboard',
        name: 'Dashboard',
        component: () => import('@/views/dashboard/index.vue'),
        meta: { title: '数据概览', icon: 'DataLine' }
      },
      {
        path: 'feedback',
        name: 'Feedback',
        component: () => import('@/views/feedback/index.vue'),
        meta: { title: '用户反馈', icon: 'ChatDotRound' }
      },
      {
        path: 'recipe',
        name: 'Recipe',
        component: () => import('@/views/recipe/index.vue'),
        meta: { title: '菜谱管理', icon: 'Food' }
      },
      {
        path: 'recipe/add',
        name: 'RecipeAdd',
        component: () => import('@/views/recipe/edit.vue'),
        meta: { title: '添加菜谱', hidden: true }
      },
      {
        path: 'recipe/edit/:id',
        name: 'RecipeEdit',
        component: () => import('@/views/recipe/edit.vue'),
        meta: { title: '编辑菜谱', hidden: true }
      },
      {
        path: 'food',
        name: 'Food',
        component: () => import('@/views/food/index.vue'),
        meta: { title: '食材管理', icon: 'Grape' }
      },
      {
        path: 'food/add',
        name: 'FoodAdd',
        component: () => import('@/views/food/edit.vue'),
        meta: { title: '添加食材', hidden: true }
      },
      {
        path: 'food/edit/:id',
        name: 'FoodEdit',
        component: () => import('@/views/food/edit.vue'),
        meta: { title: '编辑食材', hidden: true }
      },
      {
        path: 'category',
        name: 'Category',
        component: () => import('@/views/category/index.vue'),
        meta: { title: '分类管理', icon: 'FolderOpened' }
      },
      {
        path: 'nutrient',
        name: 'Nutrient',
        component: () => import('@/views/nutrient/index.vue'),
        meta: { title: '营养成分', icon: 'FirstAidKit' }
      },
      {
        path: 'user',
        name: 'User',
        component: () => import('@/views/user/index.vue'),
        meta: { title: '用户管理', icon: 'User' }
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

// 路由守卫
router.beforeEach((to, from, next) => {
  const userStore = useUserStore()
  
  if (!to.meta.public && !userStore.token) {
    next('/login')
  } else {
    next()
  }
})

export default router
