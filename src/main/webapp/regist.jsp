<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ page
language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta charset="UTF-8" />
    <title>注册页面</title>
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
   .row {
        margin-left: 35%;
        margin-top: 10%;
        margin-bottom:10%;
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
      	margin-left: 43%;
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
    <!-- 导航头部 -->
    <div class="navbar-header">
      <!-- 移动设备上的导航切换按钮 -->
      <button type="button" class="navbar-toggle" data-toggle="collapse" data-target=".navbar-collapse-example">
        <span class="sr-only">切换导航</span>
        <span class="icon-bar"></span>
        <span class="icon-bar"></span>
        <span class="icon-bar"></span>
      </button>
      <!-- 品牌名称或logo -->
      <a class="navbar-brand" href="#">蛋糕商城</a>
    </div>
    <!-- 导航项目 -->
    <div class="collapse navbar-collapse navbar-collapse-example">
      <!-- 一般导航项目 -->
      <ul class="nav navbar-nav">
        
       
<li  class="active"><a href="${pageContext.request.contextPath}/regist.jsp">注册</a></li>
<li><a href="${pageContext.request.contextPath}/login.jsp">登录</a></li>
      </ul>
  
          <!-- 右侧的导航项目 -->
      <!-- 导航中的表单 -->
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
            <h1>用户注册</h1>
          </div>

          <div class="panel-body">
            <form
              action="${pageContext.request.contextPath}/user/regist.action"
              method="post"
            >
              <div class="input-group">
                <span class="input-group-addon">账号：&nbsp;<font style="color:red;">*</font></span>
                <input
                  type="text"
                  class="form-control"
                  placeholder="请输入用户名"
                  name="username"
                  id="username"
                  required
                />
                
              </div>
			<br />

              <div class="input-group">
                <span class="input-group-addon">密码：&nbsp;<font style="color:red;">*</font></span>
                <input
                  type="password"
                  class="form-control"
                  placeholder="请输入密码"
                  name="password"
                  id="password"
                  required
                />
                
              </div>
              <br />
              
               <div class="input-group">
                <span class="input-group-addon">邮箱：&nbsp;<font style="color:red;">*</font></span>
                <input
                  type="text"
                  class="form-control"
                  placeholder="请输入邮箱"
                  name="email"
                  id="email"
                  required
                />
                
              </div>
              <br />
              
               <div class="input-group">
                <span class="input-group-addon">姓名：&nbsp;<font style="color:red;">*</font></span>
                <input
                  type="text"
                  class="form-control"
                  placeholder="请输入真实姓名"
                  name="name"
                  id="name"
                  required
                />
               
              </div>
              <br />
              
              
              
   <div class="input-group">
                <span class="input-group-addon">电话：&nbsp;<font style="color:red;">*</font></span>
                <input
                  type="text"
                  class="form-control"
                  placeholder="请输入电话号码"
                  name="phone"
                  id="phone"
                  required
                />
                
              </div>
             
<br />
<div class="input-group">
                <span class="input-group-addon">地址：&nbsp;<font style="color:red;">*</font></span>
                <input
                  type="text"
                  class="form-control"
                  placeholder="请输入地址"
                  name="address"
                  id="address"
                  required
                />
               
              </div>
               <br />
              <a href="${pageContext.request.contextPath}/login.jsp">已有账号，去登录</a>
              <button class="btn btn-lg btn-primary" type="submit">
                立即注册
              </button>
            </form>
            
          </div>
        </div>
      </div>
    </div>
    <jsp:include page="/admin/bottom.jsp"></jsp:include>
    <c:if test="${!empty msg }">
    <script type="text/javascript">
    new $.zui.Messager('${msg}', {
    	icon: 'bell',
    	placement: 'center',
        type: 'warning' // 定义颜色主题
    }).show();
    </script>
    </c:if>
  </body>
</html>
