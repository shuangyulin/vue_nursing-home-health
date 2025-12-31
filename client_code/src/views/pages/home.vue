<template>
	<div>
		<div class="home_box">
			<!-- 关于我们 -->
			<div class="aboutUs_view">
				<div class="aboutUs_title"><span>{{aboutUsDetail.title}}</span></div>
				<div class="aboutUs_subtitle"><span>{{aboutUsDetail.subtitle}}</span></div>
				<div class="aboutUs_content"><div v-html="aboutUsDetail.content"></div></div>
				<div class="aboutUs_img_box">
					<img class="aboutUs_img1" :src="aboutUsDetail.picture1?$config.url + aboutUsDetail.picture1:''" alt="">
					<img class="aboutUs_img2" :src="aboutUsDetail.picture2?$config.url + aboutUsDetail.picture2:''" alt="">
					<img class="aboutUs_img3" :src="aboutUsDetail.picture3?$config.url + aboutUsDetail.picture3:''" alt="">
				</div>
				<div class="more" @click="router.push(`/index/aboutusDetail?id=${aboutUsDetail.id}`)" style="cursor: pointer">查看更多 +</div>
				<div class="aboutUs_default1"></div>
				<div class="aboutUs_default2"></div>
				<div class="aboutUs_default3"></div>
				<div class="aboutUs_default4"></div>
			</div>
			<!-- 系统简介 -->
			<div class="systemInfo_view">
				<div class="systemInfo_title"><span>{{systemInfoDetail.title}}</span></div>
				<div class="systemInfo_subtitle"><span>{{systemInfoDetail.subtitle}}</span></div>
				<div class="systemInfo_content"><div v-html="systemInfoDetail.content"></div></div>
				<div class="systemInfo_img_box">
					<img class="systemInfo_img1" :src="systemInfoDetail.picture1?$config.url + systemInfoDetail.picture1:''" alt="">
					<img class="systemInfo_img2" :src="systemInfoDetail.picture2?$config.url + systemInfoDetail.picture2:''" alt="">
					<img class="systemInfo_img3" :src="systemInfoDetail.picture3?$config.url + systemInfoDetail.picture3:''" alt="">
				</div>
				<div class="more" @click="router.push(`/index/systemintroDetail?id=${systemInfoDetail.id}`)" style="cursor: pointer">查看更多 +</div>
				<div class="systemInfo_default1"></div>
				<div class="systemInfo_default2"></div>
				<div class="systemInfo_default3"></div>
				<div class="systemInfo_default4"></div>
			</div>
			<!-- 健康知识文章首页展示 -->
			<div class="homeList_view">
				<div class="homeList_title">
                    <span>健康知识文章展示</span>
                </div>
				<div class="homeList">
					<div class="item" v-for="(item,index) in jiankangzhishiwenzhangHomeList" :key="index" @click="detailClick('jiankangzhishiwenzhang',item.id)">
						<div class="img-box">
							<img v-if="isHttp(item.tupian)" :src="item.tupian.split(',')[0]" alt="">
							<img v-else :src="item.tupian?$config.url + item.tupian.split(',')[0]:''" alt="">
						</div>
						<div class="content-box">
							<div class="title">
								{{item.biaoti}}
							</div>
							<div class="statistic">
								<div class="collect">
									<span class="iconfont icon-likeline4"></span>
									<div class="num">{{item.storeupNumber}}</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<div class="homeList_more_view" @click="moreClick('jiankangzhishiwenzhang')">
					<span class="homeList_more_text">查看更多 +</span>
				</div>
			</div>
			<!-- 活动通知 -->
			<div class="newsList_view">
				<div class="ntitle"> <div class="n2">News Information</div> <div class="n1">活动通知</div> </div>
				
				    <div class="nlist">
				         <ul> 
				        <li v-for="(item,index) in newsList" :key="index" @click="newsDetailClick(item)">
				          
				          <div class="tim"><div class="t1">{{moment(item.addtime).format('DD')}}</div><div class="t2">{{moment(item.addtime).format('YYYY-MM-DD')}}</div></div>
				          
				          <div class="infobox">
				            <div class="nam">{{item.title}}</div>
				            <div class="info">{{item.introduction}}</div>
				          </div>
				          
				        </li>
				         </ul> 
				    </div>
				
				<div class="nmore" @click="moreClick('news')" style="cursor:pointer"><span>查看更多+</span></div>
			</div>

			<div class="appendBox1"></div>
		</div>
		<formModel ref="newsFormModelRef"></formModel>
	</div>
</template>

<script setup>
	import {
		ref,
		getCurrentInstance
	} from 'vue';
	import moment from 'moment'
	import {
		useRouter
	} from 'vue-router';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const router = useRouter()
	//关于我们
	const aboutUsDetail = ref({})
	const getAboutUs = () => {
		context?.$http({
			url: 'aboutus/detail/1',
			method: 'get',
		}).then(res=>{
			aboutUsDetail.value = res.data.data
		})
	}
	//系统简介
	const systemInfoDetail = ref({})
	const getSystemInfo = () => {
		context?.$http({
			url: 'systemintro/detail/1',
			method: 'get',
		}).then(res=>{
			systemInfoDetail.value = res.data.data
		})
	}
	//健康知识文章首页展示
	const jiankangzhishiwenzhangHomeList = ref([])
	const getjiankangzhishiwenzhangHomeList = () => {
		let params = {
			page: 1,
			limit: 4
		}
		context?.$http({
			url: 'jiankangzhishiwenzhang/list',
			method: 'get',
			params: params
		}).then(res => {
			jiankangzhishiwenzhangHomeList.value = res.data.data.list
			jiankangzhishiwenzhangHomeList.value.forEach(item=>{
				if(!isHttp(item.tupian)){
					item.imgUrls = item.tupian.split(',').map(item=>context.$config.url+item)
				}
			})
		})
	}
	//活动通知弹窗
	import formModel from './news/formModel'
	const newsFormModelRef = ref(null)
	//活动通知
	const newsList = ref([])
	const getNewsList = () => {
		context?.$http({
			url: 'news/list',
			method: 'get',
			params:{
				page:1,
				limit: 6
			}
		}).then(res=>{
			newsList.value = res.data.data.list
			newsList.value.forEach(item=>{
				if(!isHttp(item.picture)){
					item.imgUrl=context.$config.url+item.picture.split(',')[0]
				}
			})
		})
	}
	const newsDetailClick = (item) => {
		if (item && item.id){
			newsFormModelRef.value.init(item.id)
		}
	}
	//判断图片链接是否带http
	const isHttp = (str) => {
        return str && str.substr(0,4)=='http';
    }
	//跳转详情
	const detailClick = (table,id) => {
		router.push(`/index/${table}Detail?id=${id}`)
	}
	const moreClick = (table) => {
		router.push(`/index/${table}List`)
	}
	const init = () => {
		getAboutUs()
		getSystemInfo()
		//健康知识文章首页展示
		getjiankangzhishiwenzhangHomeList()
		//活动通知
		getNewsList()
	}
	init()
</script>

<style lang="scss">
	.home_box {
	}

	.aboutUs_view {
		.aboutUs_title {
		}

		.aboutUs_subtitle {
		}
		.aboutUs_content {
		}
		.aboutUs_img_box {
			.aboutUs_img1 {
			}

			.aboutUs_img2 {
			}

			.aboutUs_img3 {
			}
		}
		// 自定义盒子一
		.aboutUs_default1 {
			margin: 0 auto;
			background: #d5a1b1;
			display: none;
			width: 100px;
			height: 100px;
		}
		// 自定义盒子二
		.aboutUs_default2 {
			margin: 0 auto;
			background: #d5a1b1;
			display: none;
			width: 100px;
			height: 100px;
		}
		// 自定义盒子三
		.aboutUs_default3 {
			margin: 0 auto;
			background: #d5a1b1;
			display: none;
			width: 100px;
			height: 100px;
		}
		// 自定义盒子四
		.aboutUs_default4 {
			margin: 0 auto;
			background: #d5a1b1;
			display: none;
			width: 100px;
			height: 100px;
		}
	}
	.systemInfo_view {
		.systemInfo_title {
		}

		.systemInfo_subtitle {
		}
		.systemInfo_content {
		}
		.systemInfo_img_box {
			.systemInfo_img1 {
			}

			.systemInfo_img2 {
			}

			.systemInfo_img3 {
			}
		}
		// 自定义盒子一
		.systemInfo_default1 {
			margin: 0 auto;
			background: #d5a1b1;
			display: none;
			width: 100px;
			height: 100px;
		}
		// 自定义盒子二
		.systemInfo_default2 {
			margin: 0 auto;
			background: #d5a1b1;
			display: none;
			width: 100px;
			height: 100px;
		}
		// 自定义盒子三
		.systemInfo_default3 {
			margin: 0 auto;
			background: #d5a1b1;
			display: none;
			width: 100px;
			height: 100px;
		}
		// 自定义盒子四
		.systemInfo_default4 {
			margin: 0 auto;
			background: #d5a1b1;
			display: none;
			width: 100px;
			height: 100px;
		}
	}
	// 推荐
	.recomList_view {
		.recomList_title {
		}
		// list
		// list
		// animation
		.animation_box {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box:hover {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			-webkit-perspective: 1000px;
			perspective: 1000px;
			transition: 0.3s;
		}
		.animation_box img {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box img:hover {
			transform: rotate(0deg) scale(1.05) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			-webkit-perspective: 1000px;
			perspective: 1000px;
			transition: 0.3s;
		}
		// animation
		// 更多
		.recommend_more_view {
			.recommend_more_text {
			}
		}
	}
	// 推荐
	// 新闻资讯
	.newsList_view {

		.newsList_title {
		}
		// list
		.news_list_one {
			display: flex;
			flex-wrap: wrap;
			.news_item {
				box-shadow: 0 4px 6px rgba(0,0,0,.3);
				margin: 0 10px 10px;
				background: #fff;
				display: flex;
				width: calc(33% - 20px);
				align-items: center;
				.news_img_box {
					width: 40%;
					font-size: 0;
					.news_img {
						object-fit: cover;
						width: 100%;
						height: 200px;
					}
				}
				.news_content {
					margin: 0 0 0 20px;
					width: calc(60% - 20px);
					.news_title {
						font-weight: bold;
						font-size: 20px;
					}
					.news_text {
						font-size: 14px;
						line-height: 1.5;
					}
					.news_time {
						color: #999;
						width: 100%;
						text-align: right;
					}
				}
			}
		}
		// list
		// animation
		.animation_box {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box:hover {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			-webkit-perspective: 1000px;
			perspective: 1000px;
			transition: 0.3s;
		}
		.animation_box img {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box img:hover {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			-webkit-perspective: 1000px;
			perspective: 1000px;
			transition: 0.3s;
		}
		// animation
		// 更多
		.news_more_view {
			.news_more_text {
			}
			.el-icon {
			}
		}
	}
	// 新闻资讯
	// 首页展示
	.homeList_view {

		.homeList_title {
		}
		// list
		// list
		// animation
		.animation_box {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box:hover {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			-webkit-perspective: 1000px;
			perspective: 1000px;
			transition: 0.3s;
		}
		.animation_box img {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			z-index: initial;
		}
		.animation_box img:hover {
			transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			-webkit-perspective: 1000px;
			perspective: 1000px;
			transition: 0.3s;
		}
		// animation
		// 更多
		.homeList_more_view {
			cursor: pointer;
			.homeList_more_text {
			}
		}
	}
	// 首页展示
</style>
<style>
.home_box{
    width: 100%;
    margin: 0px auto;
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
}
.home_box .appendBox1{
    width: 100%;
    height:0px;
    background:#f00;
    order:5;
}
/* 总盒子 */
.aboutUs_view {
    width: 100%;
    margin:50px auto 50px;
    padding: 0 16%;
    background:#fff;
    border-width: 0px;
    border-style: solid;
    border-color: var(--theme2-color50);
    position:relative;
    order: 3;
    display: block;
    text-align: center;
}
/* 标题 */
.aboutUs_view .aboutUs_title{
    display: inline-block;
    width: 100%;
    font-size: 32px;
    color: #333;
    font-weight:600;
    height: 48px;
    background:#fff;
    line-height: 48px;
    padding:0 20px;
}
/* 副标题 */
.aboutUs_view .aboutUs_subtitle{
    display: none;
    width: auto;
    font-size: 14px;
    color: #888;
    margin-left: 5px;
}
/* 内容 */
.aboutUs_view .aboutUs_content{
    width: calc(100% - 300px);
    padding: 0px;
    font-size: 16px;
    color: rgb(102, 102, 102);
    line-height: 30px;
    height: 240px;
    overflow:hidden;
    text-align: left;
    float:right;
    margin:20px 0px 0 0;
}
.aboutUs_view .aboutUs_img_box{
    display: inline-block;
    width: 260px; 
    height: 240px;
    float:left;
    margin: 20px 0 0;
}
.aboutUs_view .aboutUs_img_box .aboutUs_img1{
    width: 100%; 
    height: 100%;
    object-fit:cover;
}
.aboutUs_view .aboutUs_img_box .aboutUs_img2{
    display: none;
}
.aboutUs_view .aboutUs_img_box .aboutUs_img3{
    display: none;
}
/* 自定义盒子 */
.aboutUs_view .aboutUs_default1{
    width: 100px;
    height: 100px;
    background: rgb(213, 161, 177);
    margin: 0px auto;
    display: none;
}

/* 查看更多 */
.aboutUs_view .more{
    width: auto;
    cursor: pointer;
    display: inline-block;
    background:var(--theme);
    padding:5px 10px;
    font-size: 16px;
    color:#fff;
    order:11;
}
/* 总盒子 */
.systemInfo_view {
    width: 100%;
    margin:50px auto 0;
    padding: 0 16%;
    background:#fff;
    border-width: 0px;
    border-style: solid;
    border-color: var(--theme2-color50);
    position:relative;
    order: 6;
    display: block;
    text-align: center;
}
/* 标题 */
.systemInfo_view .systemInfo_title{
    display: inline-block;
    width: 100%;
    font-size: 32px;
    color: #333;
    font-weight:600;
    height: 48px;
    background:#fff;
    line-height: 48px;
    padding:0 20px;
}
/* 副标题 */
.systemInfo_view .systemInfo_subtitle{
    display: none;
    width: auto;
    font-size: 14px;
    color: #888;
    margin-left: 5px;
}
/* 内容 */
.systemInfo_view .systemInfo_content{
    width: calc(100% - 300px);
    padding: 0px;
    font-size: 16px;
    color: rgb(102, 102, 102);
    line-height: 30px;
    height: 240px;
    overflow:hidden;
    text-align: left;
    float:right;
    margin:20px 0px 0 0;
}
.systemInfo_view .systemInfo_img_box{
    display: inline-block;
    width: 260px; 
    height: 240px;
    float:left;
    margin: 20px 0 0;
}
.systemInfo_view .systemInfo_img_box .systemInfo_img1{
    width: 100%; 
    height: 100%;
    object-fit:cover;
}
.systemInfo_view .systemInfo_img_box .systemInfo_img2{
    display: none;
}
.systemInfo_view .systemInfo_img_box .systemInfo_img3{
    display: none;
}
/* 自定义盒子 */
.systemInfo_view .systemInfo_default1{
    width: 100px;
    height: 100px;
    background: rgb(213, 161, 177);
    margin: 0px auto;
    display: none;
}

/* 查看更多 */
.systemInfo_view .more{
    width: auto;
    cursor: pointer;
    display: inline-block;
    background:var(--theme);
    padding:5px 10px;
    font-size: 16px;
    color:#fff;
    order:11;
}
/* 总盒子 */
.homeList_view{
    width: 100%;
    margin: 20px auto 0;
    padding: 15px 16%;
    background:#fff;
    border-width: 0px;
    border-style: solid;
    border-color: var(--theme2-color50);
    position:relative;
    order: 2;
    display:flex;
    flex-wrap:wrap;
    justify-content:space-between;
    align-items: flex-start;
    align-content: flex-start;
}
/* 标题 */
.homeList_view .homeList_title{
    width: 101%;
    border-width: 0 0 0px;
    border-style: solid;
    border-color: var(--theme2-color);
    margin: 0 0 20px;
    text-align:center;
}
.homeList_view .homeList_title span{
    display:inline-block;
    font-size:32px;
    color:#333;
    font-weight:600;
    padding-bottom:10px;
    border-bottom:0px solid var(--theme2-color);
}

/* 分类 */
.homeList_view .categoryList{
    width: 220px;
    background: #222;
    display: block;
    flex-wrap: wrap;
    margin-right:40px;
    order:1;
    border:0;
}
.homeList_view .categoryList .item{
    background: none;
    line-height:60px;
    color:#fff;
    text-align: center;
    margin:0 0 0px;
    cursor:pointer;
    font-size: 15px;
    border-bottom: 1px solid rgba(255,255,255,.3);
}
.homeList_view .categoryList .item:last-child{
    border-bottom:none;
}
.homeList_view .categoryList .item:hover{
    background:var(--theme-color);
    color:#fff;
}
.homeList_view .categoryList .item.active{
    background:var(--theme-color);
    color:#fff;
}

/* 样式七 总盒子 */
.homeList_view .homeList{
    width: calc(100% - 240px);
    margin: 0;
    display: flex;
    flex-wrap: wrap;
    justify-content:flex-start;
    order:2;
    flex:1;
}
.homeList_view .homeList .item{
    width: calc(50% - 20px);
    margin: 0px 0px 20px 20px;
    padding:20px;
    background: none;
    cursor: pointer;
    overflow:hidden;
    position:relative;
    display:flex;
    flex-wrap:wrap;
    box-shadow: inset 0 0 0 5px #f7f6f6;
    justify-content:space-between;
}
.homeList_view .homeList .item::before,.homeList_view .homeList .item::after {
    box-sizing: inherit;
    content: '';
    position: absolute;
    width: 100%;
    height: 100%;
    top: 0;
    left: 0;
}
.homeList_view .homeList .item::before {
    border-top: 5px solid var(--theme);
    border-bottom: 5px solid var(--theme);
    -webkit-transform: scale3d(0,1,1);
    transform: scale3d(0,1,1);
    -webkit-transform-origin: left;
    transform-origin: left
}
.homeList_view .homeList .item::after {
    border-left: 5px solid var(--theme);
    border-right: 5px solid var(--theme);
    -webkit-transform: scale3d(1,0,1);
    transform: scale3d(1,0,1);
    -webkit-transform-origin: bottom;
    transform-origin: bottom
}
.homeList_view .homeList .item:hover::before,.homeList_view .homeList .item:hover::after {
    -webkit-transform: scale3d(1,1,1);
    transform: scale3d(1,1,1);
    transition: -webkit-transform 0.4s;
    transition: transform 0.4s;
    transition: transform 0.4s,-webkit-transform 0.4s
}

.homeList_view .homeList .item .img-box{
    width: 200px;
    height: 168px;
    overflow: hidden;
    margin: 0px;
    text-align:center;
}
.homeList_view .homeList .item .img-box img{
    width: 100%;
    height: 100%;
    object-fit: cover;
}
.homeList_view .homeList .item .content-box{
    width: calc(100% - 220px);
}

.homeList_view .homeList .item .content-box .title{
    width: 100%;
    line-height: 24px;
    white-space:nowrap;
    overflow:hidden;
    text-overflow:ellipsis;
}
.homeList_view .homeList .item:hover .content-box .title{
    color: #000;
}
.homeList_view .homeList .item .content-box .price{
    width: 100%;
    text-align:left;
    color: #f00;
    font-size:16px;
}
.homeList_view .homeList .item:hover .content-box .price{
}
.homeList_view .homeList .item .content-box .statistic{
    width: 100%;
    display: flex;
    align-items: center;
    justify-content: flex-start;
    margin:10px 0 0;
}
.homeList_view .homeList .item:hover .content-box .statistic{
    color: #000;
}
.homeList_view .homeList .item .content-box .statistic .iconfont{
    color: inherit;
    margin: 0px 4px 0px 0px;
}
.homeList_view .homeList .item .content-box .statistic .num{
    color: inherit;
}
.homeList_view .homeList .item .content-box .statistic .like{
    display: flex;
    align-items: center;
    color: inherit;
    font-size: 16px;
    margin: 0px 10px 0px 0px;
}
.homeList_view .homeList .item .content-box .statistic .collect{
    display: flex;
    align-items: center;
    color: inherit;
    font-size: 16px;
    margin: 0px 10px 0px 0px;
}
.homeList_view .homeList .item .content-box .statistic .clickNum{
    display: flex;
    align-items: center;
    color: inherit;
    font-size: 16px;
    margin: 0px 10px 0px 0px;
}

/* 查看更多 */
.homeList_view .homeList_more_view{
    width: 100%;
    margin: 0px;
    z-index:999;
    text-align:center;
    cursor:pointer;
    order:11;
}
.homeList_view .homeList_more_view span{
    display: inline-block;
    background:var(--theme);
    padding:5px 10px;
    font-size: 16px;
    color:#fff;
}
.newsList_view .news_more_view .el-icon-d-arrow-right{
}

/* 总盒子 */
.newsList_view {
    width: 100%;
    margin:20px 0px 0;
    padding: 0 16% 120px;
    background:url(http://clfile.zggen.cn/20241219/92aae42c463d48bd947f23e977b6ede8.jpg) no-repeat center top / cover;
    overflow: hidden;
    position:relative;
    order: 5;
    display:block;
}
.newsList_view:before {
    content: "";
    display: block;
    width: 1100px;
    height: 92px;
    background: url(http://clfile.zggen.cn/20241219/9cf7afb259b14d2b87108552ea885a27.png) no-repeat center top;
    margin: 0 auto;
}
.newsList_view:after {
    content: "";
    display: block;
    width: 1100px;
    height: 92px;
    background: url(http://clfile.zggen.cn/20241219/9cf7afb259b14d2b87108552ea885a27.png) no-repeat center top;
    position: absolute;
    bottom: 0;
    left: 50%;
    transform: translateX(-50%) rotate(180deg);
}

/* 自定义 start*/
.newsList_view .ntitle{
    position: absolute;
    top: 0;
    left: 10%;
    width: 80%;
    margin: 20px 0 20px;
    z-index:999;
    text-align:center;
}
.newsList_view .ntitle .n1{
    display:inline-block;
    font-size:32px;
    color:#333;
    font-weight:600;
    padding-bottom:10px;
}
.newsList_view .ntitle .n2{
    display:none;
    font-size: 18px;
    line-height:30px;
    color:#888;
    margin-left:5px;
}

.newsList_view .nlist{
    width: 100%;
    margin:80px auto 0;
}
.newsList_view .nlist ul{
    margin:0;
    padding:0;
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
}
.newsList_view .nlist ul li{
    width: 48%;
    text-align: left;
    background:#fff;
    border: 0px dashed #aaa;
    cursor:pointer;
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    margin:0 0 30px;
    padding:20px;
}
.newsList_view .nlist ul li:hover {
    background:var(--theme);
}
.newsList_view .nlist ul li:last-child{
    border-bottom: none;
}
.newsList_view .nlist ul li .tim {
    display: flex;
    flex-wrap: wrap;
    width: 80px;
}
.newsList_view .nlist ul li .tim .t1 {
    width: 100%;
    text-align: center;
    font-size: 48px;
    line-height: 1;
}
.newsList_view .nlist ul li:hover .tim .t1 {
    color:#fff;
}
.newsList_view .nlist ul li .tim .t2 {
    width: 100%;
    text-align: center;
    line-height: 30px;
    font-size: 14px;
    color:#fff;
    background:var(--theme);
}
.newsList_view .nlist ul li:hover .tim .t2 {
    color:var(--theme);
    background:#fff;
}
.newsList_view .nlist ul li .infobox {
    width: calc(100% - 110px);
    flex: 1;
    padding:0 20px 20px;
}
.newsList_view .nlist ul li .infobox .nam {
    font-size: 16px;
    font-weight: 600;
}
.newsList_view .nlist ul li:hover .infobox .nam {
    color:#fff;
}
.newsList_view .nlist ul li:hover .infobox .nam{
    color:#fff;
}
.newsList_view .nlist ul li .infobox .info {
    font-size: 15px;
    color: #888;
    line-height: 24px;
    height:48px;
    overflow:hidden;
    margin-top: 5px;
}
.newsList_view .nlist ul li:hover .infobox .info {
    color:#ddd;
}

/* 更多 */
.newsList_view .nmore{
    position: absolute;
    bottom: 40px;
    left: 10%;
    width: 80%;
    margin: 0px;
    z-index:999;
    text-align:center;
    cursor:pointer;
}
.newsList_view .nmore span{
    display: inline-block;
    background:var(--theme);
    padding:5px 10px;
    font-size: 16px;
    color:#fff;
}
/* 自定义 end*/

/* 首页新闻详情 */
.news-detail-dialog{
    --el-dialog-width: 60%;
}
.news-detail-dialog .news_detail{
}
.news-detail-dialog .news_detail .news_detail_title{
    font-size: 22px;
    font-weight: 600;
}
.news-detail-dialog .news_detail .news_detail_time{
    width: 100%;
    text-align: right;
    margin: 10px 0;
    font-size: 14px;
    color: #999;
}
.news-detail-dialog .news_detail .news_detail_content{
    width: 100%;
    font-size: 15px;
    line-height: 24px;
}

</style>