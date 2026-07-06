<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ page
language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta charset="utf-8" />
    <title>蛋糕商城首页</title>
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
  </head>
  <body>
    <jsp:include page="/admin/head.jsp"></jsp:include>

    <div class="panel">
      <div class="panel-body" style="margin-left:18%;">
        <c:forEach var="goods" items="${goodsList }">
          <table width="1900px" heigth="600px" >
            <tr>
              <td style="text-align: center; width: 500px; height: 300px">
                <h1 class="header-dividing" style="font-size: 60px;">${goods.getName() }</h1>
                <h3 style="color: blueviolet;margin-right: 200px;">今日精选推荐</h3>
                <span class="label label-badge label-primary">可爱蛋糕</span>
              </td>
              <td rowspan="2">
                <img src="${pageContext.request.contextPath}${goods.getCover()}" alt="">
              </td>
            </tr>
            <tr>
              <td>
                <button class="btn btn-success" type="button" style="margin-left: 110px;" onclick="addToCart(${goods.getId()})">加入购物车</button>
                <button class="btn btn-success" type="button" style="margin-left: 30px;" onclick="GoodsDetail(${goods.getId()})">查看详情</button>
              </td>
            </tr>
          </table>
          <br />
        </c:forEach>
      </div>
    </div>

    <jsp:include page="/admin/bottom.jsp"></jsp:include>
    <br />
    <button
      onclick="location.href='${pageContext.request.contextPath}/user/loginout.action'"
    >
      退出
    </button>
    <script type="text/javascript">
      function query() {
        var name = document.getElementById("name").value;
        location.href =
          "${pageContext.request.contextPath}/goods/goodsList.action?name=" + name;
      }
      function GoodsDetail(id){
         location.href =
          "${pageContext.request.contextPath}/goods/goodsList.action?id=" + id;
      }
      function addToCart(id){
          location.href =
           "${pageContext.request.contextPath}/cart/addToCart.action?id=" + id;
       }
    </script>
  </body>
</html>