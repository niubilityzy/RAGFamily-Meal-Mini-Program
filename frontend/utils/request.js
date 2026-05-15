const BASE_URL = 'http://localhost:8080/api'

const request = (options) => {
	return new Promise((resolve, reject) => {
		const token = uni.getStorageSync('token')
		
		// 支持请求取消
		const requestTask = uni.request({
			url: BASE_URL + options.url,
			method: options.method || 'GET',
			data: options.data || {},
			timeout: options.timeout || 60000, // 默认60秒超时，AI请求需要更长时间
			header: {
				'Content-Type': 'application/json',
				...(token ? { 'Authorization': 'Bearer ' + token } : {})
			},
			success: (res) => {
				if (res.statusCode === 200) {
					if (res.data.code === 200) {
						resolve(res.data.data)
					} else if (res.data.code === 401) {
						uni.removeStorageSync('token')
						uni.removeStorageSync('userInfo')
						uni.showToast({
							title: '登录已过期，请重新登录',
							icon: 'none'
						})
						setTimeout(() => {
							uni.reLaunch({
								url: '/pages/loginPage/loginPage'
							})
						}, 1500)
						reject(res.data)
					} else {
						uni.showToast({
							title: res.data.message || '请求失败',
							icon: 'none'
						})
						reject(res.data)
					}
				} else {
					uni.showToast({
						title: '网络错误',
						icon: 'none'
					})
					reject(res)
				}
			},
			fail: (err) => {
				if (err.errMsg && err.errMsg.includes('abort')) {
					reject(new Error('请求已取消'))
				} else {
					uni.showToast({
						title: '网络连接失败',
						icon: 'none'
					})
					reject(err)
				}
			}
		})
		
		// 如果传入了 signal，监听取消事件
		if (options.signal) {
			options.signal.addEventListener('abort', () => {
				requestTask.abort()
			})
		}
	})
}

export default {
	get(url, data, options = {}) {
		return request({
			url,
			method: 'GET',
			data,
			...options
		})
	},
	post(url, data, options = {}) {
		return request({
			url,
			method: 'POST',
			data,
			...options
		})
	},
	put(url, data, options = {}) {
		return request({
			url,
			method: 'PUT',
			data,
			...options
		})
	},
	delete(url, data, options = {}) {
		return request({
			url,
			method: 'DELETE',
			data,
			...options
		})
	}
}
