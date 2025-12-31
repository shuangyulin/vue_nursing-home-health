
<template>
	<div class="edit_view" :style='{}'>
        <div class="breadcrumb-wrapper" style="width: 100%;">
            <div class="bread_view">
                <el-breadcrumb separator="Ξ" class="breadcrumb">
                    <el-breadcrumb-item class="first_breadcrumb" :to="{ path: '/' }">首页</el-breadcrumb-item>
                    <el-breadcrumb-item class="second_breadcrumb" v-for="(item,index) in breadList" :key="index">{{item.name}}</el-breadcrumb-item>
                </el-breadcrumb>
            </div>
        </div>
		<el-form ref="formRef" :model="form" class="add_form" label-width="120px" :rules="rules">
			<el-row>
				<el-col :span="12">
					<el-form-item label="服务名称" prop="fuwumingcheng">
						<el-input class="list_inp" v-model="form.fuwumingcheng" placeholder="服务名称"
							 type="text" 							:readonly="!isAdd||disabledForm.fuwumingcheng?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="24">
					<el-form-item label="服务图片" prop="fuwutupian">
						<uploads
							:disabled="!isAdd||disabledForm.fuwutupian?true:false"
							action="file/upload" 
							tip="请上传服务图片"
							style="width: 100%;text-align: left;"
							:fileUrls="form.fuwutupian?form.fuwutupian:''" 
							@change="fuwutupianUploadSuccess">
						</uploads>
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="服务类型" prop="fuwuleixing">
						<el-select
							class="list_sel"
							:disabled="!isAdd||disabledForm.fuwuleixing?true:false"
							v-model="form.fuwuleixing" 
							placeholder="请选择服务类型"
							style="width:100%;"
							>
							<el-option v-for="(item,index) in fuwuleixingLists" :label="item"
								:value="item"
								>
							</el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="工号" prop="gonghao">
						<el-input class="list_inp" v-model="form.gonghao" placeholder="工号"
							 type="text" 							:readonly="!isAdd||disabledForm.gonghao?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="工作人员" prop="gongzuorenyuan">
						<el-input class="list_inp" v-model="form.gongzuorenyuan" placeholder="工作人员"
							 type="text" 							:readonly="!isAdd||disabledForm.gongzuorenyuan?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="服务价格" prop="fuwujiage">
						<el-input class="list_inp" v-model.number="form.fuwujiage" placeholder="服务价格"
							 type="number" 							:readonly="!isAdd||disabledForm.fuwujiage?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="老人" prop="laoren">
						<el-select
							class="list_sel"
							:disabled="!isAdd||disabledForm.laoren?true:false"
							v-model="form.laoren" 
							placeholder="请选择老人"
							style="width:100%;"
							@change="laorenChange">
							<el-option v-for="(item,index) in laorenLists" :label="item" :value="item">
							</el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="老人姓名" prop="laorenxingming">
						<el-input class="list_inp" v-model="form.laorenxingming" placeholder="老人姓名"
							 type="text" 							:readonly="!isAdd||disabledForm.laorenxingming?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="家属" prop="yonghu">
						<el-input class="list_inp" v-model="form.yonghu" placeholder="家属"
							 type="text" 							:readonly="!isAdd||disabledForm.yonghu?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="服务效果" prop="fuwuxiaoguo">
						<el-input class="list_inp" v-model="form.fuwuxiaoguo" placeholder="服务效果"
							 type="text" 							:readonly="!isAdd||disabledForm.fuwuxiaoguo?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="24">
					<el-form-item label="服务范围" prop="fuwufanwei">
						<el-input v-model="form.fuwufanwei" placeholder="服务范围" type="textarea"
						:readonly="!isAdd||disabledForm.fuwufanwei?true:false"
						/>
					</el-form-item>
				</el-col>
				<el-col :span="24">
					<el-form-item label="服务内容" prop="fuwuneirong">
						<el-input v-model="form.fuwuneirong" placeholder="服务内容" type="textarea"
						:readonly="!isAdd||disabledForm.fuwuneirong?true:false"
						/>
					</el-form-item>
				</el-col>
			</el-row>
			<div class="formModel_btn_box">
				<el-button class="formModel_cancel" @click="backClick">取消</el-button>
				<el-button class="formModel_confirm"
                           @click="save"
                           type="success"
				>
					保存
				</el-button>
			</div>
		</el-form>
	</div>
</template>
<script setup>
	import {
		ref,
		getCurrentInstance,
		watch,
		onUnmounted,
		onMounted,
		nextTick,
		computed
	} from 'vue';
	import {
		useRoute,
		useRouter
	} from 'vue-router';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const route = useRoute()
	const router = useRouter()
	//基础信息
	const tableName = 'fuwujilu'
	const formName = '服务记录'
	//基础信息
	const breadList = ref([{
		name: formName
	}])
	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//form表单
	const form = ref({
		fuwumingcheng: '',
		fuwutupian: '',
		fuwuleixing: '',
		gonghao: '',
		gongzuorenyuan: '',
		fuwufanwei: '',
		fuwujiage: 0,
		laoren: '',
		laorenxingming: '',
		yonghu: '',
		discussNumber: 0,
		fuwuneirong: '',
		fuwuxiaoguo: '',
	})
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	const disabledForm = ref({
		fuwumingcheng : false,
		fuwutupian : false,
		fuwuleixing : false,
		gonghao : false,
		gongzuorenyuan : false,
		fuwufanwei : false,
		fuwujiage : false,
		laoren : false,
		laorenxingming : false,
		yonghu : false,
		discussNumber : false,
		fuwuneirong : false,
		fuwuxiaoguo : false,
	})
	const isAdd = ref(false)
	//表单验证
	const rules = ref({
		fuwumingcheng: [
			{required: true,message: '请输入',trigger: 'blur'}, 
		],
		fuwutupian: [
		],
		fuwuleixing: [
			{required: true,message: '请输入',trigger: 'blur'}, 
		],
		gonghao: [
		],
		gongzuorenyuan: [
		],
		fuwufanwei: [
		],
		fuwujiage: [
			{ validator: context.$toolUtil.validator.number, trigger: 'blur' },
		],
		laoren: [
		],
		laorenxingming: [
		],
		yonghu: [
		],
		discussNumber: [
			{ validator: context.$toolUtil.validator.intNumber, trigger: 'blur' },
		],
		fuwuneirong: [
		],
		fuwuxiaoguo: [
		],
	})
	//服务图片上传回调
	const fuwutupianUploadSuccess=(e)=>{
		form.value.fuwutupian = e
	}
	//服务类型列表
	const fuwuleixingLists = ref([])
	//老人列表
	const laorenLists = ref([])
	//methods

	//methods
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			form.value = res.data.data
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init = (formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null) => {
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
			// getInfo()
			for(let x in row){
				if(x=='fuwumingcheng'){
					form.value.fuwumingcheng = row[x];
					disabledForm.value.fuwumingcheng = true;
					continue;
				}
				if(x=='fuwutupian'){
					form.value.fuwutupian = row[x];
					disabledForm.value.fuwutupian = true;
					continue;
				}
				if(x=='fuwuleixing'){
					form.value.fuwuleixing = row[x];
					disabledForm.value.fuwuleixing = true;
					continue;
				}
				if(x=='gonghao'){
					form.value.gonghao = row[x];
					disabledForm.value.gonghao = true;
					continue;
				}
				if(x=='gongzuorenyuan'){
					form.value.gongzuorenyuan = row[x];
					disabledForm.value.gongzuorenyuan = true;
					continue;
				}
				if(x=='fuwufanwei'){
					form.value.fuwufanwei = row[x];
					disabledForm.value.fuwufanwei = true;
					continue;
				}
				if(x=='fuwujiage'){
					form.value.fuwujiage = row[x];
					disabledForm.value.fuwujiage = true;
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
				if(x=='yonghu'){
					form.value.yonghu = row[x];
					disabledForm.value.yonghu = true;
					continue;
				}
				if(x=='discussNumber'){
					form.value.discussNumber = row[x];
					disabledForm.value.discussNumber = true;
					continue;
				}
				if(x=='fuwuneirong'){
					form.value.fuwuneirong = row[x];
					disabledForm.value.fuwuneirong = true;
					continue;
				}
				if(x=='fuwuxiaoguo'){
					form.value.fuwuxiaoguo = row[x];
					disabledForm.value.fuwuxiaoguo = true;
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
		}
		context?.$http({
			url: `${context?.$toolUtil.storageGet('frontSessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
			if(json.hasOwnProperty('gonghao') && context?.$toolUtil.storageGet("frontRole")!="管理员"){
				form.value.gonghao = json.gonghao
				disabledForm.value.gonghao = true;
			}
			if(json.hasOwnProperty('gongzuorenyuan') && context?.$toolUtil.storageGet("frontRole")!="管理员"){
				form.value.gongzuorenyuan = json.gongzuorenyuan
				disabledForm.value.gongzuorenyuan = true;
			}
			if(json.hasOwnProperty('laoren') && context?.$toolUtil.storageGet("frontRole")!="管理员"){
				form.value.laoren = json.laoren
				disabledForm.value.laoren = true;
			}
			if(json.hasOwnProperty('laorenxingming') && context?.$toolUtil.storageGet("frontRole")!="管理员"){
				form.value.laorenxingming = json.laorenxingming
				disabledForm.value.laorenxingming = true;
			}
			if(json.hasOwnProperty('yonghu') && context?.$toolUtil.storageGet("frontRole")!="管理员"){
				form.value.yonghu = json.yonghu
				disabledForm.value.yonghu = true;
			}
            if (localStorage.getItem('autoSave')) {
                localStorage.removeItem('autoSave')
                save()
            }
		})
		context?.$http({
			url: `option/fuwuleixing/fuwuleixing`,
			method: 'get'
		}).then(res=>{
			fuwuleixingLists.value = res.data.data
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
	//取消
	const backClick = () => {
		history.back()
	}
	//老人回调
	const laorenChange=()=>{
		context?.$http({
			url: `follow/laoren/laoren?columnValue=` + form.value.laoren,
			method: 'get'
		}).then(res=>{
			//带出老人姓名字段
			if(res.data.data.laorenxingming){
				form.value.laorenxingming = res.data.data.laorenxingming
			}
		})
	}
	//提交
	const save=()=>{
		if(form.value.fuwutupian!=null) {
			form.value.fuwutupian = form.value.fuwutupian.replace(new RegExp(context?.$config.url,"g"),"");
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
					crossUserId = context?.$toolUtil.storageGet('userid')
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
							}).then(res=>{
                                context?.$toolUtil.message(`操作成功`,'success')
                                history.back()
							})
						}
					})
				}else{
					context?.$http({
						url: `${tableName}/${!form.value.id ? "save" : "update"}`,
						method: 'post', 
						data: form.value 
					}).then(res=>{
                        context?.$toolUtil.message(`操作成功`,'success')
                        history.back()
					})
				}
			}
		})
	}
	//修改跨表数据
	const changeCrossData=(row)=>{
        if(type.value == 'cross'){
            context?.$http({
                url: `${crossTable.value}/update`,
                method: 'post',
                data: row
            }).then(res=>{})
        }
	}
	onMounted(()=>{
		type.value = route.query.type?route.query.type:'add'
		let row = null
		let table = null
		let statusColumnName = null
		let tips = null
		let statusColumnValue = null
		if(type.value == 'cross'){
			row = context?.$toolUtil.storageGet('crossObj')?JSON.parse(context?.$toolUtil.storageGet('crossObj')):{}
			table = context?.$toolUtil.storageGet('crossTable')
			statusColumnName = context?.$toolUtil.storageGet('crossStatusColumnName')
			tips = context?.$toolUtil.storageGet('crossTips')
			statusColumnValue = context?.$toolUtil.storageGet('crossStatusColumnValue')
		}
		init(route.query.id?route.query.id:null, type.value,'', row, table, statusColumnName, tips, statusColumnValue)
	})
    onUnmounted(()=>{
        Object.keys(localStorage).map(item=>{
            if(item.startsWith('cross')){
                localStorage.removeItem(item)
            }
        })
    })
</script>
<style lang="scss" scoped>
	// 面包屑盒子
	.bread_view {
		:deep(.breadcrumb) {
			.el-breadcrumb__separator {
			}
			.first_breadcrumb {
				.el-breadcrumb__inner {
				}
			}
			.second_breadcrumb {
				.el-breadcrumb__inner {
				}
			}
		}
	}
	// 表单
	.add_form{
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
			}
		}
	}
	// 按钮盒子
	.formModel_btn_box {
		.formModel_cancel {
		}
		.formModel_cancel:hover {
		}
		
		.formModel_confirm {
		}
		.formModel_confirm:hover {
		}
	}
</style>
<style>
.edit_view {
    width: 1200px;
    margin: 20px auto;
    padding: 40px 20px 20px ;
    background: #fff;
    overflow: hidden;
    border: 0px solid #eee;
    font-size: 16px;
    color:#666;
}
.edit_view .add_form{
    width: 100%;
    padding: 30px;
    border:0px solid #eee
}
.edit_view .add_form .el-form-item{
    margin: 0px 0px 20px;
    display: flex;
}
.edit_view .add_form .el-form-item .el-form-item__label{
    width: 150px;
    background: none;
    text-align: right;
    display: block;
    font-size: 16px;
    color: rgb(51, 51, 51);
    font-weight: 500;
}
.edit_view .add_form .el-form-item .el-form-item__content{
    display: flex;
    justify-content: flex-start;
    align-items: center;
    flex-wrap: wrap;
    width: calc(100% - 120px);
}
.edit_view .add_form .el-form-item .el-form-item__content .list_inp{
    height: 36px;
    line-height: 36px;
    border: 1px solid rgb(221, 221, 221);
    padding: 0px 10px;
    width: 100%;
    box-sizing: border-box;
    background: rgb(255, 255, 255);
    font-size: 16px;
}

.edit_view .add_form .el-form-item .el-form-item__content .list_sel{
    line-height: 36px;
    border: 1px solid rgb(221, 221, 221);
    box-sizing: border-box;
    width: calc(100% - 0px);
    padding: 0px 10px;
    border-radius: 0px;
    background: rgb(255, 255, 255);
    font-size: 16px;
}





.edit_view .add_form .el-form-item .el-form-item__content .el-textarea{
}
.edit_view .add_form .el-form-item .el-form-item__content .el-textarea .el-textarea__inner{
    width: 100%;
    min-height: 150px;
    padding: 12px;
    border: 1px solid rgb(221, 221, 221);
    border-radius: 0px;
    color: #666;
    font-size: 16px;
}


.edit_view .add_form .el-form-item .el-form-item__content .el-upload--picture-card{
    background-color: rgb(255, 255, 255);
    width: 100px;
    height: 90px;
    line-height: 100px;
    text-align: center;
    border: 1px solid rgb(221, 221, 221);
    border-radius: 0px;
    cursor: pointer;
}

.edit_view .add_form .el-form-item .el-form-item__content .el-upload--picture-card .el-icon{
    font-size: 32px;
    color: #999;
}
.edit_view .add_form .el-form-item .el-form-item__content .el-upload--picture-card .el-icon svg{
    color: #999;
}


.edit_view .add_form .el-form-item .el-form-item__content .img-uploader .el-upload__tip{
    font-size: 15px;
    color: #666;
    margin: 0;
}



</style>