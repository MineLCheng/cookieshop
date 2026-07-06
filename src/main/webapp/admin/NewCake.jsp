<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ page
language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta charset="utf-8" />
    <title>新品</title>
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
    <link href="${pageContext.request.contextPath}/lib/board/zui.board.min.css" rel="stylesheet">
    <script
      type="text/javascript"
      src="${pageContext.request.contextPath}/js/jquery-3.0.0.js"
    ></script>
    <script
      type="text/javascript"
      src="${pageContext.request.contextPath}/js/zui.js"
    ></script>
    <script 
    type="text/javascript"
    src="${pageContext.request.contextPath}/lib/board/zui.board.min.js"></script>
  </head>
  <body>
    <jsp:include page="/admin/head.jsp"></jsp:include>
    
    <div class="panel" >
  <div class="panel-heading" style="width:800px; float:left;">
    <div id="myNiceCarousel" class="carousel slide" data-ride="carousel">
  <!-- 圆点指示器 -->
  <ol class="carousel-indicators">
    <li data-target="#myNiceCarousel" data-slide-to="0" class="active"></li>
    <li data-target="#myNiceCarousel" data-slide-to="1"></li>
    <li data-target="#myNiceCarousel" data-slide-to="2"></li>
  </ol>

  <!-- 轮播项目 -->
  <div class="carousel-inner" style="width:770px; height:250px;" >
    <div class="item active">
 <img alt="Third slide"  style="width:100%; height:100%;" src="${pageContext.request.contextPath}/images/RC1.jpg">
      <div class="carousel-caption">
        <h3>半熟芝士</h3>
        <p>:)</p>
      </div>
    </div>
    <div class="item">
   <img alt="First slide"  style="width:100%; height:100%;"  src="${pageContext.request.contextPath}/images/R-C.jpeg">
      <div class="carousel-caption">
        <h3>草莓冰淇淋</h3>
        <p>0.0</p>
      </div>
    </div>
    <div class="item">
        <img alt="Second slide" style="width:100%; height:100%;"  src="${pageContext.request.contextPath}/images/OIP-C.jpeg">
      <div class="carousel-caption">
        <h3>玫瑰舒芙蕾</h3>
        <p>最后一张咯~</p>
      </div>
    </div>
  </div>

  <!-- 项目切换按钮 -->
  <a class="left carousel-control" href="#myNiceCarousel" data-slide="prev">
    <span class="icon icon-chevron-left"></span>
  </a>
  <a class="right carousel-control" href="#myNiceCarousel" data-slide="next">
    <span class="icon icon-chevron-right"></span>
  </a>
</div>
  </div>
  

  <!-- .board 为单个容器 -->
  <div class="board panel" style="position:absolute ;left: 75px;top:380px; width:600px; height:440px; z-index: 1">
    <div class="panel-heading">
      <strong>新闻NEWS</strong>
    </div>
    <div class="panel-body">
      <div class="board-list">
        <!-- 使用 .board-item 来标识可以操作的条目 -->
        <div class="board-item">六月芝士节！启动！</div>
        <br />
        <div class="board-item">新品特色蜂蜜蛋糕震撼上市！</div>
        <br />
        <div class="board-item">草莓冰淇淋特售九折！第二件半价</div>
        <br />
        <div class="board-item">台湾大师亲临制作半熟芝士！</div>
        <br />
        <!-- 为 .board-item 添加 .disabled-dorp 类来禁止移动此条目 -->
        <div class="board-item">意大利芝士饼干限时回归！</div>
      </div>
    </div>
  </div>
  
  <div class="panel-body" style="float:left;width:700px">
   <c:forEach var="order" items="${orderCakeList }">
   	<table>
   		<tr>
   			<td rowspan="2">
   				  <a href="${pageContext.request.contextPath}${order.get('cover')}" data-toggle="lightbox" data-group=""><img style="width: 100px; height: 100px;" src="${pageContext.request.contextPath}${order.get('cover')}" alt=""></a>
   				    <a href="${pageContext.request.contextPath}${order.get('image1')}" data-toggle="lightbox" data-group=""><img style="width: 100px; height: 100px;" src="${pageContext.request.contextPath}${order.get('image1')}" alt=""></a>
   				     
   			</td>
   			<td>
   				<span style="font-size:20px;font-weight:bold;margin-left:30px;">新品名称：</span>
   				<span style="color:red; font-weight:bolder; font-size:45px;">${order.get('name') }</span>
   			</td>
   		</tr>
   		<tr>
   			<td>
   				<span style="font-size:20px;font-weight:bold;margin-left:14px;">介绍：</span>
   				<span style="color:red; font-weight:bolder; font-size:12px;">${order.get('intro') }</span>&nbsp;
   				&nbsp;&nbsp;&nbsp;<a class="btn btn-primary" href="${pageContext.request.contextPath}/cart/addToCart.action?flag=4&id=${order.get('id') }">加入购物车</a>
   			</td>
   		</tr>
   	</table>
   	<div style="margin-top:15px"></div>
   </c:forEach>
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

</script>
</body>
</html>


