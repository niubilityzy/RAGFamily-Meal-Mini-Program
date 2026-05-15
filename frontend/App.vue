<script>
	export default {
		onLaunch: function() {
			this.checkLogin()
		},
		onShow: function() {
			this.checkLogin()
		},
		methods: {
			checkLogin() {
				const token = uni.getStorageSync('token')
				if (!token) {
					const pages = getCurrentPages()
					if (pages.length > 0) {
						const currentPage = pages[pages.length - 1]?.route || ''
						if (!currentPage.includes('loginPage')) {
							uni.reLaunch({
								url: '/pages/loginPage/loginPage'
							})
						}
					} else {
						uni.reLaunch({
							url: '/pages/loginPage/loginPage'
						})
					}
				}
			}
		}
	}
</script>

<style lang="scss">
	/*每个页面公共css */
	@import '@/uni_modules/uni-scss/index.scss';
	/* #ifndef APP-NVUE */
	@import '@/static/customicons.css';
	// 设置整个项目的背景色
	page {
		background-color: #f5f5f5;
	}

	/* #endif */
	.example-info {
		font-size: 14px;
		color: #333;
		padding: 10px;
	}
</style>
