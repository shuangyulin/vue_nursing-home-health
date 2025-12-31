import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import login from '../views/pages/login.vue'
import newsList from '@/views/pages/news/list'
import aboutusList from '@/views/pages/aboutus/list'
import aboutusDetail from '@/views/pages/aboutus/formModel'
import aboutusAdd from '@/views/pages/aboutus/formAdd'
import systemintroList from '@/views/pages/systemintro/list'
import systemintroDetail from '@/views/pages/systemintro/formModel'
import systemintroAdd from '@/views/pages/systemintro/formAdd'
import jiashuList from '@/views/pages/jiashu/list'
import jiashuDetail from '@/views/pages/jiashu/formModel'
import jiashuAdd from '@/views/pages/jiashu/formAdd'
import jiashuRegister from '@/views/pages/jiashu/register'
import jiashuCenter from '@/views/pages/jiashu/center'
import laorenList from '@/views/pages/laoren/list'
import laorenDetail from '@/views/pages/laoren/formModel'
import laorenAdd from '@/views/pages/laoren/formAdd'
import laorenRegister from '@/views/pages/laoren/register'
import laorenCenter from '@/views/pages/laoren/center'
import gongzuorenyuanList from '@/views/pages/gongzuorenyuan/list'
import gongzuorenyuanDetail from '@/views/pages/gongzuorenyuan/formModel'
import gongzuorenyuanAdd from '@/views/pages/gongzuorenyuan/formAdd'
import fuwuleixingList from '@/views/pages/fuwuleixing/list'
import fuwuleixingDetail from '@/views/pages/fuwuleixing/formModel'
import fuwuleixingAdd from '@/views/pages/fuwuleixing/formAdd'
import fuwuxinxiList from '@/views/pages/fuwuxinxi/list'
import fuwuxinxiDetail from '@/views/pages/fuwuxinxi/formModel'
import fuwuxinxiAdd from '@/views/pages/fuwuxinxi/formAdd'
import storeupList from '@/views/pages/storeup/list'
import fuwuyuyueList from '@/views/pages/fuwuyuyue/list'
import fuwuyuyueDetail from '@/views/pages/fuwuyuyue/formModel'
import fuwuyuyueAdd from '@/views/pages/fuwuyuyue/formAdd'
import jinjiqiuzhuList from '@/views/pages/jinjiqiuzhu/list'
import jinjiqiuzhuDetail from '@/views/pages/jinjiqiuzhu/formModel'
import jinjiqiuzhuAdd from '@/views/pages/jinjiqiuzhu/formAdd'
import jiankangshujuList from '@/views/pages/jiankangshuju/list'
import jiankangshujuDetail from '@/views/pages/jiankangshuju/formModel'
import jiankangshujuAdd from '@/views/pages/jiankangshuju/formAdd'
import jiankangdanganList from '@/views/pages/jiankangdangan/list'
import jiankangdanganDetail from '@/views/pages/jiankangdangan/formModel'
import jiankangdanganAdd from '@/views/pages/jiankangdangan/formAdd'
import syslogList from '@/views/pages/syslog/list'
import syslogDetail from '@/views/pages/syslog/formModel'
import syslogAdd from '@/views/pages/syslog/formAdd'
import forumList from '@/views/pages/forum/list'
import chatMessageList from '@/views/pages/chatMessage/list'
import chatMessageDetail from '@/views/pages/chatMessage/formModel'
import chatMessageAdd from '@/views/pages/chatMessage/formAdd'
import chatFriendList from '@/views/pages/chatFriend/list'
import chatFriendDetail from '@/views/pages/chatFriend/formModel'
import chatFriendAdd from '@/views/pages/chatFriend/formAdd'
import jinjijiuyuanList from '@/views/pages/jinjijiuyuan/list'
import jinjijiuyuanDetail from '@/views/pages/jinjijiuyuan/formModel'
import jinjijiuyuanAdd from '@/views/pages/jinjijiuyuan/formAdd'
import jiankangzhishiwenzhangList from '@/views/pages/jiankangzhishiwenzhang/list'
import jiankangzhishiwenzhangDetail from '@/views/pages/jiankangzhishiwenzhang/formModel'
import jiankangzhishiwenzhangAdd from '@/views/pages/jiankangzhishiwenzhang/formAdd'
import fankuiyujianyiList from '@/views/pages/fankuiyujianyi/list'
import fankuiyujianyiDetail from '@/views/pages/fankuiyujianyi/formModel'
import fankuiyujianyiAdd from '@/views/pages/fankuiyujianyi/formAdd'
import yuyuetanshiList from '@/views/pages/yuyuetanshi/list'
import yuyuetanshiDetail from '@/views/pages/yuyuetanshi/formModel'
import yuyuetanshiAdd from '@/views/pages/yuyuetanshi/formAdd'
import yingyangpeicanList from '@/views/pages/yingyangpeican/list'
import yingyangpeicanDetail from '@/views/pages/yingyangpeican/formModel'
import yingyangpeicanAdd from '@/views/pages/yingyangpeican/formAdd'
import anquanjiankongList from '@/views/pages/anquanjiankong/list'
import anquanjiankongDetail from '@/views/pages/anquanjiankong/formModel'
import anquanjiankongAdd from '@/views/pages/anquanjiankong/formAdd'
import paibanxinxiList from '@/views/pages/paibanxinxi/list'
import paibanxinxiDetail from '@/views/pages/paibanxinxi/formModel'
import paibanxinxiAdd from '@/views/pages/paibanxinxi/formAdd'
import shebeixinxiList from '@/views/pages/shebeixinxi/list'
import shebeixinxiDetail from '@/views/pages/shebeixinxi/formModel'
import shebeixinxiAdd from '@/views/pages/shebeixinxi/formAdd'
import shebeiweihuList from '@/views/pages/shebeiweihu/list'
import shebeiweihuDetail from '@/views/pages/shebeiweihu/formModel'
import shebeiweihuAdd from '@/views/pages/shebeiweihu/formAdd'
import weihuwanchengList from '@/views/pages/weihuwancheng/list'
import weihuwanchengDetail from '@/views/pages/weihuwancheng/formModel'
import weihuwanchengAdd from '@/views/pages/weihuwancheng/formAdd'
import yuangongpeixunList from '@/views/pages/yuangongpeixun/list'
import yuangongpeixunDetail from '@/views/pages/yuangongpeixun/formModel'
import yuangongpeixunAdd from '@/views/pages/yuangongpeixun/formAdd'
import kaishipeixunList from '@/views/pages/kaishipeixun/list'
import kaishipeixunDetail from '@/views/pages/kaishipeixun/formModel'
import kaishipeixunAdd from '@/views/pages/kaishipeixun/formAdd'
import peixunwanchengList from '@/views/pages/peixunwancheng/list'
import peixunwanchengDetail from '@/views/pages/peixunwancheng/formModel'
import peixunwanchengAdd from '@/views/pages/peixunwancheng/formAdd'
import kaohepingguList from '@/views/pages/kaohepinggu/list'
import kaohepingguDetail from '@/views/pages/kaohepinggu/formModel'
import kaohepingguAdd from '@/views/pages/kaohepinggu/formAdd'
import tanshianpaiList from '@/views/pages/tanshianpai/list'
import tanshianpaiDetail from '@/views/pages/tanshianpai/formModel'
import tanshianpaiAdd from '@/views/pages/tanshianpai/formAdd'
import huodongleixingList from '@/views/pages/huodongleixing/list'
import huodongleixingDetail from '@/views/pages/huodongleixing/formModel'
import huodongleixingAdd from '@/views/pages/huodongleixing/formAdd'
import wenyuhuodongList from '@/views/pages/wenyuhuodong/list'
import wenyuhuodongDetail from '@/views/pages/wenyuhuodong/formModel'
import wenyuhuodongAdd from '@/views/pages/wenyuhuodong/formAdd'
import huodongcanjiaList from '@/views/pages/huodongcanjia/list'
import huodongcanjiaDetail from '@/views/pages/huodongcanjia/formModel'
import huodongcanjiaAdd from '@/views/pages/huodongcanjia/formAdd'
import popupRemindList from '@/views/pages/popupRemind/list'
import popupRemindDetail from '@/views/pages/popupRemind/formModel'
import popupRemindAdd from '@/views/pages/popupRemind/formAdd'
import jiankangkechengList from '@/views/pages/jiankangkecheng/list'
import jiankangkechengDetail from '@/views/pages/jiankangkecheng/formModel'
import jiankangkechengAdd from '@/views/pages/jiankangkecheng/formAdd'
import fuwujiluList from '@/views/pages/fuwujilu/list'
import fuwujiluDetail from '@/views/pages/fuwujilu/formModel'
import fuwujiluAdd from '@/views/pages/fuwujilu/formAdd'
import jinjilianxirenList from '@/views/pages/jinjilianxiren/list'
import jinjilianxirenDetail from '@/views/pages/jinjilianxiren/formModel'
import jinjilianxirenAdd from '@/views/pages/jinjilianxiren/formAdd'
import yaopinleixingList from '@/views/pages/yaopinleixing/list'
import yaopinleixingDetail from '@/views/pages/yaopinleixing/formModel'
import yaopinleixingAdd from '@/views/pages/yaopinleixing/formAdd'
import yaopinxinxiList from '@/views/pages/yaopinxinxi/list'
import yaopinxinxiDetail from '@/views/pages/yaopinxinxi/formModel'
import yaopinxinxiAdd from '@/views/pages/yaopinxinxi/formAdd'
import yaopincaigouList from '@/views/pages/yaopincaigou/list'
import yaopincaigouDetail from '@/views/pages/yaopincaigou/formModel'
import yaopincaigouAdd from '@/views/pages/yaopincaigou/formAdd'
import feiyongleixingList from '@/views/pages/feiyongleixing/list'
import feiyongleixingDetail from '@/views/pages/feiyongleixing/formModel'
import feiyongleixingAdd from '@/views/pages/feiyongleixing/formAdd'
import feiyongzhangdanList from '@/views/pages/feiyongzhangdan/list'
import feiyongzhangdanDetail from '@/views/pages/feiyongzhangdan/formModel'
import feiyongzhangdanAdd from '@/views/pages/feiyongzhangdan/formAdd'
import fuwudingdanList from '@/views/pages/fuwudingdan/list'
import fuwudingdanDetail from '@/views/pages/fuwudingdan/formModel'
import fuwudingdanAdd from '@/views/pages/fuwudingdan/formAdd'
import exampaperList from '@/views/pages/exam/exampaperList'
import examination from '@/views/pages/exam/examination'
import examrecordList from '@/views/pages/exam/examrecordList'
import examfailrecord from '@/views/pages/exam/examfailrecord'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'newsList',
			component: newsList
		}
		, {
			path: 'aboutusList',
			component: aboutusList
		}, {
			path: 'aboutusDetail',
			component: aboutusDetail
		}, {
			path: 'aboutusAdd',
			component: aboutusAdd
		}
		, {
			path: 'systemintroList',
			component: systemintroList
		}, {
			path: 'systemintroDetail',
			component: systemintroDetail
		}, {
			path: 'systemintroAdd',
			component: systemintroAdd
		}
		, {
			path: 'jiashuList',
			component: jiashuList
		}, {
			path: 'jiashuDetail',
			component: jiashuDetail
		}, {
			path: 'jiashuAdd',
			component: jiashuAdd
		}
		, {
			path: 'jiashuCenter',
			component: jiashuCenter
		}
		, {
			path: 'laorenList',
			component: laorenList
		}, {
			path: 'laorenDetail',
			component: laorenDetail
		}, {
			path: 'laorenAdd',
			component: laorenAdd
		}
		, {
			path: 'laorenCenter',
			component: laorenCenter
		}
		, {
			path: 'gongzuorenyuanList',
			component: gongzuorenyuanList
		}, {
			path: 'gongzuorenyuanDetail',
			component: gongzuorenyuanDetail
		}, {
			path: 'gongzuorenyuanAdd',
			component: gongzuorenyuanAdd
		}
		, {
			path: 'fuwuleixingList',
			component: fuwuleixingList
		}, {
			path: 'fuwuleixingDetail',
			component: fuwuleixingDetail
		}, {
			path: 'fuwuleixingAdd',
			component: fuwuleixingAdd
		}
		, {
			path: 'fuwuxinxiList',
			component: fuwuxinxiList
		}, {
			path: 'fuwuxinxiDetail',
			component: fuwuxinxiDetail
		}, {
			path: 'fuwuxinxiAdd',
			component: fuwuxinxiAdd
		}
        , {
            path: 'storeupList',
            component: storeupList
        }
		, {
			path: 'fuwuyuyueList',
			component: fuwuyuyueList
		}, {
			path: 'fuwuyuyueDetail',
			component: fuwuyuyueDetail
		}, {
			path: 'fuwuyuyueAdd',
			component: fuwuyuyueAdd
		}
		, {
			path: 'jinjiqiuzhuList',
			component: jinjiqiuzhuList
		}, {
			path: 'jinjiqiuzhuDetail',
			component: jinjiqiuzhuDetail
		}, {
			path: 'jinjiqiuzhuAdd',
			component: jinjiqiuzhuAdd
		}
		, {
			path: 'jiankangshujuList',
			component: jiankangshujuList
		}, {
			path: 'jiankangshujuDetail',
			component: jiankangshujuDetail
		}, {
			path: 'jiankangshujuAdd',
			component: jiankangshujuAdd
		}
		, {
			path: 'jiankangdanganList',
			component: jiankangdanganList
		}, {
			path: 'jiankangdanganDetail',
			component: jiankangdanganDetail
		}, {
			path: 'jiankangdanganAdd',
			component: jiankangdanganAdd
		}
		, {
			path: 'syslogList',
			component: syslogList
		}, {
			path: 'syslogDetail',
			component: syslogDetail
		}, {
			path: 'syslogAdd',
			component: syslogAdd
		}
		, {
			path: 'forumList',
			component: forumList
		}
		, {
			path: 'chatMessageList',
			component: chatMessageList
		}, {
			path: 'chatMessageDetail',
			component: chatMessageDetail
		}, {
			path: 'chatMessageAdd',
			component: chatMessageAdd
		}
		, {
			path: 'chatFriendList',
			component: chatFriendList
		}, {
			path: 'chatFriendDetail',
			component: chatFriendDetail
		}, {
			path: 'chatFriendAdd',
			component: chatFriendAdd
		}
		, {
			path: 'jinjijiuyuanList',
			component: jinjijiuyuanList
		}, {
			path: 'jinjijiuyuanDetail',
			component: jinjijiuyuanDetail
		}, {
			path: 'jinjijiuyuanAdd',
			component: jinjijiuyuanAdd
		}
		, {
			path: 'jiankangzhishiwenzhangList',
			component: jiankangzhishiwenzhangList
		}, {
			path: 'jiankangzhishiwenzhangDetail',
			component: jiankangzhishiwenzhangDetail
		}, {
			path: 'jiankangzhishiwenzhangAdd',
			component: jiankangzhishiwenzhangAdd
		}
		, {
			path: 'fankuiyujianyiList',
			component: fankuiyujianyiList
		}, {
			path: 'fankuiyujianyiDetail',
			component: fankuiyujianyiDetail
		}, {
			path: 'fankuiyujianyiAdd',
			component: fankuiyujianyiAdd
		}
		, {
			path: 'yuyuetanshiList',
			component: yuyuetanshiList
		}, {
			path: 'yuyuetanshiDetail',
			component: yuyuetanshiDetail
		}, {
			path: 'yuyuetanshiAdd',
			component: yuyuetanshiAdd
		}
		, {
			path: 'yingyangpeicanList',
			component: yingyangpeicanList
		}, {
			path: 'yingyangpeicanDetail',
			component: yingyangpeicanDetail
		}, {
			path: 'yingyangpeicanAdd',
			component: yingyangpeicanAdd
		}
		, {
			path: 'anquanjiankongList',
			component: anquanjiankongList
		}, {
			path: 'anquanjiankongDetail',
			component: anquanjiankongDetail
		}, {
			path: 'anquanjiankongAdd',
			component: anquanjiankongAdd
		}
		, {
			path: 'paibanxinxiList',
			component: paibanxinxiList
		}, {
			path: 'paibanxinxiDetail',
			component: paibanxinxiDetail
		}, {
			path: 'paibanxinxiAdd',
			component: paibanxinxiAdd
		}
		, {
			path: 'shebeixinxiList',
			component: shebeixinxiList
		}, {
			path: 'shebeixinxiDetail',
			component: shebeixinxiDetail
		}, {
			path: 'shebeixinxiAdd',
			component: shebeixinxiAdd
		}
		, {
			path: 'shebeiweihuList',
			component: shebeiweihuList
		}, {
			path: 'shebeiweihuDetail',
			component: shebeiweihuDetail
		}, {
			path: 'shebeiweihuAdd',
			component: shebeiweihuAdd
		}
		, {
			path: 'weihuwanchengList',
			component: weihuwanchengList
		}, {
			path: 'weihuwanchengDetail',
			component: weihuwanchengDetail
		}, {
			path: 'weihuwanchengAdd',
			component: weihuwanchengAdd
		}
		, {
			path: 'yuangongpeixunList',
			component: yuangongpeixunList
		}, {
			path: 'yuangongpeixunDetail',
			component: yuangongpeixunDetail
		}, {
			path: 'yuangongpeixunAdd',
			component: yuangongpeixunAdd
		}
		, {
			path: 'kaishipeixunList',
			component: kaishipeixunList
		}, {
			path: 'kaishipeixunDetail',
			component: kaishipeixunDetail
		}, {
			path: 'kaishipeixunAdd',
			component: kaishipeixunAdd
		}
		, {
			path: 'peixunwanchengList',
			component: peixunwanchengList
		}, {
			path: 'peixunwanchengDetail',
			component: peixunwanchengDetail
		}, {
			path: 'peixunwanchengAdd',
			component: peixunwanchengAdd
		}
		, {
			path: 'kaohepingguList',
			component: kaohepingguList
		}, {
			path: 'kaohepingguDetail',
			component: kaohepingguDetail
		}, {
			path: 'kaohepingguAdd',
			component: kaohepingguAdd
		}
		, {
			path: 'tanshianpaiList',
			component: tanshianpaiList
		}, {
			path: 'tanshianpaiDetail',
			component: tanshianpaiDetail
		}, {
			path: 'tanshianpaiAdd',
			component: tanshianpaiAdd
		}
		, {
			path: 'huodongleixingList',
			component: huodongleixingList
		}, {
			path: 'huodongleixingDetail',
			component: huodongleixingDetail
		}, {
			path: 'huodongleixingAdd',
			component: huodongleixingAdd
		}
		, {
			path: 'wenyuhuodongList',
			component: wenyuhuodongList
		}, {
			path: 'wenyuhuodongDetail',
			component: wenyuhuodongDetail
		}, {
			path: 'wenyuhuodongAdd',
			component: wenyuhuodongAdd
		}
		, {
			path: 'huodongcanjiaList',
			component: huodongcanjiaList
		}, {
			path: 'huodongcanjiaDetail',
			component: huodongcanjiaDetail
		}, {
			path: 'huodongcanjiaAdd',
			component: huodongcanjiaAdd
		}
		, {
			path: 'popupRemindList',
			component: popupRemindList
		}, {
			path: 'popupRemindDetail',
			component: popupRemindDetail
		}, {
			path: 'popupRemindAdd',
			component: popupRemindAdd
		}
		, {
			path: 'jiankangkechengList',
			component: jiankangkechengList
		}, {
			path: 'jiankangkechengDetail',
			component: jiankangkechengDetail
		}, {
			path: 'jiankangkechengAdd',
			component: jiankangkechengAdd
		}
		, {
			path: 'fuwujiluList',
			component: fuwujiluList
		}, {
			path: 'fuwujiluDetail',
			component: fuwujiluDetail
		}, {
			path: 'fuwujiluAdd',
			component: fuwujiluAdd
		}
		, {
			path: 'jinjilianxirenList',
			component: jinjilianxirenList
		}, {
			path: 'jinjilianxirenDetail',
			component: jinjilianxirenDetail
		}, {
			path: 'jinjilianxirenAdd',
			component: jinjilianxirenAdd
		}
		, {
			path: 'yaopinleixingList',
			component: yaopinleixingList
		}, {
			path: 'yaopinleixingDetail',
			component: yaopinleixingDetail
		}, {
			path: 'yaopinleixingAdd',
			component: yaopinleixingAdd
		}
		, {
			path: 'yaopinxinxiList',
			component: yaopinxinxiList
		}, {
			path: 'yaopinxinxiDetail',
			component: yaopinxinxiDetail
		}, {
			path: 'yaopinxinxiAdd',
			component: yaopinxinxiAdd
		}
		, {
			path: 'yaopincaigouList',
			component: yaopincaigouList
		}, {
			path: 'yaopincaigouDetail',
			component: yaopincaigouDetail
		}, {
			path: 'yaopincaigouAdd',
			component: yaopincaigouAdd
		}
		, {
			path: 'feiyongleixingList',
			component: feiyongleixingList
		}, {
			path: 'feiyongleixingDetail',
			component: feiyongleixingDetail
		}, {
			path: 'feiyongleixingAdd',
			component: feiyongleixingAdd
		}
		, {
			path: 'feiyongzhangdanList',
			component: feiyongzhangdanList
		}, {
			path: 'feiyongzhangdanDetail',
			component: feiyongzhangdanDetail
		}, {
			path: 'feiyongzhangdanAdd',
			component: feiyongzhangdanAdd
		}
		, {
			path: 'fuwudingdanList',
			component: fuwudingdanList
		}, {
			path: 'fuwudingdanDetail',
			component: fuwudingdanDetail
		}, {
			path: 'fuwudingdanAdd',
			component: fuwudingdanAdd
		}
		, {
			path: 'exampaperList',
			component: exampaperList
		}, {
			path: 'examrecordList',
			component: examrecordList
		}, {
			path: 'examfailrecord',
			component: examfailrecord
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/jiashuRegister',
		component: jiashuRegister
	}
	,{
		path: '/laorenRegister',
		component: laorenRegister
	}
	, {
		path: '/examination',
		component: examination
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
