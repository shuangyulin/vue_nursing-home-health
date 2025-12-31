<template>
	<div>
		<el-dialog modal-class="edit_form_modal" class="edit_form" v-model="formVisible" :title="formTitle" width="80%" destroy-on-close :fullscreen='false'>
			<el-form class="formModel_form" ref="formRef" :model="form" :rules="rules">
				<el-row >
					<el-col :span="12">
						<el-form-item label="药品编号" prop="yaopinbianhao">
							<el-input class="list_inp" v-model="form.yaopinbianhao" placeholder="药品编号"
                                type="text"
								:readonly="!isAdd||disabledForm.yaopinbianhao?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="药品名称" prop="yaopinmingcheng">
							<el-input class="list_inp" v-model="form.yaopinmingcheng" placeholder="药品名称"
                                type="text"
								:readonly="!isAdd||disabledForm.yaopinmingcheng?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item prop="yaopintupian"
									  label="药品图片"
						>
							<uploads
								:disabled="!isAdd||disabledForm.yaopintupian?true:false"
								action="file/upload"
								tip="请上传药品图片"
								style="width: 100%;text-align: left;"
								:fileUrls="form.yaopintupian?form.yaopintupian:''" 
								@change="yaopintupianUploadSuccess">
							</uploads>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="药品价格" prop="yaopinjiage">
							<el-input class="list_inp" v-model.number="form.yaopinjiage" placeholder="药品价格"
                                type="number"
								:readonly="!isAdd||disabledForm.yaopinjiage?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="采购数量" prop="yaopinkucun">
							<el-input class="list_inp" v-model.number="form.yaopinkucun" placeholder="采购数量"
                                type="text"
								:readonly="!isAdd||disabledForm.yaopinkucun?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="药品类型" prop="yaopinleixing">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.yaopinleixing?true:false"
								v-model="form.yaopinleixing" 
								placeholder="请选择药品类型"
								>
								<el-option v-for="(item,index) in yaopinleixingLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="采购时间" prop="caigoushijian">
							<el-date-picker
								class="list_date"
								v-model="form.caigoushijian"
								format="YYYY 年 MM 月 DD 日"
								value-format="YYYY-MM-DD"
								type="datetime"
								:readonly="!isAdd||disabledForm.caigoushijian?true:false"
								placeholder="请选择采购时间" />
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
	const tableName = 'yaopincaigou'
	const formName = '药品采购'
	//基础信息
	//form表单
	const form = ref({})
	const disabledForm = ref({
        yaopinbianhao : false,
        yaopinmingcheng : false,
        yaopintupian : false,
        yaopinjiage : false,
        yaopinkucun : false,
        yaopinleixing : false,
        caigoushijian : false,
	})
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
    
	const rules = ref({
		yaopinbianhao: [
			{required: true,message: '请输入',trigger: 'blur'}, 
		],
		yaopinmingcheng: [
			{required: true,message: '请输入',trigger: 'blur'}, 
		],
		yaopintupian: [
		],
		yaopinjiage: [
			{ validator: context.$toolUtil.validator.number, trigger: 'blur' },
		],
		yaopinkucun: [
			{ validator: context.$toolUtil.validator.intNumber, trigger: 'blur' },
		],
		yaopinleixing: [
		],
		caigoushijian: [
		],
	})
	//表单验证
	
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	//药品图片上传回调
	const yaopintupianUploadSuccess=(e)=>{
		form.value.yaopintupian = e
	}
	//药品类型列表
	const yaopinleixingLists = ref([])

	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			yaopinbianhao: '',
			yaopinmingcheng: '',
			yaopintupian: '',
			yaopinjiage: '',
			yaopinkucun: '',
			yaopinleixing: '',
			caigoushijian: '',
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
			form.value.caigoushijian = context?.$toolUtil.getCurDate()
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
				if(x=='yaopinbianhao'){
					form.value.yaopinbianhao = row[x];
					disabledForm.value.yaopinbianhao = true;
					continue;
				}
				if(x=='yaopinmingcheng'){
					form.value.yaopinmingcheng = row[x];
					disabledForm.value.yaopinmingcheng = true;
					continue;
				}
				if(x=='yaopintupian'){
					form.value.yaopintupian = row[x];
					disabledForm.value.yaopintupian = true;
					continue;
				}
				if(x=='yaopinjiage'){
					form.value.yaopinjiage = row[x];
					disabledForm.value.yaopinjiage = true;
					continue;
				}
				if(x=='yaopinkucun'){
					form.value.yaopinkucun = row[x];
					disabledForm.value.yaopinkucun = true;
					continue;
				}
				if(x=='yaopinleixing'){
					form.value.yaopinleixing = row[x];
					disabledForm.value.yaopinleixing = true;
					continue;
				}
				if(x=='caigoushijian'){
					form.value.caigoushijian = row[x];
					disabledForm.value.caigoushijian = true;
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
			form.value.yaopinkucun = 0
			disabledForm.value.yaopinkucun = false;
			formVisible.value = true
		}

		context?.$http({
			url: `${context?.$toolUtil.storageGet('sessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
		})
		context?.$http({
			url: `option/yaopinleixing/yaopinleixing`,
			method: 'get'
		}).then(res=>{
			yaopinleixingLists.value = res.data.data
		})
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
	//富文本
	const editorChange = (e,name) =>{
		form.value[name] = e
	}
	//提交
	const save= async ()=>{
		if(form.value.yaopintupian!=null) {
			form.value.yaopintupian = form.value.yaopintupian.replace(new RegExp(context?.$config.url,"g"),"");
		}
		var table = crossTable.value
		var objcross = JSON.parse(JSON.stringify(crossRow.value))
		if(!!objcross) {
            if(form.value.yaopinkucun==0){
                return context.$message.error('采购数量不能为空')
            }
			objcross.yaopinkucun = parseFloat(objcross.yaopinkucun) + parseFloat(form.value.yaopinkucun)
		}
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
								//修改跨表数据
								await changeCrossData(objcross)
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
						//修改跨表数据
						await changeCrossData(objcross)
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
				//图片上传样式
				.el-upload-list  {
					//提示语
					.el-upload__tip {
					}
					//外部盒子
					.el-upload--picture-card {
						//图标
						.el-icon{
						}
					}
					.el-upload-list__item {
					}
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
