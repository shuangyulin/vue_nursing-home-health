#coding:utf-8
__author__ = "ila"
import base64, copy, logging, os, time, xlrd, json
from django.http import JsonResponse
from django.apps import apps
import datetime
from django.db.models.aggregates import Count,Sum
from django.db.models import Case, When, IntegerField, F
from django.forms import model_to_dict
from .models import fuwudingdan
from util.codes import *
from util.auth import Auth
from util.common import Common
import util.message as mes
from django.db import connection
import random
from django.core.mail import send_mail
from django.conf import settings
from django.shortcuts import redirect
from django.db.models import Q
from util.baidubce_api import BaiDuBce
from .models import config




rename={
        "fuwumingcheng":"fuwumingcheng",
        "fuwutupian":"fuwutupian",
        "fuwuleixing":"fuwuleixing",
        "fuwufanwei":"fuwufanwei",
        "fuwujiage":"fuwujiage",
        "laoren":"laoren",
        "laorenxingming":"laorenxingming",
        "yonghu":"yonghu",
        "yuyueshijian":"yuyueshijian",
        "gonghao":"gonghao",
        "gongzuorenyuan":"gongzuorenyuan",
    }

def fuwudingdan_default(request):

    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code,"msg": mes.normal_code, "data": {}}
        req_dict = request.session.get("req_dict")
        req_dict.update({"isdefault":"是"})
        data=fuwudingdan.getbyparams(fuwudingdan, fuwudingdan, req_dict)
        if len(data)>0:
            msg['data']  = data[0]
        else:
            msg['data']  = {}
        return JsonResponse(msg)

def fuwudingdan_page(request):
    '''
    '''
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code,  "data":{"currPage":1,"totalPage":1,"total":1,"pageSize":10,"list":[]}}
        req_dict = request.session.get("req_dict")

        #获取全部列名
        columns=  fuwudingdan.getallcolumn( fuwudingdan, fuwudingdan)

        if "vipread" in req_dict and "vipread" not in columns:
            del req_dict["vipread"]

        #当前登录用户所在表
        tablename = request.session.get("tablename")

        '''__authSeparate__此属性为真，params添加userid，后台只查询个人数据'''
        try:
            __authSeparate__=fuwudingdan.__authSeparate__
        except:
            __authSeparate__=None

        if __authSeparate__=="是":
            tablename=request.session.get("tablename")
            if tablename!="users" and 'userid' in columns and 'userid' not in req_dict:
                try:
                    req_dict['userid']=request.session.get("params").get("id")
                except:
                    pass

        #当项目属性hasMessage为”是”，生成系统自动生成留言板的表messages，同时该表的表属性hasMessage也被设置为”是”,字段包括userid（用户id），username(用户名)，content（留言内容），reply（回复）
        #接口page需要区分权限，普通用户查看自己的留言和回复记录，管理员查看所有的留言和回复记录
        try:
            __hasMessage__=fuwudingdan.__hasMessage__
        except:
            __hasMessage__=None
        if  __hasMessage__ and __hasMessage__ != "否":
            tablename=request.session.get("tablename")
            if tablename!="users":
                req_dict["userid"]=request.session.get("params").get("id")



        # 判断当前表的表属性isAdmin,为真则是管理员表
        # 当表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
        __isAdmin__ = None

        allModels = apps.get_app_config('main').get_models()
        for m in allModels:
            if m.__tablename__==tablename:

                try:
                    __isAdmin__ = m.__isAdmin__
                except:
                    __isAdmin__ = None
                break

        # 当前表也是有管理员权限的表
        if  __isAdmin__ == "是" and 'fuwudingdan' != 'forum':
            if req_dict.get("userid") and 'fuwudingdan' != 'chat':
                del req_dict["userid"]

        else:
            #非管理员权限的表,判断当前表字段名是否有userid
            if tablename!="users" and 'fuwudingdan'[:7]!='discuss'and "userid" in fuwudingdan.getallcolumn(fuwudingdan,fuwudingdan):
                req_dict["userid"] = request.session.get("params").get("id")

        #当列属性authTable有值(某个用户表)[该列的列名必须和该用户表的登陆字段名一致]，则对应的表有个隐藏属性authTable为”是”，那么该用户查看该表信息时，只能查看自己的
        try:
            __authTables__=fuwudingdan.__authTables__
        except:
            __authTables__=None

        if __authTables__!=None and  __authTables__!={}  and __isAdmin__ == "是":
            for authColumn,authTable in __authTables__.items():
                if authTable==tablename:
                    params = request.session.get("params")
                    req_dict[authColumn]=params.get(authColumn)
                    username=params.get(authColumn)
                    break
        if tablename == 'laoren':
            from .models import laoren
            req_dict['laoren'] = request.session.get("params").get(laoren.__loginUserColumn__)
            if 'userid' in req_dict.keys():
                del req_dict["userid"]
        if tablename == 'jiashu':
            from .models import jiashu
            req_dict['yonghu'] = request.session.get("params").get(jiashu.__loginUserColumn__)
            if 'userid' in req_dict.keys():
                del req_dict["userid"]
        if tablename == 'gongzuorenyuan':
            from .models import gongzuorenyuan
            req_dict['gonghao'] = request.session.get("params").get(gongzuorenyuan.__loginUserColumn__)
            if 'userid' in req_dict.keys():
                del req_dict["userid"]
        q = Q()

        msg['data']['list'], msg['data']['currPage'], msg['data']['totalPage'], msg['data']['total'], \
        msg['data']['pageSize']  =fuwudingdan.page(fuwudingdan, fuwudingdan, req_dict, request, q)

        return JsonResponse(msg)

def fuwudingdan_autoSort(request):
    '''
    ．智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
主要信息列表（如商品列表，新闻列表）中使用，显示最近点击的或最新添加的5条记录就行
    '''
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code,  "data":{"currPage":1,"totalPage":1,"total":1,"pageSize":10,"list":[]}}
        req_dict = request.session.get("req_dict")
        if "clickNumber"  in fuwudingdan.getallcolumn(fuwudingdan,fuwudingdan):
            req_dict['sort']='clickNumber'
        elif "browseduration"  in fuwudingdan.getallcolumn(fuwudingdan,fuwudingdan):
            req_dict['sort']='browseduration'
        else:
            req_dict['sort']='clicktime'
        req_dict['order']='desc'
        msg['data']['list'], msg['data']['currPage'], msg['data']['totalPage'], msg['data']['total'], \
        msg['data']['pageSize']  = fuwudingdan.page(fuwudingdan,fuwudingdan, req_dict)

        return JsonResponse(msg)

#分类列表
def fuwudingdan_lists(request):
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code,  "data":[]}
        msg['data'],_,_,_,_  = fuwudingdan.page(fuwudingdan, fuwudingdan, {})
        return JsonResponse(msg)

def fuwudingdan_query(request):
    '''
    '''
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code, "data": {}}
        try:
            query_result = fuwudingdan.objects.filter(**request.session.get("req_dict")).values()
            msg['data'] = query_result[0]
        except Exception as e:

            msg['code'] = crud_error_code
            msg['msg'] = f"发生错误：{e}"
        return JsonResponse(msg)

def fuwudingdan_list(request):
    '''
    前台分页
    '''
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code,  "data":{"currPage":1,"totalPage":1,"total":1,"pageSize":10,"list":[]}}
        req_dict = request.session.get("req_dict")
        if req_dict.__contains__('vipread'):
            del req_dict['vipread']

        #获取全部列名
        columns=  fuwudingdan.getallcolumn( fuwudingdan, fuwudingdan)
        #表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
        try:
            __foreEndList__=fuwudingdan.__foreEndList__
        except:
            __foreEndList__=None

        #forrEndListAuth
        try:
            __foreEndListAuth__=fuwudingdan.__foreEndListAuth__
        except:
            __foreEndListAuth__=None


        #authSeparate
        try:
            __authSeparate__=fuwudingdan.__authSeparate__
        except:
            __authSeparate__=None

        if __foreEndListAuth__ =="是" and __authSeparate__=="是":
            tablename=request.session.get("tablename")
            if tablename!="users":
                try:
                    req_dict['userid']=request.session.get("params").get("id")
                except:
                    pass

        tablename = request.session.get("tablename")
        if tablename == "users" and req_dict.get("userid") != None:#判断是否存在userid列名
            del req_dict["userid"]
        else:
            __isAdmin__ = None

            allModels = apps.get_app_config('main').get_models()
            for m in allModels:
                if m.__tablename__==tablename:

                    try:
                        __isAdmin__ = m.__isAdmin__
                    except:
                        __isAdmin__ = None
                    break

            if __isAdmin__ == "是":
                if req_dict.get("userid"):
                    # del req_dict["userid"]
                    pass
            else:
                #非管理员权限的表,判断当前表字段名是否有userid
                if "userid" in columns:
                    try:
                        pass
                    except:
                            pass
        #当列属性authTable有值(某个用户表)[该列的列名必须和该用户表的登陆字段名一致]，则对应的表有个隐藏属性authTable为”是”，那么该用户查看该表信息时，只能查看自己的
        try:
            __authTables__=fuwudingdan.__authTables__
        except:
            __authTables__=None

        if __authTables__!=None and  __authTables__!={} and __foreEndListAuth__=="是":
            for authColumn,authTable in __authTables__.items():
                if authTable==tablename:
                    try:
                        del req_dict['userid']
                    except:
                        pass
                    params = request.session.get("params")
                    req_dict[authColumn]=params.get(authColumn)
                    username=params.get(authColumn)
                    break
        
        if fuwudingdan.__tablename__[:7]=="discuss":
            try:
                del req_dict['userid']
            except:
                pass


        q = Q()

        msg['data']['list'], msg['data']['currPage'], msg['data']['totalPage'], msg['data']['total'], \
        msg['data']['pageSize']  = fuwudingdan.page(fuwudingdan, fuwudingdan, req_dict, request, q)

        return JsonResponse(msg)

def fuwudingdan_save(request):
    '''
    后台新增
    '''
    request.funname = __name__+"."+fuwudingdan_save.__name__
    request.operation = "新增服务订单"
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code, "data": {}}
        req_dict = request.session.get("req_dict")
        if 'clicktime' in req_dict.keys():
            del req_dict['clicktime']
        tablename=request.session.get("tablename")
        __isAdmin__ = None
        allModels = apps.get_app_config('main').get_models()
        for m in allModels:
            if m.__tablename__==tablename:

                try:
                    __isAdmin__ = m.__isAdmin__
                except:
                    __isAdmin__ = None
                break

        #获取全部列名
        columns=  fuwudingdan.getallcolumn( fuwudingdan, fuwudingdan)
        if tablename!='users' and req_dict.get("userid")!=None and 'userid' in columns  and __isAdmin__!='是':
            params=request.session.get("params")
            req_dict['userid']=params.get('id')

        if 'addtime' in req_dict.keys():
            del req_dict['addtime']

        idOrErr= fuwudingdan.createbyreq(fuwudingdan,fuwudingdan, req_dict,"否")
        if idOrErr is Exception:
            msg['code'] = crud_error_code
            msg['msg'] = idOrErr
        else:
            msg['data'] = idOrErr

        return JsonResponse(msg)

        error= fuwudingdan.createbyreq(fuwudingdan,fuwudingdan, req_dict,"否")
        if error!=None:
            msg['code'] = crud_error_code
            msg['msg'] = error

        return JsonResponse(msg)


def fuwudingdan_add(request):
    '''
    前台新增
    '''
    request.funname = __name__+"."+fuwudingdan_add.__name__
    request.operation = "新增服务订单"
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code, "data": {}}
        req_dict = request.session.get("req_dict")

        #获取全部列名
        columns=  fuwudingdan.getallcolumn( fuwudingdan, fuwudingdan)
        try:
            __authSeparate__=fuwudingdan.__authSeparate__
        except:
            __authSeparate__=None

        if __authSeparate__=="是":
            tablename=request.session.get("tablename")
            if tablename!="users" and 'userid' in columns:
                try:
                    req_dict['userid']=request.session.get("params").get("id")
                except:
                    pass

        try:
            __foreEndListAuth__=fuwudingdan.__foreEndListAuth__
        except:
            __foreEndListAuth__=None

        if __foreEndListAuth__ and __foreEndListAuth__!="否":
            tablename=request.session.get("tablename")
            if tablename!="users":
                req_dict['userid']=request.session.get("params").get("id")

        error= fuwudingdan.createbyreq(fuwudingdan,fuwudingdan, req_dict,"否")
        if error!=None:
            msg['code'] = crud_error_code
            msg['msg'] = error
        return JsonResponse(msg)

def fuwudingdan_thumbsup(request,id_):
    '''
     点赞：表属性thumbsUp[是/否]，刷表新增thumbsupnum赞和crazilynum踩字段，
    '''
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code, "data": {}}
        req_dict = request.session.get("req_dict")
        id_=int(id_)
        type_=int(req_dict.get("type",0))
        rets=fuwudingdan.getbyid(fuwudingdan,fuwudingdan,id_)

        update_dict={
        "id":id_,
        }
        if type_==1:#赞
            update_dict["thumbsupNumber"]=int(rets[0].get('thumbsupNumber'))+1
        elif type_==2:#踩
            update_dict["crazilyNumber"]=int(rets[0].get('crazilyNumber'))+1
        error = fuwudingdan.updatebyparams(fuwudingdan,fuwudingdan, update_dict)
        if error!=None:
            msg['code'] = crud_error_code
            msg['msg'] = error
        return JsonResponse(msg)


def fuwudingdan_info(request,id_):
    '''
    '''
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code, "data": {}}

        data = fuwudingdan.getbyid(fuwudingdan,fuwudingdan, int(id_))
        if len(data)>0:
            msg['data']=data[0]
            if msg['data'].__contains__("reversetime"):
                msg['data']['reversetime'] = msg['data']['reversetime'].strftime("%Y-%m-%d %H:%M:%S")
        #浏览点击次数
        try:
            __browseClick__= fuwudingdan.__browseClick__
        except:
            __browseClick__=None

        if __browseClick__=="是"  and  "clickNumber" in fuwudingdan.getallcolumn(fuwudingdan,fuwudingdan):
            try:
                clickNumber=int(data[0].get("clickNumber",0))+1
            except:
                clickNumber=0+1
            click_dict={"id":int(id_),"clickNumber":clickNumber,"clicktime":datetime.datetime.now()}
            ret=fuwudingdan.updatebyparams(fuwudingdan,fuwudingdan,click_dict)
            if ret!=None:
                msg['code'] = crud_error_code
                msg['msg'] = ret
        return JsonResponse(msg)

def fuwudingdan_detail(request,id_):
    '''
    '''
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code, "data": {}}

        data =fuwudingdan.getbyid(fuwudingdan,fuwudingdan, int(id_))
        if len(data)>0:
            msg['data']=data[0]
            if msg['data'].__contains__("addtime") and isinstance(msg['data']['addtime'], datetime.datetime):
                msg['data']['addtime'] = msg['data']['addtime'].strftime("%Y-%m-%d %H:%M:%S")

            if msg['data'].__contains__("reversetime"):
                if isinstance(msg['data']['reversetime'], datetime.datetime):
                    msg['data']['reversetime'] = msg['data']['reversetime'].strftime("%Y-%m-%d %H:%M:%S")
                else:
                    if msg['data']['reversetime'] != None:
                        reversetime = datetime.datetime.strptime(msg['data']['reversetime'], '%Y-%m-%d %H:%M:%S')
                        msg['data']['reversetime'] = reversetime.strftime("%Y-%m-%d %H:%M:%S")

        #浏览点击次数
        try:
            __browseClick__= fuwudingdan.__browseClick__
        except:
            __browseClick__=None

        if __browseClick__=="是"   and  "clickNumber"  in fuwudingdan.getallcolumn(fuwudingdan,fuwudingdan):
            try:
                clickNumber=int(data[0].get("clickNumber",0))+1
            except:
                clickNumber=0+1
            click_dict={"id":int(id_),"clickNumber":clickNumber,"clicktime":datetime.datetime.now()}

            ret=fuwudingdan.updatebyparams(fuwudingdan,fuwudingdan,click_dict)
            if ret!=None:
                msg['code'] = crud_error_code
                msg['msg'] = ret
        return JsonResponse(msg)


def fuwudingdan_update(request):
    '''
    '''
    request.funname = __name__+"."+fuwudingdan_update.__name__
    request.operation = "更新服务订单"
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code, "data": {}}
        req_dict = request.session.get("req_dict")
        if req_dict.get("mima") and "mima" not in fuwudingdan.getallcolumn(fuwudingdan,fuwudingdan) :
            del req_dict["mima"]
        try:
            del req_dict["clickNumber"]
        except:
            pass


        error = fuwudingdan.updatebyparams(fuwudingdan, fuwudingdan, req_dict)
        if error!=None:
            msg['code'] = crud_error_code
            msg['msg'] = error

        return JsonResponse(msg)


def fuwudingdan_delete(request):
    '''
    批量删除
    '''
    request.funname = __name__+"."+fuwudingdan_delete.__name__
    request.operation = "删除服务订单"
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code, "data": {}}
        req_dict = request.session.get("req_dict")

        error=fuwudingdan.deletes(fuwudingdan,
            fuwudingdan,
             req_dict.get("ids")
        )
        if error!=None:
            msg['code'] = crud_error_code
            msg['msg'] = error
        return JsonResponse(msg)


def fuwudingdan_vote(request,id_):
    '''
    浏览点击次数（表属性[browseClick:是/否]，点击字段（clickNumber），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1）
统计商品或新闻的点击次数；提供新闻的投票功能
    '''
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": mes.normal_code}


        data= fuwudingdan.getbyid(fuwudingdan, fuwudingdan, int(id_))
        for i in data:
            votenum=i.get('votenum')
            if votenum!=None:
                params={"id":int(id_),"votenum":votenum+1}
                error=fuwudingdan.updatebyparams(fuwudingdan,fuwudingdan,params)
                if error!=None:
                    msg['code'] = crud_error_code
                    msg['msg'] = error
        return JsonResponse(msg)

def fuwudingdan_importExcel(request):
    request.funname = __name__+"."+fuwudingdan_importExcel.__name__
    request.operation = "导入服务订单"
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}

        excel_file = request.FILES.get("file", "")
        file_type = excel_file.name.split('.')[1]
        
        if file_type in ['xlsx', 'xls']:
            data = xlrd.open_workbook(filename=None, file_contents=excel_file.read())
            table = data.sheets()[0]
            rows = table.nrows
            
            try:
                for row in range(1, rows):
                    row_values = table.row_values(row)
                    req_dict = {}
                    fuwudingdan.createbyreq(fuwudingdan, fuwudingdan, req_dict,"否")
                    
            except:
                pass
                
        else:
            msg.code = 500
            msg.msg = "文件类型错误"
                
        return JsonResponse(msg)

def fuwudingdan_sendemail(request):
    if request.method in ["POST", "GET"]:
        req_dict = request.session.get("req_dict")

        code = random.sample(['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'], 4)
        to = []
        to.append(req_dict['email'])

        send_mail('用户注册', '您的注册验证码是【'+''.join(code)+'】，请不要把验证码泄漏给其他人，如非本人请勿操作。', 'yclw9@qq.com', to, fail_silently = False)

        cursor = connection.cursor()
        cursor.execute("insert into emailregistercode(email,role,code) values('"+req_dict['email']+"','用户','"+''.join(code)+"')")

        msg = {
            "msg": "发送成功",
            "code": 0
        }

        return JsonResponse(msg)

# 推荐算法接口
def fuwudingdan_autoSort2(request):
    
    if request.method in ["POST", "GET"]:
        req_dict = request.session.get("req_dict")
        cursor = connection.cursor()
        leixing = set()
        try:
            cursor.execute("select inteltype from storeup where userid = %d"%(request.session.get("params").get("id"))+" and tablename = 'fuwudingdan' order by addtime desc")
            rows = cursor.fetchall()
            for row in rows:
                for item in row:
                    if item != None:
                        leixing.add(item)
        except:
            leixing = set()
        
        L = []
        cursor.execute("select * from fuwudingdan where $intelRecomColumn in ('%s"%("','").join(leixing)+"') union all select * from fuwudingdan where $intelRecomColumn not in('%s"%("','").join(leixing)+"')")
        desc = cursor.description
        data_dict = [dict(zip([col[0] for col in desc], row)) for row in cursor.fetchall()] 
        for online_dict in data_dict:
            for key in online_dict:
                if 'datetime.datetime' in str(type(online_dict[key])):
                    online_dict[key] = online_dict[key].strftime(
                        "%Y-%m-%d %H:%M:%S")
                else:
                    pass
            L.append(online_dict)


        return JsonResponse({"code": 0, "msg": '',  "data":{"currPage":1,"totalPage":1,"total":1,"pageSize":5,"list": L[0:int(req_dict["limit"])]}})

def fuwudingdan_value(request, xColumnName, yColumnName, timeStatType):
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        xColumnName=rename[xColumnName]
        yColumnName=rename[yColumnName]
        where = ' where 1 = 1 '
        token = request.META.get('HTTP_TOKEN')
        decode_str = eval(base64.b64decode(token).decode("utf8"))
        if decode_str['tablename'] == 'laoren':
            where = where + " and laoren ='{0}' ".format(decode_str['params']['laoren'])
        if decode_str['tablename'] == 'jiashu':
            where = where + " and yonghu ='{0}' ".format(decode_str['params']['yonghu'])
        if decode_str['tablename'] == 'gongzuorenyuan':
            where = where + " and gonghao ='{0}' ".format(decode_str['params']['gonghao'])
        sql = ''
        if timeStatType == '日':
            sql = "SELECT DATE_FORMAT({0}, '%Y-%m-%d') {0}, sum({1}) total FROM fuwudingdan {2} GROUP BY DATE_FORMAT({0}, '%Y-%m-%d') LIMIT 10".format(xColumnName, yColumnName, where, '%Y-%m-%d')

        if timeStatType == '月':
            sql = "SELECT DATE_FORMAT({0}, '%Y-%m') {0}, sum({1}) total FROM fuwudingdan {2} GROUP BY DATE_FORMAT({0}, '%Y-%m') LIMIT 10".format(xColumnName, yColumnName, where, '%Y-%m')

        if timeStatType == '年':
            sql = "SELECT DATE_FORMAT({0}, '%Y') {0}, sum({1}) total FROM fuwudingdan {2} GROUP BY DATE_FORMAT({0}, '%Y') LIMIT 10".format(xColumnName, yColumnName, where, '%Y')
        L = []
        cursor = connection.cursor()
        cursor.execute(sql)
        desc = cursor.description
        data_dict = [dict(zip([col[0] for col in desc], row)) for row in cursor.fetchall()] 
        for online_dict in data_dict:
            for key in online_dict:
                if 'datetime.datetime' in str(type(online_dict[key])):
                    online_dict[key] = online_dict[key].strftime(
                        "%Y-%m-%d %H:%M:%S")
                else:
                    pass
            L.append(online_dict)
        msg['data'] = L
        req_dict = request.session.get("req_dict")
        if "order" in req_dict:
            order = req_dict["order"]
            if order == "desc":
                msg['data'] = sorted(msg['data'], key=lambda x: x['total'],reverse=True)
            else:
                msg['data'] = sorted(msg['data'], key=lambda x: x['total'])
        else:
                msg['data'] = sorted(msg['data'], key=lambda x: x['total'],reverse=True)
        if "limit" in req_dict and int(req_dict["limit"]) < len(msg['data']):
            msg['data'] = msg['data'][:int(req_dict["limit"])]
        return JsonResponse(msg)

def fuwudingdan_o_value(request, xColumnName, yColumnName):
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        xColumnName=rename[xColumnName]
        yColumnName=rename[yColumnName]
        where = ' where 1 = 1 '
        token = request.META.get('HTTP_TOKEN')
        decode_str = eval(base64.b64decode(token).decode("utf8"))
        if decode_str['tablename'] == 'laoren':
            where = where + " and laoren ='{0}' ".format(decode_str['params']['laoren'])
        if decode_str['tablename'] == 'jiashu':
            where = where + " and yonghu ='{0}' ".format(decode_str['params']['yonghu'])
        if decode_str['tablename'] == 'gongzuorenyuan':
            where = where + " and gonghao ='{0}' ".format(decode_str['params']['gonghao'])
        sql = "SELECT {0}, sum({1}) AS total FROM fuwudingdan {2} GROUP BY {0} LIMIT 10".format(xColumnName, yColumnName, where)
        L = []
        cursor = connection.cursor()
        cursor.execute(sql)
        desc = cursor.description
        data_dict = [dict(zip([col[0] for col in desc], row)) for row in cursor.fetchall()] 
        for online_dict in data_dict:
            for key in online_dict:
                if 'datetime.datetime' in str(type(online_dict[key])):
                    online_dict[key] = online_dict[key].strftime(
                        "%Y-%m-%d %H:%M:%S")
                else:
                    pass
            L.append(online_dict)
        msg['data'] = L
        req_dict = request.session.get("req_dict")
        if "order" in req_dict:
            order = req_dict["order"]
            if order == "desc":
                msg['data'] = sorted(msg['data'], key=lambda x: x['total'],reverse=True)
            else:
                msg['data'] = sorted(msg['data'], key=lambda x: x['total'])
        else:
                msg['data'] = sorted(msg['data'], key=lambda x: x['total'],reverse=True)
        if "limit" in req_dict and int(req_dict["limit"]) < len(msg['data']):
            msg['data'] = msg['data'][:int(req_dict["limit"])]
        return JsonResponse(msg)

        # （按值统计）时间统计类型(多)
def fuwudingdan_valueMul(request, xColumnName, timeStatType):
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": []}

        req_dict = request.session.get("req_dict")

        where = ' where 1 = 1 '
        token = request.META.get('HTTP_TOKEN')
        decode_str = eval(base64.b64decode(token).decode("utf8"))
        if decode_str['tablename'] == 'laoren':
            where = where + " and laoren ='{0}' ".format(decode_str['params']['laoren'])
        if decode_str['tablename'] == 'jiashu':
            where = where + " and yonghu ='{0}' ".format(decode_str['params']['yonghu'])
        if decode_str['tablename'] == 'gongzuorenyuan':
            where = where + " and gonghao ='{0}' ".format(decode_str['params']['gonghao'])

        for item in req_dict['yColumnNameMul'].split(','):
            item = rename[item]
            sql = ''
            if timeStatType == '日':
                sql = "SELECT DATE_FORMAT({0}, '%Y-%m-%d') {0}, sum({1}) total FROM fuwudingdan {2} GROUP BY DATE_FORMAT({0}, '%Y-%m-%d') LIMIT 10".format(xColumnName, item, where, '%Y-%m-%d')

            if timeStatType == '月':
                sql = "SELECT DATE_FORMAT({0}, '%Y-%m') {0}, sum({1}) total FROM fuwudingdan {2} GROUP BY DATE_FORMAT({0}, '%Y-%m') LIMIT 10".format(xColumnName, item, where, '%Y-%m')

            if timeStatType == '年':
                sql = "SELECT DATE_FORMAT({0}, '%Y') {0}, sum({1}) total FROM fuwudingdan {2} GROUP BY DATE_FORMAT({0}, '%Y') LIMIT 10".format(xColumnName, item, where, '%Y')

            L = []
            cursor = connection.cursor()
            cursor.execute(sql)
            desc = cursor.description
            data_dict = [dict(zip([col[0] for col in desc], row)) for row in cursor.fetchall()]
            for online_dict in data_dict:
                for key in online_dict:
                    if 'datetime.datetime' in str(type(online_dict[key])):
                        online_dict[key] = online_dict[key].strftime(
                            "%Y-%m-%d %H:%M:%S")
                    else:
                        pass
                L.append(online_dict)
            msg['data'].append(L)
        return JsonResponse(msg)

#（按值统计(多)）
def fuwudingdan_o_valueMul(request, xColumnName):
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": []}

        req_dict = request.session.get("req_dict")

        where = ' where 1 = 1 '
        token = request.META.get('HTTP_TOKEN')
        decode_str = eval(base64.b64decode(token).decode("utf8"))
        if decode_str['tablename'] == 'laoren':
            where = where + " and laoren ='{0}' ".format(decode_str['params']['laoren'])
        if decode_str['tablename'] == 'jiashu':
            where = where + " and yonghu ='{0}' ".format(decode_str['params']['yonghu'])
        if decode_str['tablename'] == 'gongzuorenyuan':
            where = where + " and gonghao ='{0}' ".format(decode_str['params']['gonghao'])

        for item in req_dict['yColumnNameMul'].split(','):
            item = rename[item]
            sql = "SELECT {0}, sum({1}) AS total FROM fuwudingdan {2} GROUP BY {0} LIMIT 10".format(xColumnName, item, where)
            L = []
            cursor = connection.cursor()
            cursor.execute(sql)
            desc = cursor.description
            data_dict = [dict(zip([col[0] for col in desc], row)) for row in cursor.fetchall()]
            for online_dict in data_dict:
                for key in online_dict:
                    if 'datetime.datetime' in str(type(online_dict[key])):
                        online_dict[key] = online_dict[key].strftime(
                            "%Y-%m-%d %H:%M:%S")
                    else:
                        pass
                L.append(online_dict)
            msg['data'].append(L)

        return JsonResponse(msg)



def fuwudingdan_count(request):
    '''
    总数接口
    '''
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        req_dict = request.session.get("req_dict")
        where = ' where 1 = 1 '
        for key in req_dict:
            if req_dict[key] != None:
                where = where + " and key like '{0}'".format(req_dict[key])
        token = request.META.get('HTTP_TOKEN')
        decode_str = eval(base64.b64decode(token).decode("utf8"))
        if decode_str['tablename'] == 'laoren':
            where = where + " and laoren ='{0}' ".format(decode_str['params']['laoren'])
        if decode_str['tablename'] == 'jiashu':
            where = where + " and yonghu ='{0}' ".format(decode_str['params']['yonghu'])
        if decode_str['tablename'] == 'gongzuorenyuan':
            where = where + " and gonghao ='{0}' ".format(decode_str['params']['gonghao'])
        
        sql = "SELECT count(*) AS count FROM fuwudingdan {0}".format(where)
        count = 0
        cursor = connection.cursor()
        cursor.execute(sql)
        desc = cursor.description
        data_dict = [dict(zip([col[0] for col in desc], row)) for row in cursor.fetchall()] 
        for online_dict in data_dict:
            count = online_dict['count']
        msg['data'] = count

        return JsonResponse(msg)


def fuwudingdan_group(request, columnName):
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        
        where = ' where 1 = 1 '
        token = request.META.get('HTTP_TOKEN')
        decode_str = eval(base64.b64decode(token).decode("utf8"))
        if decode_str['tablename'] == 'laoren':
            where = where + " and laoren ='{0}' ".format(decode_str['params']['laoren'])
        if decode_str['tablename'] == 'jiashu':
            where = where + " and yonghu ='{0}' ".format(decode_str['params']['yonghu'])
        if decode_str['tablename'] == 'gongzuorenyuan':
            where = where + " and gonghao ='{0}' ".format(decode_str['params']['gonghao'])
        sql = "SELECT COUNT(*) AS total, " + columnName + " FROM fuwudingdan " + where + " GROUP BY " + columnName + " LIMIT 10" 
        
        L = []
        cursor = connection.cursor()
        cursor.execute(sql)
        desc = cursor.description
        data_dict = [dict(zip([col[0] for col in desc], row)) for row in cursor.fetchall()] 
        for online_dict in data_dict:
            for key in online_dict:
                if 'datetime.datetime' in str(type(online_dict[key])):
                    online_dict[key] = online_dict[key].strftime(
                        "%Y-%m-%d %H:%M:%S")
                else:
                    pass
            L.append(online_dict)
        msg['data'] = L
        req_dict = request.session.get("req_dict")
        if "order" in req_dict:
            order = req_dict["order"]
            if order == "desc":
                msg['data'] = sorted(msg['data'], key=lambda x: x['total'],reverse=True)
            else:
                msg['data'] = sorted(msg['data'], key=lambda x: x['total'])
        else:
                msg['data'] = sorted(msg['data'], key=lambda x: x['total'],reverse=True)
        if "limit" in req_dict and int(req_dict["limit"]) < len(msg['data']):
            msg['data'] = msg['data'][:int(req_dict["limit"])]
        return JsonResponse(msg)










