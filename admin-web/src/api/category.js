import request from './request'

export const getCategoryList = (params) => {
  return request.get('/admin/category/list', { params })
}

export const getCategoryDetail = (id) => {
  return request.get(`/admin/category/${id}`)
}

export const createCategory = (data) => {
  return request.post('/admin/category', data)
}

export const updateCategory = (id, data) => {
  return request.put(`/admin/category/${id}`, data)
}

export const deleteCategory = (id) => {
  return request.delete(`/admin/category/${id}`)
}
