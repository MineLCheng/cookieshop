<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ page
language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta charset="utf-8" />
    <title>商品详情</title>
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
      <div class="panel-body">
        <table>
            <tr>
                <td style="padding-left:170px; width:500px">
                <a href="${pageContext.request.contextPath}${goodsList.get(0).getCover() }" data-toggle="lightbox" data-group="image-group-1"><img src="${pageContext.request.contextPath}${goodsList.get(0).getCover() }" class="img-rounded" alt=""></a>
                </td>
                <td style="padding-left:40px;">
                    <span style="font-size:40px; color:RGB(46,139,87); font-weight:bloder">商品名称：${goodsList.get(0).getName() }</span><br />
                    <span style="font-size:30px; color:RGB(146,0,211); font-weight:bloder">所属类型：${typeList.get(0).getName() }</span><br />
                    <span style="font-size:30px; color:RGB(0,71,133); font-weight:bloder">${goodsList.get(0).getIntro() }</span><br />
                    <span style="font-size:30px; color:RGB(255,0,0); font-weight:bloder">价格：${goodsList.get(0).getPrice() }</span><br />
                    <span style="font-size:30px; color:RGB(255,0,0); font-weight:bloder">库存：${goodsList.get(0).getStock() }</span><br />
                    <a class="btn btn-primary" href="${pageContext.request.contextPath}/cart/addToCart.action?id=${goodsList.get(0).getId() }">添加商品</a>
                </td>
            </tr>
            <tr>
                <td colspan="2">
                    <a href="${pageContext.request.contextPath}${goodsList.get(0).getCover() }" data-toggle="lightbox" data-group="image-group-1"><img src="${pageContext.request.contextPath}${goodsList.get(0).getCover() }" class="img-rounded" alt="" style="width:200px; height:200px; margin-left:80px; margin-top:20px"></a>
                    <a href="${pageContext.request.contextPath}${goodsList.get(0).getImage1() }" data-toggle="lightbox" data-group="image-group-1"><img src="${pageContext.request.contextPath}${goodsList.get(0).getImage1() }" class="img-rounded" alt="" style="width:200px; height:200px; margin-top:20px"></a>
                    <a href="${pageContext.request.contextPath}${goodsList.get(0).getImage2() }" data-toggle="lightbox" data-group="image-group-1"><img src="${pageContext.request.contextPath}${goodsList.get(0).getImage2() }" class="img-rounded" alt="" style="width:200px; height:200px; margin-top:20px"></a>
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
      function query() {
        var name = document.getElementById("name");
        location.href =
          "${pageContext.request.contextPath}/goods/goodsList.action?name=" + name;
      }
      function GoodsDetail(id){
         location.href =
          "${pageContext.request.contextPath}/goods/goodsList.action?id=" + id;
      }
    </script>
  </body>
</html>