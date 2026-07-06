<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ page
language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta charset="utf-8" />
    <title>购物车</title>
    <link
      style="text/css"
      rel="stylesheet"
      href="${pageContext.request.contextPath}/css/zui.css"
    />
    <link
      style="text/css"
      rel="stylesheet"
      href="${pageContext.request.contextPath}/css/main.css"
    />
    <script
      type="text/javascript"
      src="${pageContext.request.contextPath}/js/jquery-3.0.0.js"
    ></script>
    <script
      type="text/javascript"
      src="${pageContext.request.contextPath}/js/zui.js"
    ></script>
    <style>
    	     body {
    background-image: url(${pageContext.request.contextPath}/images/RC2.jpg);
    background-position: center center;
    background-repeat: repeat;
    background-attachment: fixed;
    background-size: cover;
 
}
    </style>
  </head>
  <body>
    <jsp:include page="/admin/head.jsp"></jsp:include>

    <div class="panel">
      <div class="panel-body">
        <table border="1" style="width: 1000px;margin-left:20%; font-weight:bold; ">
          <tr>
            <th colspan="5" style="text-align: center;">
              <h2>购物车列表</h2>
            </th>
          </tr>
          <tr style="text-align: center;">
            <td>图片</td>
            <td>商品名称</td>
            <td>单价</td>
            <td>数量</td>
            <td>操作</td>
          </tr>
          <c:forEach var="cart" items="${cartList}">
            <tr style="text-align: center;">
              <td>
                <a href="${pageContext.request.contextPath}${cart.get('cover')}" data-toggle="lightbox" data-group=""><img style="width: 150px; height: 150px;" src="${pageContext.request.contextPath}${cart.get('cover')}" alt=""></a>
              </td>
              <td>
                ${cart.get('name')}
              </td>
              <td>
                ${cart.get('price')}
              </td>
              <td>
                ${cart.get('amount')}
              </td>
              <td>
                <button class="btn btn-success " type="button" onclick="add(${cart.get('good_id')})">+</button>&nbsp;&nbsp;&nbsp;&nbsp;
                <button class="btn btn-warning " type="button" onclick="sub(${cart.get('good_id')})">-</button>&nbsp;&nbsp;&nbsp;&nbsp;
                <button class="btn btn-danger " type="button" onclick="del(${cart.get('good_id')})">X</button>
              </td>
            </tr>
          </c:forEach>
          <tr>
            <td>总价：<span style="color:red; font-size: 20px; font-weight: bolder;">${totalPrice }</span></td>
            <c:if test="${!empty totalPrice}">
              <td colspan="4" style="text-align: right;"><button type="button" class="btn btn-lg btn-primary" data-toggle="modal" data-target="#myModal">立即支付</button></td>
            </c:if>
          </tr>
          <tr style="text-align: right;">
          <td colspan="5">
            总共${totalCount }条记录&nbsp;&nbsp;&nbsp;&nbsp;总共${pageCount }页&nbsp;&nbsp;&nbsp;&nbsp;当前第${currentPage+1 }页
            <a href="javascript:pageHome(${currentPage })">首页</a>&nbsp;&nbsp;|&nbsp;&nbsp;
            <a href="javascript:pagePre(${currentPage })">上一页</a>&nbsp;&nbsp;|&nbsp;&nbsp;
            <a href="javascript:pageNext(${currentPage })">下一页</a>&nbsp;&nbsp;|&nbsp;&nbsp;
            <a href="javascript:pageEnd(${currentPage })">尾页</a>&nbsp;&nbsp;
          </td>
        </tr>
        </table>
      </div>
    </div>

    <jsp:include page="/admin/bottom.jsp"></jsp:include>
    <br />
    <button
      onclick="location.href='${pageContext.request.contextPath}/user/loginout.action'"
    >
      退出
    </button>
    <c:if test="${!empty msg }">
    <script type="text/javascript">
    new $.zui.Messager("${msg}", {
    	icon: 'bell',
    	placement: 'center',
        type: 'success' // 定义颜色主题
    }).show();
   
    </script>
    </c:if>
<script type="text/javascript">
var pageCount = '${pageCount}'
function add(good_id){
    location.href = "${pageContext.request.contextPath}/cart/add.action?goodid="+good_id;
  }
  function sub(good_id){
    location.href = "${pageContext.request.contextPath}/cart/sub.action?goodid="+good_id;
  }
  function del(good_id){
    if(confirm("Are you sure you want to delete?"))
    location.href = "${pageContext.request.contextPath}/cart/del.action?goodid="+good_id;
  }
  function pagePre(currentPage){
	  if(currentPage == '0'){
		  new $.zui.Messager("已经是第一页了", {
		    	icon: 'bell',
		    	placement: 'center',
		        type: 'important' // 定义颜色主题
		    }).show();
	  }else{
		  location.href = "${pageContext.request.contextPath}/cart/cartList.action?currentPage="+(parseInt(currentPage) - 1);
	  }
  }
	  function pageNext(currentPage){
		  if(parseInt(currentPage) + 1 == pageCount){
			  new $.zui.Messager("已经是最后一页了", {
			    	icon: 'bell',
			    	placement: 'center',
			        type: 'important' // 定义颜色主题
			    }).show();
		  }else{
			  location.href = "${pageContext.request.contextPath}/cart/cartList.action?currentPage="+(parseInt(currentPage) + 1);
		  }
	  }
	  
	  function pageHome(currentPage){
		  if(currentPage == '0'){
			  new $.zui.Messager("已经是首页了", {
			    	icon: 'bell',
			    	placement: 'center',
			        type: 'important' // 定义颜色主题
			    }).show();
		  }else{
			  location.href = "${pageContext.request.contextPath}/cart/cartList.action?currentPage=0";
		  	}
		  }
	  
	  function pageEnd(currentPage){
		  if(parseInt(currentPage) + 1 == pageCount){
			  new $.zui.Messager("已经是尾页了", {
			    	icon: 'bell',
			    	placement: 'center',
			        type: 'important' // 定义颜色主题
			    }).show();
		  }else{
			  location.href = "${pageContext.request.contextPath}/cart/cartList.action?currentPage="+(parseInt(pageCount) - 1);
		  	}
		  }
  
</script>
  </body>
  <div class="modal fade" id="myModal">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">×</span><span class="sr-only">关闭</span></button>
          <h4 class="modal-title">请输入收货信息</h4>
        </div>
        <form action="${pageContext.request.contextPath}/cart/pay.action" method="post">
        <div class="modal-body">
          
            <div class="form-group">
              <label for="exampleInputAccount1">收货人</label>
              <input type="text" class="form-control" id="exampleInputAccount1" placeholder="" value="${user.getName()}" name="name">
            </div>
            <div class="form-group">
              <label for="exampleInputPassword1">电话</label>
              <input type="password" class="form-control" id="exampleInputPassword1" placeholder="" value="${user.getPhone()}" name="phone">
            </div>
            <div class="form-group">
              <label for="exampleInputPassword1">地址</label>
              <input type="password" class="form-control" id="exampleInputPassword1" placeholder="" value="${user.getAddress()}" name="address">
            </div>
            <div class="form-group">
              <label class="radio-inline">
                <input type="radio" name="exampleRadioOption1" value="1"> 微信
                <img src="../images/wechat.jpg" width="150px" height="150px" alt="">
              </label>
            </div>
            <div class="form-group">
              <label class="radio-inline">
                <input type="radio" style="float: left;" value="2" checked="checked" name="exampleRadioOption1"> 支付宝
                <img src="../images/alipay.jpg" width="150px" height="150px" alt="">
              </label>
            </div>
            <h2> 总金额：<span class="">￥</span>${totalPrice}</h2>
            <input type="hidden" value="${totalPrice}" name="total" id="total">
            <div class="modal-footer">
              <button type="button" class="btn btn-default" data-dismiss="modal">取消</button>
              <button type="submit" class="btn btn-primary">付款</button>
            </div>
        </div>
      </form>
      </div>
    </div>
  </div>
</html>


