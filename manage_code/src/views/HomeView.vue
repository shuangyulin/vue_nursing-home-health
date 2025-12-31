<template>
	<div class="home_view">
		<div class="projectTitle">欢迎使用 {{projectName}}</div>
		<div class="count_list">
			<el-collapse-transition v-if="btnAuth('fuwuyuyue','首页总数')">
				<el-card v-show="countTypeList.closefuwuyuyueCountType" class="card_view count-item">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								服务预约
							</div>
							<div class="card_head_right">
								<el-icon @click="countTypeClick('hiddenfuwuyuyueCountType')" class="showIcons"
									:class="countTypeList.hiddenfuwuyuyueCountType?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="countTypeClick('closefuwuyuyueCountType')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="count_item" v-show="countTypeList.hiddenfuwuyuyueCountType">
							<div class="count_title">服务预约总数</div>
							<div class="count_num">{{fuwuyuyueCount}}</div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
			<el-collapse-transition v-if="btnAuth('jinjiqiuzhu','首页总数')">
				<el-card v-show="countTypeList.closejinjiqiuzhuCountType" class="card_view count-item">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								紧急求助
							</div>
							<div class="card_head_right">
								<el-icon @click="countTypeClick('hiddenjinjiqiuzhuCountType')" class="showIcons"
									:class="countTypeList.hiddenjinjiqiuzhuCountType?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="countTypeClick('closejinjiqiuzhuCountType')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="count_item" v-show="countTypeList.hiddenjinjiqiuzhuCountType">
							<div class="count_title">紧急求助总数</div>
							<div class="count_num">{{jinjiqiuzhuCount}}</div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
			<el-collapse-transition v-if="btnAuth('jiankangshuju','首页总数')">
				<el-card v-show="countTypeList.closejiankangshujuCountType" class="card_view count-item">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								健康数据
							</div>
							<div class="card_head_right">
								<el-icon @click="countTypeClick('hiddenjiankangshujuCountType')" class="showIcons"
									:class="countTypeList.hiddenjiankangshujuCountType?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="countTypeClick('closejiankangshujuCountType')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="count_item" v-show="countTypeList.hiddenjiankangshujuCountType">
							<div class="count_title">健康数据总数</div>
							<div class="count_num">{{jiankangshujuCount}}</div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
			<el-collapse-transition v-if="btnAuth('fuwudingdan','首页总数')">
				<el-card v-show="countTypeList.closefuwudingdanCountType" class="card_view count-item">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								服务订单
							</div>
							<div class="card_head_right">
								<el-icon @click="countTypeClick('hiddenfuwudingdanCountType')" class="showIcons"
									:class="countTypeList.hiddenfuwudingdanCountType?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="countTypeClick('closefuwudingdanCountType')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="count_item" v-show="countTypeList.hiddenfuwudingdanCountType">
							<div class="count_title">服务订单总数</div>
							<div class="count_num">{{fuwudingdanCount}}</div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
		</div>
		<div class="card_list">
			<el-collapse-transition v-if="btnAuth('fuwuyuyue','首页统计')">
				<el-card v-show="cardTypeList.closefuwuyuyueChartType1" class="card_view chart-item">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								服务预约
							</div>
							<div class="card_head_right">
								<el-icon @click="cardTypeClick('hiddenfuwuyuyueChartType1')" class="showIcons"
										 :class="cardTypeList.hiddenfuwuyuyueChartType1?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="cardTypeClick('closefuwuyuyueChartType1')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="card_item" v-show="cardTypeList.hiddenfuwuyuyueChartType1">
							<div id="fuwuyuyuefuwumingchengEchart1" class="Echart" style="width: 100%;height: 400px;"></div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
			<el-collapse-transition v-if="btnAuth('jinjiqiuzhu','首页统计')">
				<el-card v-show="cardTypeList.closejinjiqiuzhuChartType1" class="card_view chart-item">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								紧急求助
							</div>
							<div class="card_head_right">
								<el-icon @click="cardTypeClick('hiddenjinjiqiuzhuChartType1')" class="showIcons"
										 :class="cardTypeList.hiddenjinjiqiuzhuChartType1?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="cardTypeClick('closejinjiqiuzhuChartType1')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="card_item" v-show="cardTypeList.hiddenjinjiqiuzhuChartType1">
							<div id="jinjiqiuzhulaorenEchart1" class="Echart" style="width: 100%;height: 400px;"></div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
			<el-collapse-transition v-if="btnAuth('jiankangshuju','首页统计')">
				<el-card v-show="cardTypeList.closejiankangshujuChartType1" class="card_view chart-item">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								健康数据
							</div>
							<div class="card_head_right">
								<el-icon @click="cardTypeClick('hiddenjiankangshujuChartType1')" class="showIcons"
										 :class="cardTypeList.hiddenjiankangshujuChartType1?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="cardTypeClick('closejiankangshujuChartType1')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="card_item" v-show="cardTypeList.hiddenjiankangshujuChartType1">
							<div id="jiankangshujushengaoEchart1" class="Echart" style="width: 100%;height: 400px;"></div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
			<el-collapse-transition v-if="btnAuth('jiankangshuju','首页统计')">
				<el-card v-show="cardTypeList.closejiankangshujuChartType2" class="card_view chart-item">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								健康数据
							</div>
							<div class="card_head_right">
								<el-icon @click="cardTypeClick('hiddenjiankangshujuChartType2')" class="showIcons"
										 :class="cardTypeList.hiddenjiankangshujuChartType2?'showIcons2':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="cardTypeClick('closejiankangshujuChartType2')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="card_item" v-show="cardTypeList.hiddenjiankangshujuChartType2">
							<div id="jiankangshujutizhongEchart2" class="Echart" style="width: 100%;height: 400px;"></div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
			<el-collapse-transition v-if="btnAuth('jiankangshuju','首页统计')">
				<el-card v-show="cardTypeList.closejiankangshujuChartType3" class="card_view chart-item">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								健康数据
							</div>
							<div class="card_head_right">
								<el-icon @click="cardTypeClick('hiddenjiankangshujuChartType3')" class="showIcons"
										 :class="cardTypeList.hiddenjiankangshujuChartType3?'showIcons3':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="cardTypeClick('closejiankangshujuChartType3')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="card_item" v-show="cardTypeList.hiddenjiankangshujuChartType3">
							<div id="jiankangshujuxueyaEchart3" class="Echart" style="width: 100%;height: 400px;"></div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
			<el-collapse-transition v-if="btnAuth('jiankangshuju','首页统计')">
				<el-card v-show="cardTypeList.closejiankangshujuChartType4" class="card_view chart-item">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								健康数据
							</div>
							<div class="card_head_right">
								<el-icon @click="cardTypeClick('hiddenjiankangshujuChartType4')" class="showIcons"
										 :class="cardTypeList.hiddenjiankangshujuChartType4?'showIcons4':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="cardTypeClick('closejiankangshujuChartType4')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="card_item" v-show="cardTypeList.hiddenjiankangshujuChartType4">
							<div id="jiankangshujuxuetangEchart4" class="Echart" style="width: 100%;height: 400px;"></div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
			<el-collapse-transition v-if="btnAuth('fuwudingdan','首页统计')">
				<el-card v-show="cardTypeList.closefuwudingdanChartType1" class="card_view chart-item">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								服务订单
							</div>
							<div class="card_head_right">
								<el-icon @click="cardTypeClick('hiddenfuwudingdanChartType1')" class="showIcons"
										 :class="cardTypeList.hiddenfuwudingdanChartType1?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="cardTypeClick('closefuwudingdanChartType1')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="card_item" v-show="cardTypeList.hiddenfuwudingdanChartType1">
							<div id="fuwudingdanfuwumingchengEchart1" class="Echart" style="width: 100%;height: 400px;"></div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
		</div>
	</div>
</template>

<script setup>
	import {
		inject,
		nextTick,
		ref,
		getCurrentInstance
	} from 'vue';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const projectName = context.$project.projectName
	const countTypeList = ref({
	})
	const getCountList=()=>{
		countTypeList.value.closefuwuyuyueCountType = true
		countTypeList.value.hiddenfuwuyuyueCountType = true
		if(btnAuth('fuwuyuyue','首页总数')){
			getfuwuyuyueCount()
		}
		countTypeList.value.closejinjiqiuzhuCountType = true
		countTypeList.value.hiddenjinjiqiuzhuCountType = true
		if(btnAuth('jinjiqiuzhu','首页总数')){
			getjinjiqiuzhuCount()
		}
		countTypeList.value.closejiankangshujuCountType = true
		countTypeList.value.hiddenjiankangshujuCountType = true
		if(btnAuth('jiankangshuju','首页总数')){
			getjiankangshujuCount()
		}
		countTypeList.value.closefuwudingdanCountType = true
		countTypeList.value.hiddenfuwudingdanCountType = true
		if(btnAuth('fuwudingdan','首页总数')){
			getfuwudingdanCount()
		}
	}
	const fuwuyuyueCount = ref(0)
	const getfuwuyuyueCount = () => {
		context?.$http({
			url:'fuwuyuyue/count',
			method: 'get'
		}).then(res=>{
			fuwuyuyueCount.value = res.data.data
		})
	}
	const jinjiqiuzhuCount = ref(0)
	const getjinjiqiuzhuCount = () => {
		context?.$http({
			url:'jinjiqiuzhu/count',
			method: 'get'
		}).then(res=>{
			jinjiqiuzhuCount.value = res.data.data
		})
	}
	const jiankangshujuCount = ref(0)
	const getjiankangshujuCount = () => {
		context?.$http({
			url:'jiankangshuju/count',
			method: 'get'
		}).then(res=>{
			jiankangshujuCount.value = res.data.data
		})
	}
	const fuwudingdanCount = ref(0)
	const getfuwudingdanCount = () => {
		context?.$http({
			url:'fuwudingdan/count',
			method: 'get'
		}).then(res=>{
			fuwudingdanCount.value = res.data.data
		})
	}
	const countTypeClick = (e) => {
		countTypeList.value[e] = !countTypeList.value[e]
	}
	//权限验证
	const btnAuth = (e,a)=>{
		return context?.$toolUtil.isAuth(e,a)
	}
	let echarts = inject("echarts")
	const cardTypeClick = (e) =>{
		cardTypeList.value[e] = !cardTypeList.value[e]
		setTimeout(()=>{
			getCardList()
		},1000)
	}
	const cardTypeList = ref({
		closefuwuyuyueChartType1: true,
		hiddenfuwuyuyueChartType1: true,
		closejinjiqiuzhuChartType1: true,
		hiddenjinjiqiuzhuChartType1: true,
		closejiankangshujuChartType1: true,
		hiddenjiankangshujuChartType1: true,
		closejiankangshujuChartType2: true,
		hiddenjiankangshujuChartType2: true,
		closejiankangshujuChartType3: true,
		hiddenjiankangshujuChartType3: true,
		closejiankangshujuChartType4: true,
		hiddenjiankangshujuChartType4: true,
		closefuwudingdanChartType1: true,
		hiddenfuwudingdanChartType1: true,
	})
	const getCardList = () => {
		if(btnAuth('fuwuyuyue','首页统计')){
			getfuwuyuyueChart1()
		}
		if(btnAuth('jinjiqiuzhu','首页统计')){
			getjinjiqiuzhuChart1()
		}
		if(btnAuth('jiankangshuju','首页统计')){
			getjiankangshujuChart1()
		}
		if(btnAuth('jiankangshuju','首页统计')){
			getjiankangshujuChart2()
		}
		if(btnAuth('jiankangshuju','首页统计')){
			getjiankangshujuChart3()
		}
		if(btnAuth('jiankangshuju','首页统计')){
			getjiankangshujuChart4()
		}
		if(btnAuth('fuwudingdan','首页统计')){
			getfuwudingdanChart1()
		}
	}
	import '@/assets/js/echarts-theme'
	const getfuwuyuyueChart1 = () => {
		nextTick(()=>{
			var fuwumingchengEchart1 = echarts.init(document.getElementById("fuwuyuyuefuwumingchengEchart1"),'theme');
			context?.$http({
				url: "fuwuyuyue/group/fuwumingcheng",
				method: "get",
			}).then(obj=>{
				let res = obj.data.data
				let xAxis = [];
				let yAxis = [];
				let dataList = []
				for(let i=0;i<res.length;i++){
				    xAxis.push(res[i].fuwumingcheng);
				    yAxis.push(parseFloat((res[i].total)));
					dataList.push({
				        value: parseFloat((res[i].total)),
				        name: res[i].fuwumingcheng
				    })
				}
				var option = {};
				option = {
    title: {
        text: '服务预约统计',
        left: 'center'
    },
    tooltip: {
        trigger: 'item',
        formatter: '{b} : {c}'
    },
    xAxis: {
        data: xAxis,
        type: 'category',
    },
    yAxis: {
        type: 'value'
    },
    series:{
        data: yAxis,
        type: 'bar'
    }
}

				fuwumingchengEchart1.clear()
				// 使用刚指定的配置项和数据显示图表。
				fuwumingchengEchart1.setOption(option);
				//根据窗口的大小变动图表
				fuwumingchengEchart1.resize();
			})
		})
	}
	const getjinjiqiuzhuChart1 = () => {
		nextTick(()=>{
			var laorenEchart1 = echarts.init(document.getElementById("jinjiqiuzhulaorenEchart1"),'theme');
			context?.$http({
				url: "jinjiqiuzhu/group/laoren",
				method: "get",
			}).then(obj=>{
				let res = obj.data.data
				let xAxis = [];
				let yAxis = [];
				let dataList = []
				for(let i=0;i<res.length;i++){
				    xAxis.push(res[i].laoren);
				    yAxis.push(parseFloat((res[i].total)));
					dataList.push({
				        value: parseFloat((res[i].total)),
				        name: res[i].laoren
				    })
				}
				var option = {};
				option = {
    title: {
        text: '紧急求助统计',
        left: 'center'
    },
    tooltip: {
        trigger: 'item',
        formatter: '{b} : {c}'
    },
    xAxis: {
        data: xAxis,
        type: 'category',
    },
    yAxis: {
        type: 'value'
    },
    series:{
        data: yAxis,
        type: 'line'
    }
}
				laorenEchart1.clear()
				// 使用刚指定的配置项和数据显示图表。
				laorenEchart1.setOption(option);
				//根据窗口的大小变动图表
				laorenEchart1.resize();
			})
		})
	}
	const getjiankangshujuChart1 = () => {
		nextTick(()=>{
			var shengaoEchart1 = echarts.init(document.getElementById("jiankangshujushengaoEchart1"),'theme');
			context?.$http({
				url: `jiankangshuju/value/dengjishijian/shengao?order=desc`,
				method: "get",
			}).then(obj=>{
				let res = obj.data.data
				let xAxis = [];
				let yAxis = [];
				let dataList = []
				for(let i=0;i<res.length;i++){
				    xAxis.push(res[i].dengjishijian);
				    yAxis.push(parseFloat((res[i].total)));
					dataList.push({
				        value: parseFloat((res[i].total)),
				        name: res[i].dengjishijian
				    })
				}
				var option = {};
				option = {
    title: {
        text: '身高变化统计',
        left: 'center'
    },
    tooltip: {
        trigger: 'item',
        formatter: '{b} : {c}'
    },
    xAxis: {
        data: xAxis,
        type: 'category',
    },
    yAxis: {
        type: 'value'
    },
    series:{
        data: yAxis,
        type: 'line'
    }
}
				shengaoEchart1.clear()
				// 使用刚指定的配置项和数据显示图表。
				shengaoEchart1.setOption(option);
				//根据窗口的大小变动图表
				shengaoEchart1.resize();
			})
		})
	}
	const getjiankangshujuChart2 = () => {
		nextTick(()=>{
			var tizhongEchart2 = echarts.init(document.getElementById("jiankangshujutizhongEchart2"),'theme');
			context?.$http({
				url: `jiankangshuju/value/dengjishijian/tizhong?order=desc`,
				method: "get",
			}).then(obj=>{
				let res = obj.data.data
				let xAxis = [];
				let yAxis = [];
				let dataList = []
				for(let i=0;i<res.length;i++){
				    xAxis.push(res[i].dengjishijian);
				    yAxis.push(parseFloat((res[i].total)));
					dataList.push({
				        value: parseFloat((res[i].total)),
				        name: res[i].dengjishijian
				    })
				}
				var option = {};
				option = {
    title: {
        text: '体重变化统计',
        left: 'center'
    },
    tooltip: {
        trigger: 'item',
        formatter: '{b} : {c}'
    },
    xAxis: {
        data: xAxis,
        type: 'category',
    },
    yAxis: {
        type: 'value'
    },
    series:{
        data: yAxis,
        type: 'line'
    }
}
				tizhongEchart2.clear()
				// 使用刚指定的配置项和数据显示图表。
				tizhongEchart2.setOption(option);
				//根据窗口的大小变动图表
				tizhongEchart2.resize();
			})
		})
	}
	const getjiankangshujuChart3 = () => {
		nextTick(()=>{
			var xueyaEchart3 = echarts.init(document.getElementById("jiankangshujuxueyaEchart3"),'theme');
			context?.$http({
				url: `jiankangshuju/value/dengjishijian/xueya?order=desc`,
				method: "get",
			}).then(obj=>{
				let res = obj.data.data
				let xAxis = [];
				let yAxis = [];
				let dataList = []
				for(let i=0;i<res.length;i++){
				    xAxis.push(res[i].dengjishijian);
				    yAxis.push(parseFloat((res[i].total)));
					dataList.push({
				        value: parseFloat((res[i].total)),
				        name: res[i].dengjishijian
				    })
				}
				var option = {};
				option = {
    title: {
        text: '血压变化统计',
        left: 'center'
    },
    tooltip: {
        trigger: 'item',
        formatter: '{b} : {c}'
    },
    xAxis: {
        data: xAxis,
        type: 'category',
    },
    yAxis: {
        type: 'value'
    },
    series:{
        data: yAxis,
        type: 'line'
    }
}
				xueyaEchart3.clear()
				// 使用刚指定的配置项和数据显示图表。
				xueyaEchart3.setOption(option);
				//根据窗口的大小变动图表
				xueyaEchart3.resize();
			})
		})
	}
	const getjiankangshujuChart4 = () => {
		nextTick(()=>{
			var xuetangEchart4 = echarts.init(document.getElementById("jiankangshujuxuetangEchart4"),'theme');
			context?.$http({
				url: `jiankangshuju/value/dengjishijian/xuetang?order=desc`,
				method: "get",
			}).then(obj=>{
				let res = obj.data.data
				let xAxis = [];
				let yAxis = [];
				let dataList = []
				for(let i=0;i<res.length;i++){
				    xAxis.push(res[i].dengjishijian);
				    yAxis.push(parseFloat((res[i].total)));
					dataList.push({
				        value: parseFloat((res[i].total)),
				        name: res[i].dengjishijian
				    })
				}
				var option = {};
				option = {
    title: {
        text: '血糖变化统计',
        left: 'center'
    },
    tooltip: {
        trigger: 'item',
        formatter: '{b} : {c}'
    },
    xAxis: {
        data: xAxis,
        type: 'category',
    },
    yAxis: {
        type: 'value'
    },
    series:{
        data: yAxis,
        type: 'line'
    }
}
				xuetangEchart4.clear()
				// 使用刚指定的配置项和数据显示图表。
				xuetangEchart4.setOption(option);
				//根据窗口的大小变动图表
				xuetangEchart4.resize();
			})
		})
	}
	const getfuwudingdanChart1 = () => {
		nextTick(()=>{
			var fuwumingchengEchart1 = echarts.init(document.getElementById("fuwudingdanfuwumingchengEchart1"),'theme');
			context?.$http({
				url: "fuwudingdan/group/fuwumingcheng",
				method: "get",
			}).then(obj=>{
				let res = obj.data.data
				let xAxis = [];
				let yAxis = [];
				let dataList = []
				for(let i=0;i<res.length;i++){
				    xAxis.push(res[i].fuwumingcheng);
				    yAxis.push(parseFloat((res[i].total)));
					dataList.push({
				        value: parseFloat((res[i].total)),
				        name: res[i].fuwumingcheng
				    })
				}
				var option = {};
				option = {
    title: {
        text: '服务完成统计',
        left: 'center'
    },
    tooltip: {
        trigger: 'item',
        formatter: '{b} : {c}'
    },
    xAxis: {
        data: xAxis,
        type: 'category',
    },
    yAxis: {
        type: 'value'
    },
    series:{
        data: yAxis,
        type: 'bar'
    }
}

				fuwumingchengEchart1.clear()
				// 使用刚指定的配置项和数据显示图表。
				fuwumingchengEchart1.setOption(option);
				//根据窗口的大小变动图表
				fuwumingchengEchart1.resize();
			})
		})
	}

	const init=()=>{
		getCountList()
		getCardList()
	}
	init()
</script>
<style lang="scss" scoped>
	// 首页盒子
	.home_view {
        background-image: url("http://clfile.zggen.cn/20240915/2ba09c686491481982bda72452d5ca8f.webp");
	}
	.home_view .projectTitle{
	}

	.showIcons {
		transition: transform 0.3s;
		margin-right: 10px;
	}

	.showIcons1 {
		transform: rotate(-180deg);
	}
	
	// 总数盒子
	.count_list{
		// 总数card
		.card_view {
			// card头部
			.el-card__header {
				// 头部盒子
				.index_card_head {
					// 标题
					.card_head_title {
					}
					// 按钮盒子
					.card_head_right {
						// 按钮
						.el-icon {
						}
					}
				}
			}
			// body
			.el-card__body {
				// body盒子
				.count_item{
					// 总数标题
					.count_title{
					}
					// 总数数字
					.count_num{
					}
				}
			}
		}
	}

	// 统计图盒子
	.card_list {
		// 统计图card
		.card_view {
			// 头部
			.el-card__header {
				// 头部盒子
				.index_card_head {
					// 标题
					.card_head_title {
					}
					// 按钮盒子
					.card_head_right {
						// 按钮
						.el-icon{
						}
					}
				}
			}
			// body
			.el-card__body {
				// body盒子
				.card_item{
				}
			}
		}
	}
</style>
<style>
/*总盒子*/
.home_view{
    padding: 20px 30px 20px 40px;
    margin: 0px;
    height: auto;
    min-height: 100vh;
    background: url(http://clfile.zggen.cn/20240911/a82bb73d58204756a20c14c95e44c86f.png) no-repeat center top / cover !important;
    width: 100%;
    border-radius: 0px;
    display:flex;
    flex-wrap:wrap;
    align-items:flex-start;
}
.home_view .projectTitle{
    width: 100%;
    font-size: 26px;
    font-weight: bold;
    padding: 40px 0px 20px;
    height: auto;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0px 0px 20px;
    color: rgb(55, 55, 55);
}

/*总数*/
/*总盒子*/
.home_view .count_list {
    display:flex;
    flex-wrap:wrap;
    justify-content:center;
    padding:0px 0px 20px;
    width:100%;
    align-items:flex-start;
}
/*卡片盒子*/
.home_view .count_list .card_view {
    width:23%;
    height:auto;
    margin:0px 1% 20px;
    box-sizing:border-box;
    border:0px;
    border-radius:10px;
    flex: 1;
    padding:0 1%;
}

.home_view .count_list .card_view:nth-child(1) {
    background:linear-gradient(90deg, rgba(236,166,232,1) 0%, rgba(193,149,239,1) 100%);
}
.home_view .count_list .card_view:nth-child(2) {
    background:linear-gradient(90deg, rgba(160,217,252,1) 0%, rgba(135,174,245,1) 100%);
}
.home_view .count_list .card_view:nth-child(3) {
    background:linear-gradient(90deg, rgba(253,162,146,1) 0%, rgba(252,161,190,1) 100%);
}
.home_view .count_list .card_view:nth-child(4) {
    background:linear-gradient(90deg, rgba(57,236,218,1) 0%, rgba(55,207,232,1) 100%);
}
.home_view .count_list .card_view:nth-child(2n+5) {
    background:linear-gradient(90deg, rgba(236,166,232,1) 0%, rgba(193,149,239,1) 100%);
}
.home_view .count_list .card_view:nth-child(2n+6) {
    background:linear-gradient(90deg, rgba(160,217,252,1) 0%, rgba(135,174,245,1) 100%);
}
.home_view .count_list .card_view:nth-child(1):hover {
}
.home_view .count_list .card_view:nth-child(2):hover {
}
.home_view .count_list .card_view:nth-child(3):hover {
}
.home_view .count_list .card_view:nth-child(4):hover {
}
.home_view .count_list .card_view:nth-child(2n+5):hover {
}
.home_view .count_list .card_view:nth-child(2n+6):hover {
}

/*head 总盒子*/
.home_view .count_list .card_view .el-card__header{
     width: 100%;
    border: 0px solid rgb(238, 238, 238);
    display: none;
}
/*item*/
.home_view .count_list .card_view .el-card__header .index_card_head{
    display: flex;
    align-items: center;
    justify-content: space-between;
    width: 100%;
    height: 10px;
}
/*标题*/
.home_view .count_list .card_view .el-card__header .index_card_head .card_head_title{
    font-size: 14px;
    color: rgb(51, 51, 51);
}
/*按钮盒子*/
.home_view .count_list .card_view .el-card__header .index_card_head .card_head_right{
    display: flex;
    align-items: center;
}
/*按钮*/
.home_view .count_list .card_view .el-card__header .index_card_head .card_head_right .showIcons{
    color: rgb(102, 102, 102);
    font-size: 20px;
    cursor: pointer;
}
/*body 总盒子*/
.home_view .count_list .card_view .el-card__body{
    padding: 0px;
    background: none;
}
/*item*/
.home_view .count_list .card_view .el-card__body .count_item{
    padding: 10px;
    text-align: left;
    display: flex;
    align-items: flex-start;
    justify-content: flex-start;
    flex-direction: column;
}
/*标题*/
.home_view .count_list .card_view .el-card__body .count_item .count_title{
    font-size: 18px;
    color: rgb(0, 0, 0);
    line-height: 2;
    display: inline-block;
    margin: 0px 10px 0px 0px;
    font-weight: 500;
}
/*数字*/
.home_view .count_list .card_view .el-card__body .count_item .count_num{
    width: 100%;
    font-size: 30px;
    color: rgb(255, 255, 255);
    line-height: 2;
    display: inline-block;
    font-weight: 500;
    text-align:center;
}

/*图表*/
/*总盒子*/
.home_view .card_list{
    width: 100%;
    display: flex;
    flex-wrap: wrap;
    padding: 0px 0px 20px;
    align-items: flex-start;
    order:11;
}
/*卡片 总盒子*/
.home_view .card_list .card_view{
    width: 48%;
    height: auto;
    margin: 0px 1% 30px;
    box-sizing: border-box;
    border: 0px solid #ddd;
    border-radius: 0px;
    padding: 20px 0px 0px;
    box-shadow: 0 0px 0px 0 rgba(0,0,0,.1);
}
/*head 总盒子*/
.home_view .card_list .card_view .el-card__header{
    width: 100%;
    border: 0px solid rgb(238, 238, 238);
    background: rgb(255, 255, 255);
    display: none;
}
/*item*/
.home_view .card_list .card_view .el-card__header .index_card_head{
    display: flex;
    align-items: center;
    justify-content: space-between;
    width: 100%;
    height: 10px;
}
/*标题*/
.home_view .card_list .card_view .el-card__header .index_card_head .card_head_title{
    color: rgb(33, 33, 33);
}
/*按钮盒子*/
.home_view .card_list .card_view .el-card__header .index_card_head .card_head_right{
    display: none;
}
/*按钮*/
.home_view .card_list .card_view .el-card__header .index_card_head .card_head_right .showIcons{
    color: rgb(238, 238, 238);
    font-size: 20px;
    cursor: pointer;
}

/*body 总盒子*/
.home_view .card_list .card_view .el-card__body{
    padding: 0px;
    background: rgb(255, 255, 255);
}
.home_view .card_list .card_view .el-card__body .card_item{
    padding: 10px;
    text-align: center;
}

.home-calendar{
  border: 0px solid rgb(218, 218, 218);
  box-shadow: rgba(0, 0, 0, 0.1) 0px 0px 0px;
  margin: 0px auto 30px;
  border-radius: 0px;
  color: rgb(102, 102, 102);
  background: #fff;
  width: calc(100% - 30px);
  font-size: inherit;
  height: auto;
  padding:0 0 10px;
  order:2;
}
.home-calendar .header{
  padding: 17px 40px;
  border-color: rgba(126, 96, 16, 0.1);
  flex-wrap: wrap;
  background: #1043A9;
  border-width: 0px 0px 1px;
  display: flex;
  width: 100%;
  border-style: solid;
  justify-content: space-between;
  height: auto;
}
.home-calendar .header .btn{
  cursor: pointer;
  border: 0px solid rgb(153, 153, 153);
  padding: 0px 0px 0px 12px;
  align-items: center;
  color: #fff;
  border-radius: 4px;
  display: flex;
  width: auto;
  font-size: 16px;
  justify-content: center;
}
.home-calendar .header .title{
  padding: 0px 10px;
  font-size: 24px;
  align-items: center;
  justify-content: center;
  display: flex;
  color: #fff;
}
.home-calendar table{
  width: 100%;
  padding: 0px 0px 20px;
  height: auto;
}
.home-calendar tbody,thead{
  width: 100%;
}
.home-calendar tr{
  width: 100%;
  align-items: center;
  justify-content: center;
  display: flex;
}
.home-calendar th{
  align-items: center;
  flex: 1;
  display: flex;
  line-height: 50px;
  justify-content: center;
}
.home-calendar td{
  cursor: pointer;
  padding: 6px 12px 6px;
  flex: 1;
  display: flex;
  justify-content: center;
  text-align: center;
}
.home-calendar td.today .text{
  width: 80%;
  height: 80%;
  padding:5px 0;
  background: #1043A980;
  color:#fff;
  border-radius:10px;
}
.home-calendar td.festival .text{
  width: 80%;
  height: 80%;
  padding:5px 0;
  background: #1043A910;
  border-radius:10px;
}

</style>
