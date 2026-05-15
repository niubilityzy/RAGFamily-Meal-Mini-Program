import request from './request'

export const getFoodList = (params) => {
  return request.get('/admin/food/list', { params })
}

export const getFoodDetail = (id) => {
  return request.get(`/admin/food/${id}`)
}

export const createFood = (data) => {
  return request.post('/admin/food', data)
}

export const updateFood = (id, data) => {
  return request.put(`/admin/food/${id}`, data)
}

export const deleteFood = (id) => {
  return request.delete(`/admin/food/${id}`)
}

export const getFoodNutrients = (foodId) => {
  return request.get(`/admin/food/${foodId}/nutrients`)
}

export const saveFoodNutrients = (foodId, data) => {
  return request.post(`/admin/food/${foodId}/nutrients`, data)
}
