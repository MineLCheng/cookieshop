<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ page
language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta charset="utf-8" />
    <title>后台管理</title>
    <link
      style="text/css"
      rel="stylesheet"
      href="${pageContext.request.contextPath}/css/bootstrap.css"
    />
   
    <script
      type="text/javascript"
      src="${pageContext.request.contextPath}/js/application.js"
    ></script>

  </head>
  <body>
   
    <nav id="primary" class="main-nav collapsible-nav">
      <a id="sidebar-brand" href="../pages/dashboard.html"> 后台管理页面 </a>
      <button
        type="button"
        class="btn btn-navbar btn-inverse"
        data-toggle="collapse"
        data-target=".nav-collapse"
      >
        <i class="icon-reorder"></i>
      </button>

      <ul class="nav-collapse collapse">
        <li class="profile">
          <a
            href="#profile-opts"
            class="accordion-toggle"
            data-toggle="collapse"
          >
            <span class="text" id="profile-text">
              管理员 <b class="caret"></b>
            </span>
          </a>

          <ul id="profile-opts" class="collapse secondary">
            <li class="">
              <a href="#"> 设置 </a>
            </li>
            <li class="">
              <a href="#"> 更改密码 </a>
            </li>
         
          </ul>
        </li>

        <li class="">
          <a href="${pageContext.request.contextPath}/user/loginout.action">
            <span class="icon">
              <i class="icon-dashboard"></i>
            </span>
            <span class="text"> 退出登录</span>
          </a>
        </li>
      </ul>
    </nav>
    <div class="top-bar">
      <a id="topbar-brand" class="brand" href="#">
        后台管理页面
      </a>

      <ul class="top-notifications">
        <li class="dropdown">
          <a class="dropdown-toggle" data-toggle="dropdown" href="#">
            消息 <span class="badge dark-blue">3</span>
          </a>
          <ul id="messages" class="dropdown-menu top-bar-list">
            <li><a>新消息</a></li>
            <li>
              <a>Inbox <span class="count">(8)</span></a>
            </li>
            <li><a>Sent</a></li>
            <li><a>Drafts</a></li>
          </ul>
        </li>
      </ul>
    </div>
    <section id="main">
      <div class="row-fluid">
        <div class="span12">
          <hr class="main" />
          <ul class="breadcrumbs">
            <li>
              <a class="crumb" href="#">首页</a>
              <span class="divider">/</span>
            </li>
            <li>
              <a class="crumb" href="#">后台管理</a>
              <span class="divider">/</span>
            </li>
          </ul>
          <hr class="main" />
        </div>
      </div>

      <div class="container-fluid">
        <div class="row-fluid">
          <div class="span12">
            <div class="box bordered">
              <div class="box inner light-gray">
                <div class="row-fluid padded10">
                  <div class="span2 center">
                    <div class="stat-box medium-blue">
                      <i class="icon-group icon-large"></i>
                      <span class="count">134</span>
                    </div>
                  </div>

                  <div class="span2 center">
                    <div class="stat-box dark-blue">
                      <i class="icon-bell icon-large"></i>
                      <span class="count">23</span>
                    </div>
                  </div>

                  <div class="span2 center">
                    <div class="stat-box border-blue">
                      <i class="icon-umbrella icon-large"></i>
                      <span class="count">220</span>
                    </div>
                  </div>

                  <div class="span2 center">
                    <div class="stat-box text-blue">
                      <i class="icon-hand-right icon-large"></i>
                      <span class="count">204</span>
                    </div>
                  </div>

                  <div class="span2 center">
                    <div class="stat-box dark-blue">
                      <i class="icon-envelope icon-large"></i>
                      <span class="count">32</span>
                    </div>
                  </div>

                  <div class="span2 center">
                    <div class="stat-box medium-blue">
                      <i class="icon-comments-alt icon-large"></i>
                      <span class="count">65</span>
                    </div>
                  </div>
                </div>
              </div>

              <div class="row-fluid">
                <div class="span7">
                  <div class="padded">
                    <div class="section-title">受众概述</div>
                    <div
                      class="chart"
                      id="site-visits"
                      style="width: 100%; height: 330px"
                    ></div>
                  </div>
                </div>

                <div class="span5">
                  <div class="padded">
                    <div class="section-title">流量类型</div>
                    <div
                      class="chart"
                      id="traffic-type-chart"
                      style="width: 100%; height: 300px"
                    ></div>
                  </div>
                </div>
              </div>

              <div class="row-fluid">
                <div class="span6">
                  <div class="padded">
                    <div class="section-title">访问</div>
                    <ul class="audience-alt">
                      <li>
                        <div class="icon">
                          <div class="big-label medium-blue text-inverse">
                            <i class="icon-lightbulb"></i>
                          </div>
                        </div>

                        <div class="value">504</div>
                        <div class="stat-name">访问者</div>

                        <div class="percent">(+30%)</div>
                        <div class="progress-bar audience-progress">
                          <div class="progress progress-medium-blue">
                            <div class="bar" style="width: 30%"></div>
                          </div>
                        </div>
                      </li>

                      <li>
                        <div class="icon">
                          <div class="big-label dark-blue text-inverse">
                            <i class="icon-star"></i>
                          </div>
                        </div>
                        <div class="value">439</div>
                        <div class="stat-name">访问量</div>

                        <div class="percent">(+61%)</div>
                        <div class="progress-bar audience-progress">
                          <div class="progress progress-dark-blue">
                            <div class="bar" style="width: 61%"></div>
                          </div>
                        </div>
                      </li>

                      <li>
                        <div class="icon">
                          <div class="big-label light-blue">
                            <i class="icon-eye-open"></i>
                          </div>
                        </div>
                        <div class="value">988</div>
                        <div class="stat-name">页面视图</div>

                        <div class="percent">(+44%)</div>
                        <div class="progress-bar audience-progress">
                          <div class="progress progress-light-blue">
                            <div class="bar" style="width: 44%"></div>
                          </div>
                        </div>
                      </li>

                      <li>
                        <div class="icon">
                          <div class="big-label dark-plum text-inverse">
                            <i class="icon-heart"></i>
                          </div>
                        </div>
                        <div class="value">39</div>
                        <div class="stat-name">收藏</div>

                        <div class="percent">(+12%)</div>
                        <div class="progress-bar audience-progress">
                          <div class="progress progress-dark-plum">
                            <div class="bar" style="width: 12%"></div>
                          </div>
                        </div>
                      </li>

                      <li>
                        <div class="icon">
                          <div class="big-label text-blue text-inverse">
                            <i class="icon-comment"></i>
                          </div>
                        </div>
                        <div class="value">18</div>
                        <div class="stat-name">评论</div>

                        <div class="percent">(+78%)</div>
                        <div class="progress-bar audience-progress">
                          <div class="progress progress-text-blue">
                            <div class="bar" style="width: 78%"></div>
                          </div>
                        </div>
                      </li>
                    </ul>
                  </div>
                </div>

                <div class="span6">
                  <div class="padded">
                    <div class="section-title">国家</div>
                    <table class="table">
                      <thead>
                        <tr>
                          <th>(check)</th>
                          <th>Country</th>
                          <th>Visits</th>
                          <th>Pageviews</th>
                        </tr>
                      </thead>
                      <tbody>
                        <tr>
                          <td>
                            <label class="checkbox">
                              <input type="checkbox" value="" />
                            </label>
                          </td>
                          <td style="line-height: 24px">
                            <span class="flag">
                              <img src="${pageContext.request.contextPath}/images/flags/Sweden.png" />
                            </span>
                            Sweden
                          </td>
                          <td>3845</td>
                          <td>5.55</td>
                        </tr>
                        <tr>
                          <td>
                            <label class="checkbox">
                              <input type="checkbox" value="" />
                            </label>
                          </td>
                          <td style="line-height: 24px">
                            <span class="flag">
                              <img src="${pageContext.request.contextPath}/images/flags/Romania.png" />
                            </span>
                            Romania
                          </td>
                          <td>2887</td>
                          <td>4.29</td>
                        </tr>
                        <tr>
                          <td>
                            <label class="checkbox">
                              <input type="checkbox" value="" />
                            </label>
                          </td>
                          <td style="line-height: 24px">
                            <span class="flag">
                              <img src="${pageContext.request.contextPath}/images/flags/Italy.png" />
                            </span>
                            Italy
                          </td>
                          <td>2411</td>
                          <td>4.11</td>
                        </tr>
                        <tr>
                          <td>
                            <label class="checkbox">
                              <input type="checkbox" value="" />
                            </label>
                          </td>
                          <td style="line-height: 24px">
                            <span class="flag">
                              <img src="${pageContext.request.contextPath}/images/flags/Germany.png" />
                            </span>
                            Germany
                          </td>
                          <td>1996</td>
                          <td>3.69</td>
                        </tr>
                        <tr>
                          <td>
                            <label class="checkbox">
                              <input type="checkbox" value="" />
                            </label>
                          </td>
                          <td style="line-height: 24px">
                            <span class="flag">
                              <img src="${pageContext.request.contextPath}/images/flags/Spain.png" />
                            </span>
                            Spain
                          </td>
                          <td>1685</td>
                          <td>3.08</td>
                        </tr>
                        <tr>
                          <td>
                            <label class="checkbox">
                              <input type="checkbox" value="" />
                            </label>
                          </td>
                          <td style="line-height: 24px">
                            <span class="flag">
                              <img src="${pageContext.request.contextPath}/images/flags/Finland.png" />
                            </span>
                            Finland
                          </td>
                          <td>1054</td>
                          <td>2.88</td>
                        </tr>
                      </tbody>

                      <tfoot>
                        <tr>
                          <td colspan="6">
                            <div
                              class="pagination blue-pag light-theme blue-theme pull-right"
                            >
                          
                            </div>
                          </td>
                        </tr>
                      </tfoot>
                    </table>
                  </div>
                </div>
              </div>
            </div>

            <div class="row-fluid">
            
            <div class="panel">
      <div class="panel-body">
        <table border="1" style="width: 1500px;font-weight:bold; ">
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
         
        </table>
      </div>
    </div>
            
            
            
            </div>

            <div class="row-fluid">
              <div class="span12">
                <div class="box bordered">
                  <div class="box-header">
                    <i class="icon-calendar"></i>
                    <span id="calendar-title">Calendar</span>
                  </div>

                  <div class="row-fluid">
                    <div class="span8">
                      <div id="calendar" class="calendar"></div>
                    </div>
                    <div class="span4 padded" id="draggable-events">
                      <h5>Draggable events</h5>
                      <div>
                        <div
                          class="event medium-gray ui-draggable"
                          style="
                            position: relative;
                            z-index: auto;
                            left: 0px;
                            top: 0px;
                          "
                        >
                          Special event
                        </div>
                        <div
                          class="event light-blue ui-draggable"
                          style="position: relative"
                        >
                          Completed event
                        </div>
                        <div
                          class="event medium-blue ui-draggable"
                          style="position: relative"
                        >
                          Normal event
                        </div>
                        <div
                          class="event dark-blue ui-draggable"
                          style="position: relative"
                        >
                          Important event
                        </div>
                        <div
                          class="event dark-plum ui-draggable"
                          style="position: relative"
                        >
                          Info event
                        </div>
                        <div
                          class="event dark-gray ui-draggable"
                          style="position: relative"
                        >
                          Other
                        </div>
                        <p>
                          <label for="drop-remove"
                            ><div class="checker" id="uniform-drop-remove">
                              <span
                                ><input
                                  type="checkbox"
                                  id="drop-remove"
                                  style="opacity: 0"
                              /></span>
                            </div>
                            Remove event after drop</label
                          >
                        </p>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

    <jsp:include page="/admin/bottom.jsp"></jsp:include>
   
   
   
<script type="text/javascript">

</script>
</body>
</html>


