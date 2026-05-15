import request from './request'

export const getRecipeList = (params) => {
  return request.get('/admin/recipe/list', { params })
}

export const getRecipeDetail = (id) => {
  return request.get(`/admin/recipe/${id}`)
}

export const createRecipe = (data) => {
  return request.post('/admin/recipe', data)
}

export const updateRecipe = (id, data) => {
  return request.put(`/admin/recipe/${id}`, data)
}

export const deleteRecipe = (id) => {
  return request.delete(`/admin/recipe/${id}`)
}
