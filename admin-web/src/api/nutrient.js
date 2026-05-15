import request from './request'

export const getNutrientList = (params) => {
  return request.get('/admin/nutrient/list', { params })
}

export const getNutrientDetail = (id) => {
  return request.get(`/admin/nutrient/${id}`)
}

export const createNutrient = (data) => {
  return request.post('/admin/nutrient', data)
}

export const updateNutrient = (id, data) => {
  return request.put(`/admin/nutrient/${id}`, data)
}

export const deleteNutrient = (id) => {
  return request.delete(`/admin/nutrient/${id}`)
}
