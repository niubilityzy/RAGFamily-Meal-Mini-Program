import request from './request'

export const login = (data) => {
  return request.post('/user/login', data)
}

export const getUserInfo = () => {
  return request.get('/user/info')
}

export const updateUserInfo = (data) => {
  return request.put('/user/info', data)
}

export const getUserList = (params) => {
  return request.get('/admin/user/list', { params })
}

export const updateUserStatus = (id, status) => {
  return request.put(`/admin/user/${id}/status`, { status })
}
