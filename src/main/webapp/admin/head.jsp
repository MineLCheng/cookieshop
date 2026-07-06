<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ page
language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<nav class="navbar navbar-inverse" role="navigation">
  <nav class="navbar" role="navigation">
    <div class="container-fluid">
      <!-- 导航头部 -->
      <div class="navbar-header">
        <!-- 移动设备上的导航切换按钮 -->
        <button
          type="button"
          class="navbar-toggle"
          data-toggle="collapse"
          data-target=".navbar-collapse-example"
        >
          <span class="sr-only">切换导航</span>
          <span class="icon-bar"></span>
          <span class="icon-bar"></span>
          <span class="icon-bar"></span>
        </button>
        <!-- 品牌名称或logo -->
        <a class="navbar-brand" href="${pageContext.request.contextPath}/goods/goodsList.action">蛋糕商城</a>
      </div>
      <!-- 导航项目 -->
      <div class="collapse navbar-collapse navbar-collapse-example">
        <!-- 一般导航项目 -->
        <ul class="nav navbar-nav">
          <li <c:if test="${flag == 1 }">class="active" </c:if>  >
          <a href="${pageContext.request.contextPath}/goods/goodsList.action">首页</a>
          </li>
          <!-- 导航中的下拉菜单 -->
          <c:if test="${flag == 1 }">
          
          <li class="dropdown">
            <a
              href="your/nice/url"
              class="dropdown-toggle"
              data-toggle="dropdown"
              >商品分类 <b class="caret"></b
            ></a>
            <ul class="dropdown-menu" role="menu">
              <c:forEach var="types" items="${typeList }">
                <li>
                  <a
                    href="${pageContext.request.contextPath}/goods/goodsList.action?typeid=${types.getId() }"
                    >${types.getName() }</a
                  >
                </li>
              </c:forEach>
            </ul>
          </li>
          </c:if>
          <li <c:if test="${flag == 3 }">class="active"</c:if>>
          <a href="${pageContext.request.contextPath}/order/topSeller.action">热销</a>
          </li>
          <li>
          <a href="${pageContext.request.contextPath}/order/NewCake.action">新品</a>
          </li>
          <li>
            <a href="${pageContext.request.contextPath}/regist.jsp">注册</a>
          </li>
          <li>
            <a href="${pageContext.request.contextPath}/user/loginout.action"
              >退出登录</a
            >
          </li>
          <li <c:if test="${flag == 2 }">class="active"</c:if> ><a href="${pageContext.request.contextPath}/order/orderList.action">我的订单</a></li>
        </ul>
        <!-- 右侧的导航项目 -->
        <ul class="nav navbar-nav navbar-right">
          <li>
            <a href="${pageContext.request.contextPath}/cart/cartList.action"><i class="icon icon-shopping-cart icon-2x"></i><span class="label label-badge label-success">${count }</span></a>
          </li>
        </ul>
        <!-- 导航中的表单 -->
        <c:if test="${flag == 1 }">
        <form class="navbar-form navbar-right" role="search">
          <div class="input-group">
            <div
              class="input-control search-box search-box-circle has-icon-left has-icon-right search-example"
              id="searchboxExample"
            >
              <input
                id="name"
                type="search"
                class="form-control search-input"
                placeholder="搜索"
              />
              <label for="name" class="input-control-icon-left search-icon"
                ><i class="icon icon-search"></i
              ></label>
              <span class="input-group-btn">
                <button
                  class="btn btn-primary"
                  type="button"
                  onclick="query()"
                >
                  搜索
                </button>
              </span>
            </div>
          </div>
        </form>
        </c:if>
      </div>
      <!-- END .navbar-collapse -->
    </div>
  </nav>
</nav>
