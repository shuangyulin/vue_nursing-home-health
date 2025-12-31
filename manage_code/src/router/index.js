	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import feiyongzhangdan from '@/views/feiyongzhangdan/list'
	import fuwudingdan from '@/views/fuwudingdan/list'
	import discussyingyangpeican from '@/views/discussyingyangpeican/list'
	import storeup from '@/views/storeup/list'
	import fuwuleixing from '@/views/fuwuleixing/list'
	import shebeiweihu from '@/views/shebeiweihu/list'
	import wenyuhuodong from '@/views/wenyuhuodong/list'
	import systemintro from '@/views/systemintro/list'
	import yingyangpeican from '@/views/yingyangpeican/list'
	import laoren from '@/views/laoren/list'
	import yaopincaigou from '@/views/yaopincaigou/list'
	import jiankangzhishiwenzhang from '@/views/jiankangzhishiwenzhang/list'
	import huodongleixing from '@/views/huodongleixing/list'
	import yuangongpeixun from '@/views/yuangongpeixun/list'
	import aboutus from '@/views/aboutus/list'
	import jinjilianxiren from '@/views/jinjilianxiren/list'
	import discusshuodongcanjia from '@/views/discusshuodongcanjia/list'
	import fuwuxinxi from '@/views/fuwuxinxi/list'
	import jiashu from '@/views/jiashu/list'
	import shebeixinxi from '@/views/shebeixinxi/list'
	import jinjiqiuzhu from '@/views/jinjiqiuzhu/list'
	import users from '@/views/users/list'
	import discussjiankangzhishiwenzhang from '@/views/discussjiankangzhishiwenzhang/list'
	import kaishipeixun from '@/views/kaishipeixun/list'
	import fankuiyujianyi from '@/views/fankuiyujianyi/list'
	import weihuwancheng from '@/views/weihuwancheng/list'
	import anquanjiankong from '@/views/anquanjiankong/list'
	import yaopinleixing from '@/views/yaopinleixing/list'
	import examquestionbank from '@/views/exam/examquestionbank/list'
	import jiankangdangan from '@/views/jiankangdangan/list'
	import gongzuorenyuan from '@/views/gongzuorenyuan/list'
	import jiankangshuju from '@/views/jiankangshuju/list'
	import examquestion from '@/views/exam/examquestion/list'
	import jiankangkecheng from '@/views/jiankangkecheng/list'
	import yaopinxinxi from '@/views/yaopinxinxi/list'
	import syslog from '@/views/syslog/list'
	import fuwujilu from '@/views/fuwujilu/list'
	import paibanxinxi from '@/views/paibanxinxi/list'
	import jinjijiuyuan from '@/views/jinjijiuyuan/list'
	import feiyongleixing from '@/views/feiyongleixing/list'
	import fuwuyuyue from '@/views/fuwuyuyue/list'
	import yuyuetanshi from '@/views/yuyuetanshi/list'
	import news from '@/views/news/list'
    import menu_manage from '@/views/menu_manage/list'
	import exampaper from '@/views/exampaper/list'
	import forum from '@/views/forum/list'
	import discussfuwujilu from '@/views/discussfuwujilu/list'
	import kaohepinggu from '@/views/kaohepinggu/list'
	import peixunwancheng from '@/views/peixunwancheng/list'
	import huodongcanjia from '@/views/huodongcanjia/list'
	import popupRemind from '@/views/popupRemind/list'
	import tanshianpai from '@/views/tanshianpai/list'
	import config from '@/views/config/list'
	import exampaperlist from '@/views/exam/exampaperlist/list'
	import examination from '@/views/exam/exampaperlist/examination'
	import examrecord from '@/views/exam/examrecord/list'
	import examfailrecord from '@/views/exam/examfailrecord/list'
	import usersCenter from '@/views/users/center'
	import jiashuCenter from '@/views/jiashu/center'
	import gongzuorenyuanRegister from '@/views/gongzuorenyuan/register'
	import gongzuorenyuanCenter from '@/views/gongzuorenyuan/center'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/usersCenter',
			name: '管理员个人中心',
			component: usersCenter
		}
		,{
			path: '/jiashuCenter',
			name: '家属个人中心',
			component: jiashuCenter
		}
		,{
			path: '/gongzuorenyuanCenter',
			name: '工作人员个人中心',
			component: gongzuorenyuanCenter
		}
		,{
			path: '/feiyongzhangdan',
			name: '费用账单',
			component: feiyongzhangdan
		}
		,{
			path: '/fuwudingdan',
			name: '服务订单',
			component: fuwudingdan
		}
		,{
			path: '/discussyingyangpeican',
			name: '营养配餐评论-评论',
			component: discussyingyangpeican
		}
		,{
			path: '/storeup',
			name: '我的收藏',
			component: storeup
		}
		,{
			path: '/fuwuleixing',
			name: '服务类型',
			component: fuwuleixing
		}
		,{
			path: '/shebeiweihu',
			name: '设备维护',
			component: shebeiweihu
		}
		,{
			path: '/wenyuhuodong',
			name: '文娱活动',
			component: wenyuhuodong
		}
		,{
			path: '/systemintro',
			name: '网站介绍',
			component: systemintro
		}
		,{
			path: '/yingyangpeican',
			name: '营养配餐',
			component: yingyangpeican
		}
		,{
			path: '/laoren',
			name: '老人',
			component: laoren
		}
		,{
			path: '/yaopincaigou',
			name: '药品采购',
			component: yaopincaigou
		}
		,{
			path: '/jiankangzhishiwenzhang',
			name: '健康知识文章',
			component: jiankangzhishiwenzhang
		}
		,{
			path: '/huodongleixing',
			name: '活动类型',
			component: huodongleixing
		}
		,{
			path: '/yuangongpeixun',
			name: '员工培训',
			component: yuangongpeixun
		}
		,{
			path: '/aboutus',
			name: '发展历程',
			component: aboutus
		}
		,{
			path: '/jinjilianxiren',
			name: '紧急联系人',
			component: jinjilianxiren
		}
		,{
			path: '/discusshuodongcanjia',
			name: '活动参加评论-评论',
			component: discusshuodongcanjia
		}
		,{
			path: '/fuwuxinxi',
			name: '服务信息',
			component: fuwuxinxi
		}
		,{
			path: '/jiashu',
			name: '家属',
			component: jiashu
		}
		,{
			path: '/shebeixinxi',
			name: '设备信息',
			component: shebeixinxi
		}
		,{
			path: '/jinjiqiuzhu',
			name: '紧急求助',
			component: jinjiqiuzhu
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		,{
			path: '/discussjiankangzhishiwenzhang',
			name: '健康知识文章评论-评论',
			component: discussjiankangzhishiwenzhang
		}
		,{
			path: '/kaishipeixun',
			name: '开始培训',
			component: kaishipeixun
		}
		,{
			path: '/fankuiyujianyi',
			name: '反馈与建议',
			component: fankuiyujianyi
		}
		,{
			path: '/weihuwancheng',
			name: '维护完成',
			component: weihuwancheng
		}
		,{
			path: '/anquanjiankong',
			name: '安全监控',
			component: anquanjiankong
		}
		,{
			path: '/yaopinleixing',
			name: '药品类型',
			component: yaopinleixing
		}
		,{
			path: '/examquestionbank',
			name: '试题库管理',
			component: examquestionbank
		}
		,{
			path: '/jiankangdangan',
			name: '健康档案',
			component: jiankangdangan
		}
		,{
			path: '/gongzuorenyuan',
			name: '工作人员',
			component: gongzuorenyuan
		}
		,{
			path: '/jiankangshuju',
			name: '健康数据',
			component: jiankangshuju
		}
		,{
			path: '/examquestion',
			name: '试题管理',
			component: examquestion
		}
		,{
			path: '/jiankangkecheng',
			name: '健康课程',
			component: jiankangkecheng
		}
		,{
			path: '/yaopinxinxi',
			name: '药品信息',
			component: yaopinxinxi
		}
		,{
			path: '/syslog',
			name: '操作日志',
			component: syslog
		}
		,{
			path: '/fuwujilu',
			name: '服务记录',
			component: fuwujilu
		}
		,{
			path: '/paibanxinxi',
			name: '排班信息',
			component: paibanxinxi
		}
		,{
			path: '/jinjijiuyuan',
			name: '紧急救援',
			component: jinjijiuyuan
		}
		,{
			path: '/feiyongleixing',
			name: '费用类型',
			component: feiyongleixing
		}
		,{
			path: '/fuwuyuyue',
			name: '服务预约',
			component: fuwuyuyue
		}
		,{
			path: '/yuyuetanshi',
			name: '预约探视',
			component: yuyuetanshi
		}
		,{
			path: '/news',
			name: '活动通知',
			component: news
		}
        ,{
            path: '/menu',
            name: '菜单权限管理',
            component: menu_manage
        }
		,{
			path: '/exampaper',
			name: '试卷管理',
			component: exampaper
		}
		,{
			path: '/forum',
			name: '我的发布',
			component: forum
		}
		,{
			path: '/discussfuwujilu',
			name: '服务记录评论-评论',
			component: discussfuwujilu
		}
		,{
			path: '/kaohepinggu',
			name: '考核评估',
			component: kaohepinggu
		}
		,{
			path: '/peixunwancheng',
			name: '培训完成',
			component: peixunwancheng
		}
		,{
			path: '/huodongcanjia',
			name: '活动参加',
			component: huodongcanjia
		}
		,{
			path: '/popupRemind',
			name: '弹窗提醒',
			component: popupRemind
		}
		,{
			path: '/tanshianpai',
			name: '探视安排',
			component: tanshianpai
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		, {
			path: '/exampaperlist',
			name: '考试列表',
			component: exampaperlist
		}, {
			path: '/examrecord',
			name: '考试记录',
			component: examrecord
		}, {
			path: '/examfailrecord',
			name: '错题本',
			component: examfailrecord
		}
		]
	},
	{
		path: '/gongzuorenyuanRegister',
		name: '工作人员注册',
		component: gongzuorenyuanRegister
	},
	{
		path: '/examination',
		name: '考试',
		component: examination
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
