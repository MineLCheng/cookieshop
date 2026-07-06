package com.cookieshop.system.admin.user.controller;

//import java.net.http.HttpResponse;



//import java.util.HashMap;
import java.util.List;
//import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.http.HttpRequest;
//import org.springframework.jdbc.datasource.UserCredentialsDataSourceAdapter;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
//import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.servlet.ModelAndView;

import com.cookieshop.system.admin.user.javaBean.User;
import com.cookieshop.system.admin.user.javaBean.UserExample;
import com.cookieshop.system.admin.user.service.UserService;


@Controller
@RequestMapping("/user")
public class UserController {
	@Autowired
	UserService userService;
	@Autowired
	UserExample userExample;
	
	  @RequestMapping("/login") 
	  public ModelAndView login(HttpServletRequest
	  request, HttpServletResponse response) { 
		  ModelAndView modelAndView = new ModelAndView();
	HttpSession session = request.getSession(false);
	if (session != null && session.getAttribute("user") != null) {
		modelAndView.setViewName("forward:/goods/goodsList.action");
	}else {
		String username = request.getParameter("username"); 
		String password = request.getParameter("password"); 
	if (username != null && !" ".equals(username.toString().trim()) && password != null && !" ".equals(password.toString().trim())) {
		userExample.clear();
		UserExample.Criteria criteria = userExample.createCriteria();
		criteria.andUsernameEqualTo(username);
		criteria.andPasswordEqualTo(password);
		List<User> users = userService.findUsers(userExample);
		if (users.size() == 1) {
		session.setAttribute("user", users);
		 if ("管理员".equals(users.get(0).getName())){
			  modelAndView.setViewName("forward:/order/back.action");
		  } else{
			  modelAndView.addObject("users", users);
			  modelAndView.setViewName("forward:/goods/goodsList.action");
		  }
	}else {
		modelAndView.addObject("msg", "登录失败，用户名或密码错误");
		  modelAndView.setViewName("/../login");
			}
		}else {
			modelAndView.addObject("msg", "登录失败，请输入用户名和密码");
			  modelAndView.setViewName("/../login");
		}
	}
	  return modelAndView;
}
	 
	
	@RequestMapping("/loginout")
	public ModelAndView out(HttpServletRequest
			  request) {
		ModelAndView modelAndView = new ModelAndView();
		HttpSession session = request.getSession(false);
		session.removeAttribute("user");
		
		modelAndView.setViewName("/../login");
		return modelAndView;
	}
	
	@RequestMapping("/regist")
	 public ModelAndView reg(HttpServletRequest
			  request, HttpServletResponse response) { 
				ModelAndView modelAndView = new ModelAndView();
				String username = request.getParameter("username"); 
				String password = request.getParameter("password"); 
				String email = request.getParameter("email"); 
				String name = request.getParameter("name");
				String phone = request.getParameter("phone"); 
				String address = request.getParameter("address"); 
				User user = new User(null, username, email, password, name, phone, address, "1", "0");
			
			List<User> users = userService.findUsers(userExample);
			for (int i = 0; i < users.size(); i++) {
				if (username.equals(users.get(i).getUsername()) || email.equals(users.get(i).getEmail())) {
					modelAndView.addObject("msg", "用户名或邮箱重复！");
					modelAndView.setViewName("/../regist");
					break;
				}else {
					int reslut = userService.saveUser(user);;
					if (reslut > 0) {
				modelAndView.addObject("msg", "注册成功");
				modelAndView.setViewName("/../login");
				break;
			}else {
				modelAndView.addObject("msg", "系统繁忙!");
				modelAndView.setViewName("/../regist");
				break;
			}
					
		}
	}
		  return modelAndView;	
}
	
}
