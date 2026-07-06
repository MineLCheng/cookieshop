<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ page
language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta charset="utf-8" />
    <title>订单</title>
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
        <table border="1" style="width: 1500px;margin-left:12%; font-weight:bold; ">
          <tr>
            <th colspan="10" style="text-align: center; height:30px;">
              <h2>我的订单列表</h2>
            </th>
          </tr>
          <tr style="text-align: center; color:red; height:80px;">
          	<td>订单号</td>
          	<td>商品数量</td>
          	<td>总价</td>
          	<td>订单状态</td>
          	<td>支付方式</td>
          	<td>姓名</td>
          	<td>地址</td>
          	<td>联系方式</td>
          	<td>付款时间</td>
          	<td>操作</td>
          </tr>
          <c:forEach var="order" items="${orderList}">
            <tr style="text-align: center; height:50px;">
              <td>
               	${order.get('id') }
              </td>
              <td>
                ${order.get('amount') }
              </td>
              <td>
              	${order.get('total') }
              </td>
              <td>
              <c:if test="${order.get('status') == 2 }">已支付</c:if>
              <c:if test="${order.get('status') == 3 }">已发货</c:if>
              <c:if test="${order.get('status') == 4 }">已完成</c:if>
              </td>
              <td>
                <c:if test="${order.get('paytype') == 1 }">微信</c:if>
                <c:if test="${order.get('paytype') == 2 }">支付宝</c:if>
              </td>
              <td>
                ${order.get('name') }
              </td>
              <td>
                ${order.get('address') }
              </td>
              <td>
                ${order.get('phone') }
              </td>
              <td>
                ${order.get('datetime') }
              </td>
              <td>
              	<c:if test="${order.get('status') == 2 }">
              		<button class="btn btn-success " type="button" onclick="delivered(${order.get('id') })">确认发货</button>&nbsp;&nbsp;&nbsp;&nbsp;
              	</c:if>
                <c:if test="${order.get('status') == 3 }">
                	<button class="btn btn-success " type="button" onclick="received(${order.get('id') })">确认收货</button>&nbsp;&nbsp;&nbsp;&nbsp;
                </c:if>
                	<button class="btn btn-primary " type="button" data-toggle="modal" onclick="detail(${order.get('id') })">查看详情</button>&nbsp;&nbsp;&nbsp;&nbsp;
              </td>
            </tr>
          </c:forEach>
          
          <tr style="text-align: right;">
          <td colspan="10">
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

  function pagePre(currentPage){
	  if(currentPage == '0'){
		  new $.zui.Messager("已经是第一页了", {
		    	icon: 'bell',
		    	placement: 'center',
		        type: 'important' // 定义颜色主题
		    }).show();
	  }else{
		  location.href = "${pageContext.request.contextPath}/order/orderList.action?currentPage="+(parseInt(currentPage) - 5);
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
			  location.href = "${pageContext.request.contextPath}/order/orderList.action?currentPage="+(parseInt(currentPage) + 5);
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
			  location.href = "${pageContext.request.contextPath}/order/orderList.action?currentPage=0";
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
			  location.href = "${pageContext.request.contextPath}/order/orderList.action?currentPage="+((parseInt(pageCount) - 1) * 5);
		  	}
		  }
	  
  	function delivered(id){
  		 location.href = "${pageContext.request.contextPath}/order/orderUpdate.action?status=3&id=" + id;
  	}
  	
	function received(id){
		 location.href = "${pageContext.request.contextPath}/order/orderUpdate.action?status=4&id=" + id;
  	}
	
	function detail(id){
		 location.href = "${pageContext.request.contextPath}/order/orderDetail.action?id=" + id;
 	}

	</script>
	

  <div class="modal fade" id="myModal">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">×</span><span class="sr-only">关闭</span></button>
          <h4 class="modal-title">订单详情</h4>
        </div>
        
        <div class="modal-body">
          <c:forEach var="goods" items="${goodsList }">
          <table>
          	<tr>
          		<td>
          		   <a href="${pageContext.request.contextPath}${goods.get('cover')}" data-toggle="lightbox" data-group=""><img style="width: 150px; height: 150px;" src="${pageContext.request.contextPath}${goods.get('cover')}" alt=""></a>
          		</td>
          		<td>
          			<span>商品名称：${goods.get('name') }</span>
          			<span>价格：${goods.get('price') }</span>
          			<span>购买件数：${goods.get('amount') }</span>
          		</td>
          	</tr>
         	<tr>
         		<td colspan="2">
         			<h3>描述${goods.get('intro') }</h3>
         		</td>
         	</tr>
          </table>
          </c:forEach>
        </div>

      </div>
    </div>
  </div>
  <c:if test="${!empty goodsList }">
	<script type="text/javascript">
	$('#myModal').modal('show', 'fit');
</script>
	</c:if>
</body>
</html>


