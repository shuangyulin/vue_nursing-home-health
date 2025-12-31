<template>
	<div>
		<el-dialog modal-class="edit_form_modal" class="edit_form" v-model="formVisible" :title="formTitle" width="80%" destroy-on-close :fullscreen='false'>
			<el-form class="formModel_form" ref="formRef" :model="form" :rules="rules">
				<el-row >
					<el-col :span="12">
						<el-form-item label="用户" prop="yonghu">
							<el-input class="list_inp" v-model="form.yonghu" placeholder="用户"
                                type="text"
								:readonly="!isAdd||disabledForm.yonghu?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="姓名" prop="xingming">
							<el-input class="list_inp" v-model="form.xingming" placeholder="姓名"
                                type="text"
								:readonly="!isAdd||disabledForm.xingming?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="探视时间" prop="tanshishijian">
							<el-date-picker
								class="list_date"
								v-model="form.tanshishijian"
								format="YYYY 年 MM 月 DD 日"
								value-format="YYYY-MM-DD"
								type="datetime"
								:readonly="!isAdd||disabledForm.tanshishijian?true:false"
								placeholder="请选择探视时间" />
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="离去时间" prop="liqushijian">
							<el-date-picker
								class="list_date"
								v-model="form.liqushijian"
								format="YYYY 年 MM 月 DD 日"
								value-format="YYYY-MM-DD"
								type="datetime"
								:readonly="!isAdd||disabledForm.liqushijian?true:false"
								placeholder="请选择离去时间" />
						</el-form-item>
					</el-col>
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
						<el-form-item label="探视地点" prop="tanshididian">
							<el-input class="list_inp" v-model="form.tanshididian" placeholder="探视地点"
                                type="text"
								:readonly="!isAdd||disabledForm.tanshididian?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="探视内容" prop="tanshineirong">
							<el-input v-model="form.tanshineirong" placeholder="探视内容" type="textarea"
							:readonly="!isAdd||disabledForm.tanshineirong?true:false"
							/>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="探视安排" prop="tanshianpai">
							<el-input v-model="form.tanshianpai" placeholder="探视安排" type="textarea"
							:readonly="!isAdd||disabledForm.tanshianpai?true:false"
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
	const tableName = 'tanshianpai'
	const formName = '探视安排'
	//基础信息
	//form表单
	const form = ref({})
	const disabledForm = ref({
        yonghu : false,
        xingming : false,
        tanshishijian : false,
        liqushijian : false,
        laoren : false,
        laorenxingming : false,
        tanshididian : false,
        tanshineirong : false,
        tanshianpai : false,
	})
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
    
	const rules = ref({
		yonghu: [
		],
		xingming: [
		],
		tanshishijian: [
		],
		liqushijian: [
		],
		laoren: [
		],
		laorenxingming: [
		],
		tanshididian: [
		],
		tanshineirong: [
		],
		tanshianpai: [
		],
	})
	//表单验证
	
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	//老人列表
	const laorenLists = ref([])

	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			yonghu: '',
			xingming: '',
			tanshishijian: '',
			liqushijian: '',
			laoren: '',
			laorenxingming: '',
			tanshididian: '',
			tanshineirong: '',
			tanshianpai: '',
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
				if(x=='yonghu'){
					form.value.yonghu = row[x];
					disabledForm.value.yonghu = true;
					continue;
				}
				if(x=='xingming'){
					form.value.xingming = row[x];
					disabledForm.value.xingming = true;
					continue;
				}
				if(x=='tanshishijian'){
					form.value.tanshishijian = row[x];
					disabledForm.value.tanshishijian = true;
					continue;
				}
				if(x=='liqushijian'){
					form.value.liqushijian = row[x];
					disabledForm.value.liqushijian = true;
					continue;
				}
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
				if(x=='tanshididian'){
					form.value.tanshididian = row[x];
					disabledForm.value.tanshididian = true;
					continue;
				}
				if(x=='tanshineirong'){
					form.value.tanshineirong = row[x];
					disabledForm.value.tanshineirong = true;
					continue;
				}
				if(x=='tanshianpai'){
					form.value.tanshianpai = row[x];
					disabledForm.value.tanshianpai = true;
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
			if(json.hasOwnProperty('yonghu')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.yonghu = json.yonghu
				disabledForm.value.yonghu = true;
			}
			if(json.hasOwnProperty('xingming')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.xingming = json.xingming
				disabledForm.value.xingming = true;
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
