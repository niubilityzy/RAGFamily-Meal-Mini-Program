import request from './request'

export const getFeedbackList = (params) => {
  return request.get('/admin/feedback/list', { params })
}

export const updateFeedbackStatus = (id, data) => {
  return request.put(`/admin/feedback/${id}/status`, data)
}

export const replyFeedback = (id, data) => {
  return request.post(`/admin/feedback/${id}/reply`, data)
}

export const deleteFeedback = (id) => {
  return request.delete(`/admin/feedback/${id}`)
}
