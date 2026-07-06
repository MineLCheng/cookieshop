package com.cookieshop.system.admin.user.interceptor;


import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.ModelAndView;


import com.alibaba.fastjson.JSON;
import com.cookieshop.system.admin.user.javaBean.User;

public class Interceptor implements HandlerInterceptor{

	@Override
	public void afterCompletion(HttpServletRequest arg0, HttpServletResponse arg1, Object arg2, Exception arg3)
			throws Exception {
		// TODO Auto-generated method stub
		
	}

	@Override
	public void postHandle(HttpServletRequest arg0, HttpServletResponse arg1, Object arg2, ModelAndView arg3)
			throws Exception {
		// TODO Auto-generated method stub
		
	}

	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object arg2) throws Exception {
		// TODO Auto-generated method stub
		List<User> users = (List<User>) request.getSession().getAttribute("user");
		Map<String, Object> resultMap = new HashMap<String, Object>();
		if (users!=null) {
			System.out.println("放行");
			return true;
		}else {
			request.setCharacterEncoding("utf-8");
			response.setContentType("text/html;charset=utf-8");
			resultMap.put("msg", "您还未登录，请先登录!<a href='http://localhost:8080/cookieshop/login.jsp'>登录</a>");
			String result = JSON.toJSONString(resultMap);
			response.getWriter().print(result);
			System.out.println("拦截");
			return false;
		}
		
	}

}

