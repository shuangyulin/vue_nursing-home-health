<template>
	<div>
		<el-dialog modal-class="edit_form_modal" class="edit_form" v-model="formVisible" :title="formTitle" width="80%" destroy-on-close :fullscreen='false'>
			<el-form class="formModel_form" ref="formRef" :model="form" :rules="rules">
				<el-row >
					<el-col :span="12">
						<el-form-item label="监控设备" prop="jiankongshebei">
							<el-input class="list_inp" v-model="form.jiankongshebei" placeholder="监控设备"
                                type="text"
								:readonly="!isAdd||disabledForm.jiankongshebei?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item prop="jiankonghuamian"
									  label="监控画面"
						>
							<uploads
								:disabled="!isAdd||disabledForm.jiankonghuamian?true:false"
								action="file/upload"
								tip="请上传监控画面"
								style="width: 100%;text-align: left;"
								:fileUrls="form.jiankonghuamian?form.jiankonghuamian:''" 
								@change="jiankonghuamianUploadSuccess">
							</uploads>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="设备位置" prop="shebeiweizhi">
							<el-input class="list_inp" v-model="form.shebeiweizhi" placeholder="设备位置"
                                type="text"
								:readonly="!isAdd||disabledForm.shebeiweizhi?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="监控时间戳" prop="jiankongshijianchuo">
							<el-date-picker
								class="list_date"
								v-model="form.jiankongshijianchuo"
								format="YYYY-MM-DD HH:mm:ss"
								value-format="YYYY-MM-DD HH:mm:ss"
								type="datetime"
								:readonly="!isAdd||disabledForm.jiankongshijianchuo?true:false"
								placeholder="请选择监控时间戳" />
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="监控视频" prop="jiankongshipin">
							<uploads
								:disabled="!isAdd||disabledForm.jiankongshipin?true:false"
								type="file"
								action="file/upload" 
								tip="请上传监控视频" 
								:limit="1" 
								style="width: 100%;text-align: left;"
								:fileUrls="form.jiankongshipin?form.jiankongshipin:''" 
								@change="jiankongshipinUploadSuccess">
							</uploads>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="监控状态" prop="jiankongzhuangtai">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.jiankongzhuangtai?true:false"
								v-model="form.jiankongzhuangtai" 
								placeholder="请选择监控状态"
								>
								<el-option v-for="(item,index) in jiankongzhuangtaiLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="事件记录" prop="shijianjilu">
							<el-input v-model="form.shijianjilu" placeholder="事件记录" type="textarea"
							:readonly="!isAdd||disabledForm.shijianjilu?true:false"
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
	const tableName = 'anquanjiankong'
	const formName = '安全监控'
	//基础信息
	//form表单
	const form = ref({})
	const disabledForm = ref({
        jiankongshebei : false,
        jiankonghuamian : false,
        shebeiweizhi : false,
        jiankongshijianchuo : false,
        jiankongshipin : false,
        jiankongzhuangtai : false,
        shijianjilu : false,
	})
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
    
	const rules = ref({
		jiankongshebei: [
		],
		jiankonghuamian: [
		],
		shebeiweizhi: [
		],
		jiankongshijianchuo: [
		],
		jiankongshipin: [
		],
		jiankongzhuangtai: [
		],
		shijianjilu: [
		],
	})
	//表单验证
	
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	//监控画面上传回调
	const jiankonghuamianUploadSuccess=(e)=>{
		form.value.jiankonghuamian = e
	}
	//监控视频上传回调
	const jiankongshipinUploadSuccess=(e)=>{
		form.value.jiankongshipin = e
	}
	//监控状态列表
	const jiankongzhuangtaiLists = ref([])

	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			jiankongshebei: '',
			jiankonghuamian: '',
			shebeiweizhi: '',
			jiankongshijianchuo: '',
			jiankongshipin: '',
			jiankongzhuangtai: '',
			shijianjilu: '',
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
			form.value.jiankongshijianchuo = context?.$toolUtil.getCurDateTime()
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
				if(x=='jiankongshebei'){
					form.value.jiankongshebei = row[x];
					disabledForm.value.jiankongshebei = true;
					continue;
				}
				if(x=='jiankonghuamian'){
					form.value.jiankonghuamian = row[x];
					disabledForm.value.jiankonghuamian = true;
					continue;
				}
				if(x=='shebeiweizhi'){
					form.value.shebeiweizhi = row[x];
					disabledForm.value.shebeiweizhi = true;
					continue;
				}
				if(x=='jiankongshijianchuo'){
					form.value.jiankongshijianchuo = row[x];
					disabledForm.value.jiankongshijianchuo = true;
					continue;
				}
				if(x=='jiankongshipin'){
					form.value.jiankongshipin = row[x];
					disabledForm.value.jiankongshipin = true;
					continue;
				}
				if(x=='jiankongzhuangtai'){
					form.value.jiankongzhuangtai = row[x];
					disabledForm.value.jiankongzhuangtai = true;
					continue;
				}
				if(x=='shijianjilu'){
					form.value.shijianjilu = row[x];
					disabledForm.value.shijianjilu = true;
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
		})
		jiankongzhuangtaiLists.value = "正常运行,离线,维护中".split(',')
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
		if(form.value.jiankonghuamian!=null) {
			form.value.jiankonghuamian = form.value.jiankonghuamian.replace(new RegExp(context?.$config.url,"g"),"");
		}
		if(form.value.jiankongshipin!=null) {
			form.value.jiankongshipin = form.value.jiankongshipin.replace(new RegExp(context?.$config.url,"g"),"");
		}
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
				//文件上传样式
				.upload-demo {
					width: 100%;
					//外部盒子
					.el-upload-dragger {
					}
					//图标
					.el-icon--upload {
					}
					//提示文字
					.el-upload__text {
						em {
						}
					}
					//提示文字
					.el-upload__tip {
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
