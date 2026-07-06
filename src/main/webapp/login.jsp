<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ page
language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta charset="UTF-8" />
    <title>登陆页面</title>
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
    <style style="text/css" rel="stylesheet">
      .row {
        margin-left: 35%;
        margin-top: 15%;
        margin-bottom:12%;
      }
      .panel-body {
        margin: 15px;
      }
      .btn {
        margin-left: 15%;
      }
      .container-fluid{
      padding-left:30px;
      padding-top:15px;
      }
      .row .col-md-6 .panel .panel-heading h1{
      	margin-left: 45%;
      	color:blue;
      }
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
  
  <nav class="navbar navbar-inverse" role="navigation">
 <nav class="navbar" role="navigation">
  <div class="container-fluid">
    <div class="navbar-header">
      <button type="button" class="navbar-toggle" data-toggle="collapse" data-target=".navbar-collapse-example">
        <span class="sr-only">切换导航</span>
        <span class="icon-bar"></span>
        <span class="icon-bar"></span>
        <span class="icon-bar"></span>
      </button>
      <a class="navbar-brand" href="#">蛋糕商城</a>
    </div>
    <div class="collapse navbar-collapse navbar-collapse-example">
      <ul class="nav navbar-nav">
<li><a href="${pageContext.request.contextPath}/regist.jsp">注册</a></li>
<li  class="active"><a href="${pageContext.request.contextPath}/login.jsp">登录</a></li>
      </ul>
      <form class="navbar-form navbar-right" role="search">
        <div class="input-group">
  <div class="input-control search-box search-box-circle has-icon-left has-icon-right search-example" id="searchboxExample">
  </div>
</div>
      </form>
    </div><!-- END .navbar-collapse -->
  </div>
</nav>
</nav>
    <div class="row">
      <div class="col-md-6">
        <div class="panel">
          <div class="panel-heading">
            <h1 >登录</h1>
          </div>

          <div class="panel-body">
            <form
              action="${pageContext.request.contextPath}/user/login.action"
              method="post"
            >
              <div class="input-group">
                <span class="input-group-addon">用户名：</span>
                <input
                  type="text"
                  class="form-control"
                  placeholder="请输入用户名"
                  name="username"
                  id="username"
                />
              </div>
			 <br />
              <div class="input-group">
                <span class="input-group-addon">密码：</span>
                <input
                  type="text"
                  class="form-control"
                  placeholder="请输入密码"
                  name="password"
                  id="password"
                />
              </div>
               <br />
              <a href="${pageContext.request.contextPath}/regist.jsp">没有账号，去注册</a>
              <button class="btn btn-lg btn-primary" type="submit">
                立即登录
              </button>
            </form>
          </div>
        </div>
      </div>
    </div>

<jsp:include page="/admin/bottom.jsp"></jsp:include>
<c:if test="${!empty msg }">
    <script type="text/javascript">
    new $.zui.Messager(${msg}, {
    	icon: 'bell',
    	placement: 'center',
        type: 'warning' // 定义颜色主题
    }).show();
    </script>
    </c:if>
  
  </body>
</html>
