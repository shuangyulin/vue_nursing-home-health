const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '论坛交流',
					icon: '',
					child:[

						{
							name:'论坛交流',
                            url:'/index/forumList'

						},
					]
				},
				{
					name: '考试管理',
					icon: '',
					child:[

						{
							name:'试卷列表',
                            url:'/index/exampaperList'

						},
					]
				},
				{
					name: '新闻资讯管理',
					icon: '',
					child:[

						{
							name:'活动通知',
                            url:'/index/newsList'

						},
					]
				},
				{
					name: '文娱活动管理',
					icon: '',
					child:[

						{
							name:'文娱活动',
                            url:'/index/wenyuhuodongList'

						},
					]
				},
				{
					name: '健康知识文章管理',
					icon: '',
					child:[

						{
							name:'健康知识文章',
                            url:'/index/jiankangzhishiwenzhangList'

						},
					]
				},
				{
					name: '服务信息管理',
					icon: '',
					child:[

						{
							name:'服务信息',
                            url:'/index/fuwuxinxiList'

						},
					]
				},
				{
					name: '健康课程管理',
					icon: '',
					child:[

						{
							name:'健康课程',
                            url:'/index/jiankangkechengList'

						},
					]
				},
				{
					name: '安全监控管理',
					icon: '',
					child:[

						{
							name:'安全监控',
                            url:'/index/anquanjiankongList'

						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: `基于python的养老院健康跟踪系统分析与设计`
        } 
    }
}
export default config
