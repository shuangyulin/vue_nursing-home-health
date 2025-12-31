<template>
	<div>
		<el-dialog modal-class="edit_form_modal" class="edit_form" v-model="formVisible" :title="formTitle" width="80%" destroy-on-close :fullscreen='false'>
			<el-form class="formModel_form" ref="formRef" :model="form" :rules="rules">
				<el-row >
					<el-col :span="12">
						<el-form-item label="老人" prop="laoren">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.laoren?true:false"
								v-model="form.laoren" 
								placeholder="请选择老人"
								@change="laorenChange">
								<el-option v-for="(item,index) in laorenLists" :label="item" :value="item">
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="老人姓名" prop="laorenxingming">
							<el-input class="list_inp" v-model="form.laorenxingming" placeholder="老人姓名"
                                type="text"
								:readonly="!isAdd||disabledForm.laorenxingming?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="家属" prop="yonghu">
							<el-input class="list_inp" v-model="form.yonghu" placeholder="家属"
                                type="text"
								:readonly="!isAdd||disabledForm.yonghu?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="日期" prop="riqi">
							<el-date-picker
								class="list_date"
								v-model="form.riqi"
								format="YYYY 年 MM 月 DD 日"
								value-format="YYYY-MM-DD"
								type="datetime"
								:readonly="!isAdd||disabledForm.riqi?true:false"
								placeholder="请选择日期" />
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="餐次" prop="canci">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.canci?true:false"
								v-model="form.canci" 
								placeholder="请选择餐次"
								>
								<el-option v-for="(item,index) in canciLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="菜品名称" prop="caipinmingcheng">
							<el-input class="list_inp" v-model="form.caipinmingcheng" placeholder="菜品名称"
                                type="text"
								:readonly="!isAdd||disabledForm.caipinmingcheng?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="食材清单" prop="shicaiqingdan">
							<el-input v-model="form.shicaiqingdan" placeholder="食材清单" type="textarea"
							:readonly="!isAdd||disabledForm.shicaiqingdan?true:false"
							/>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="营养成分" prop="yingyangchengfen">
							<el-input v-model="form.yingyangchengfen" placeholder="营养成分" type="textarea"
							:readonly="!isAdd||disabledForm.yingyangchengfen?true:false"
							/>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="饮食建议" prop="yinshijianyi">
							<el-input v-model="form.yinshijianyi" placeholder="饮食建议" type="textarea"
							:readonly="!isAdd||disabledForm.yinshijianyi?true:false"
							/>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="过敏信息" prop="guominxinxi">
							<el-input v-model="form.guominxinxi" placeholder="过敏信息" type="textarea"
							:readonly="!isAdd||disabledForm.guominxinxi?true:false"
							/>
						</el-form-item>
					</el-col>
				</el-row>
			</el-form>
			<template #footer v-if="isAdd||type=='logistics'||type=='reply'">
				<span class="formModel_btn_box">
					<el-button class="cancel_btn" @click="closeClick">取消</el-button>
					<el-button class="confirm_btn" type="primary" @click="save"
						>
						提交
					</el-button>
				</span>
			</template>
		</el-dialog>
	</div>
</template>
<script setup>
	import {
		reactive,
		ref,
		getCurrentInstance,
		nextTick,
		computed,
		defineEmits
	} from 'vue'
    import {
        useStore
    } from 'vuex';
    const store = useStore()
    const user = computed(()=>store.getters['user/session'])
	const context = getCurrentInstance()?.appContext.config.globalProperties;	
	const emit = defineEmits(['formModelChange'])
	//基础信息
	const tableName = 'yingyangpeican'
	const formName = '营养配餐'
	//基础信息
	//form表单
	const form = ref({})
	const disabledForm = ref({
        laoren : false,
        laorenxingming : false,
        yonghu : false,
        riqi : false,
        canci : false,
        caipinmingcheng : false,
        shicaiqingdan : false,
        yingyangchengfen : false,
        yinshijianyi : false,
        guominxinxi : false,
        discussNumber : false,
	})
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
    
	const rules = ref({
		laoren: [
		],
		laorenxingming: [
		],
		yonghu: [
		],
		riqi: [
		],
		canci: [
		],
		caipinmingcheng: [
		],
		shicaiqingdan: [
		],
		yingyangchengfen: [
		],
		yinshijianyi: [
		],
		guominxinxi: [
		],
		discussNumber: [
			{ validator: context.$toolUtil.validator.intNumber, trigger: 'blur' },
		],
	})
	//表单验证
	
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	//老人列表
	const laorenLists = ref([])
	//餐次列表
	const canciLists = ref([])

	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			laoren: '',
			laorenxingming: '',
			yonghu: '',
			riqi: '',
			canci: '',
			caipinmingcheng: '',
			shicaiqingdan: '',
			yingyangchengfen: '',
			yinshijianyi: '',
			guominxinxi: '',
		}
	}
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			form.value = res.data.data
			formVisible.value = true
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init=(formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null)=>{
		resetForm()
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
			formTitle.value = '新增' + formName
			formVisible.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			formTitle.value = '查看' + formName
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			formTitle.value = '修改' + formName
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
			formTitle.value = formNames
			// getInfo()
			for(let x in row){
				if(x=='laoren'){
					form.value.laoren = row[x];
					disabledForm.value.laoren = true;
					continue;
				}
				if(x=='laorenxingming'){
					form.value.laorenxingming = row[x];
					disabledForm.value.laorenxingming = true;
					continue;
				}
				if(x=='yonghu'){
					form.value.yonghu = row[x];
					disabledForm.value.yonghu = true;
					continue;
				}
				if(x=='riqi'){
					form.value.riqi = row[x];
					disabledForm.value.riqi = true;
					continue;
				}
				if(x=='canci'){
					form.value.canci = row[x];
					disabledForm.value.canci = true;
					continue;
				}
				if(x=='caipinmingcheng'){
					form.value.caipinmingcheng = row[x];
					disabledForm.value.caipinmingcheng = true;
					continue;
				}
				if(x=='shicaiqingdan'){
					form.value.shicaiqingdan = row[x];
					disabledForm.value.shicaiqingdan = true;
					continue;
				}
				if(x=='yingyangchengfen'){
					form.value.yingyangchengfen = row[x];
					disabledForm.value.yingyangchengfen = true;
					continue;
				}
				if(x=='yinshijianyi'){
					form.value.yinshijianyi = row[x];
					disabledForm.value.yinshijianyi = true;
					continue;
				}
				if(x=='guominxinxi'){
					form.value.guominxinxi = row[x];
					disabledForm.value.guominxinxi = true;
					continue;
				}
				if(x=='discussNumber'){
					form.value.discussNumber = row[x];
					disabledForm.value.discussNumber = true;
					continue;
				}
			}
			if(row){
				crossRow.value = row
			}
			if(table){
				crossTable.value = table
			}
			if(tips){
				crossTips.value = tips
			}
			if(statusColumnName){
				crossColumnName.value = statusColumnName
			}
			if(statusColumnValue){
				crossColumnValue.value = statusColumnValue
			}
			formVisible.value = true
		}

		context?.$http({
			url: `${context?.$toolUtil.storageGet('sessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
			if(json.hasOwnProperty('laoren')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.laoren = json.laoren
				disabledForm.value.laoren = true;
			}
			if(json.hasOwnProperty('laorenxingming')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.laorenxingming = json.laorenxingming
				disabledForm.value.laorenxingming = true;
			}
			if(json.hasOwnProperty('yonghu')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.yonghu = json.yonghu
				disabledForm.value.yonghu = true;
			}
		})
		context?.$http({
			url: `option/laoren/laoren`,
			method: 'get'
		}).then(res=>{
			laorenLists.value = res.data.data
		})
		//由上级字段带出不可改
		disabledForm.value.laorenxingming = true;
		//由上级字段带出不可改
		disabledForm.value.yonghu = true;
		canciLists.value = "早餐,午餐,晚餐,加餐".split(',')
	}
	//初始化
	//声明父级调用
	defineExpose({
		init
	})
	//关闭
	const closeClick = () => {
		formVisible.value = false
	}
	const laorenChange=()=>{
		context?.$http({
			url: `follow/laoren/laoren?columnValue=` + form.value.laoren,
			method: 'get'
		}).then(res=>{
			if(res.data.data.laorenxingming){
				form.value.laorenxingming = res.data.data.laorenxingming
			}
			if(res.data.data.yonghu){
				form.value.yonghu = res.data.data.yonghu
			}
		})
	}
	//富文本
	const editorChange = (e,name) =>{
		form.value[name] = e
	}
	//提交
	const save= async ()=>{
		var table = crossTable.value
		var objcross = JSON.parse(JSON.stringify(crossRow.value))
		let crossUserId = ''
		let crossRefId = ''
		let crossOptNum = ''
		if(type.value == 'cross'){
			if(crossColumnName.value!=''){
				if(!crossColumnName.value.startsWith('[')){
					for(let o in objcross){
						if(o == crossColumnName.value){
							objcross[o] = crossColumnValue.value
						}
					}
					//修改跨表数据
					changeCrossData(objcross)
				}else{
					crossUserId = user.value.id
					crossRefId = objcross['id']
					crossOptNum = crossColumnName.value.replace(/\[/,"").replace(/\]/,"")
				}
			}
		}
		formRef.value.validate((valid)=>{
			if(valid){
				if(crossUserId&&crossRefId){
					form.value.crossuserid = crossUserId
					form.value.crossrefid = crossRefId
					let params = {
						page: 1,
						limit: 1000, 
						crossuserid:form.value.crossuserid,
						crossrefid:form.value.crossrefid,
					}
					context?.$http({
						url: `${tableName}/page`,
						method: 'get', 
						params: params 
					}).then(res=>{
						if(res.data.data.total>=crossOptNum){
							context?.$toolUtil.message(`${crossTips.value}`,'error')
							return false
						}else{
							context?.$http({
								url: `${tableName}/${!form.value.id ? "save" : "update"}`,
								method: 'post', 
								data: form.value 
							}).then(async res=>{
								emit('formModelChange')
								context?.$toolUtil.message(`操作成功`,'success')
                                formVisible.value = false
							})
						}
					})
				}else{
					context?.$http({
						url: `${tableName}/${!form.value.id ? "save" : "update"}`,
						method: 'post', 
						data: form.value 
					}).then(async (res)=>{
						emit('formModelChange')
						context?.$toolUtil.message(`操作成功`,'success')
                        formVisible.value = false
					})
				}
			}else{
                context.$message.error('请完善信息')
            }
		})
	}
	//修改跨表数据
	const changeCrossData = async (row)=>{
        if(type.value == 'cross'){
            await context?.$http({
                url: `${crossTable.value}/update`,
                method: 'post',
                data: row
            }).then(res=>{})
        }
	}
</script>
<style lang="scss" scoped>
	// 表单
	.formModel_form{
		// form item
		:deep(.el-form-item) {
			//label
			.el-form-item__label {
			}
			// 内容盒子
			.el-form-item__content {
				// 输入框
				.list_inp {
				}
				//日期选择器
				.list_date {
				}
				// 下拉框
				.list_sel {
					//去掉默认样式
					.select-trigger{
						height: 100%;
						.el-input{
							height: 100%;
						}
					}
				}
				// 长文本
				.el-textarea__inner {
				}
			}
		}
	}
	// 按钮盒子
	.formModel_btn_box {
		.cancel_btn {
		}
		.cancel_btn:hover {
		}
		
		.confirm_btn {
		}
		.confirm_btn:hover {
		}
	}
</style>
