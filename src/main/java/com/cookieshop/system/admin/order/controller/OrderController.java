package com.cookieshop.system.admin.order.controller;

import com.cookieshop.system.admin.cart.javaBean.CartExample;
import com.cookieshop.system.admin.cart.service.CartService;
import com.cookieshop.system.admin.order.javaBean.Order;
import com.cookieshop.system.admin.order.javaBean.OrderExample;
import com.cookieshop.system.admin.order.service.OrderService;
import com.cookieshop.system.admin.orderitem.javaBean.OrderitemExample;
import com.cookieshop.system.admin.orderitem.service.OrderitemService;
import com.cookieshop.system.admin.user.javaBean.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/order")
public class OrderController {
	@Autowired
	OrderService orderService;
	@Autowired
	OrderExample orderExample;
	@Autowired
	OrderitemExample orderitemExample;
	@Autowired
	OrderitemService orderitemService;
	@Autowired
	CartExample cartExample;
	@Autowired
	CartService cartService;
	@RequestMapping("/orderList")
	public ModelAndView orderList(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		String currentPage = request.getParameter("currentPage");
		String pageSize = request.getParameter("pageSize");
		
		if (currentPage == null || "".equals(currentPage.trim())) {
			currentPage = "0";
		}
		if (pageSize == null || "".equals(pageSize.trim())) {
			pageSize = "5";
		}
		Map<String, Object> searchMap = new HashMap<String, Object>();
		searchMap.put("currentPage", currentPage);
		searchMap.put("pageSize", pageSize);
		
//		 	cartExample.clear();
//			CartExample.Criteria cartCriteria = cartExample.createCriteria();
//			cartCriteria.andUserNameEqualTo(users.get(0).getUsername());
		long totalCount = orderService.countByExample(null);
		if (totalCount > 0) {
			int pageCount = (int) (totalCount / Integer.parseInt(pageSize));
			if (totalCount % Integer.parseInt(pageSize) != 0) {
				pageCount++;
			}
			
			List<Map<String, Object>> orderList = orderService.findOrderList(searchMap);
			modelAndView.addObject("flag", "2");
			modelAndView.addObject("orderList",orderList);
			modelAndView.addObject("pageCount",pageCount);
		}
		List<User> users = (List<User>) request.getSession().getAttribute("user");
		cartExample.clear();
		CartExample.Criteria cartCriteria = cartExample.createCriteria();
		cartCriteria.andUserNameEqualTo(users.get(0).getUsername());
		Long count = cartService.countByExample(cartExample);

		modelAndView.addObject("count", count);
		modelAndView.addObject("totalCount", totalCount);
		modelAndView.addObject("currentPage", currentPage);
		modelAndView.setViewName("/myOrder");
		
		return modelAndView;
	}
	
	@RequestMapping("/orderUpdate")
	public ModelAndView order(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		String id = request.getParameter("id");
		String status = request.getParameter("status");
		Order order = new Order();
		order.setStatus(Integer.parseInt(status));
		orderExample.clear();
		OrderExample.Criteria orderCriteria = orderExample.createCriteria();
		orderCriteria.andIdEqualTo(id);
		int result =  orderService.updateByExampleSelective(order, orderExample);
		if (result > 0) {
			modelAndView.setViewName("forward:/order/orderList.action");
		}else {
			modelAndView.setViewName("forward:/order/orderList.action");
		}
		return modelAndView;
	}
	@RequestMapping("/orderDetail")
	public ModelAndView orderDetail(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		String id = request.getParameter("id");
		
		Map<String, Object> searchMap = new HashMap<String, Object>();
		List<Map<String,Object>> resultList = new ArrayList<Map<String,Object>>();
		searchMap.put("id", id);
		resultList = orderService.findOrderDetail(searchMap);
		if (resultList.size() > 0) {
			modelAndView.addObject("goodsList",resultList);
			modelAndView.setViewName("forward:/order/orderList.action");
		}else {
			modelAndView.setViewName("forward:/order/orderList.action");
		}
		return modelAndView;
	}
	
	
	@RequestMapping("/topSeller")
	public ModelAndView topSeller(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		
		List<Map<String, Object>> orderTopList = orderitemService.findTopSeller();
		modelAndView.addObject("orderTopList", orderTopList);
		modelAndView.setViewName("/topSeller");
		List<User> users = (List<User>) request.getSession().getAttribute("user");
		cartExample.clear();
		CartExample.Criteria cartCriteria = cartExample.createCriteria();
		cartCriteria.andUserNameEqualTo(users.get(0).getUsername());
		Long count = cartService.countByExample(cartExample);
		modelAndView.addObject("flag","3");
		modelAndView.addObject("count", count);
		return modelAndView;
	}
	
	@RequestMapping("/NewCake")
	public ModelAndView NewCake(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		
		List<Map<String, Object>> orderCakeList = orderitemService.findNewCake();
		modelAndView.addObject("orderCakeList", orderCakeList);
		modelAndView.setViewName("/NewCake");
		List<User> users = (List<User>) request.getSession().getAttribute("user");
		cartExample.clear();
		CartExample.Criteria cartCriteria = cartExample.createCriteria();
		cartCriteria.andUserNameEqualTo(users.get(0).getUsername());
		Long count = cartService.countByExample(cartExample);
		modelAndView.addObject("flag","5");
		modelAndView.addObject("count", count);
		return modelAndView;
	}
	
	@RequestMapping("/back")
	public ModelAndView backend(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		String currentPage = request.getParameter("currentPage");
		String pageSize = request.getParameter("pageSize");
		
		if (currentPage == null || "".equals(currentPage.trim())) {
			currentPage = "0";
		}
		if (pageSize == null || "".equals(pageSize.trim())) {
			pageSize = "5";
		}
		Map<String, Object> searchMap = new HashMap<String, Object>();
		searchMap.put("currentPage", currentPage);
		searchMap.put("pageSize", pageSize);
		
		long totalCount = orderService.countByExample(null);
		if (totalCount > 0) {
			int pageCount = (int) (totalCount / Integer.parseInt(pageSize));
			if (totalCount % Integer.parseInt(pageSize) != 0) {
				pageCount++;
			}
			
			List<Map<String, Object>> orderList = orderService.findOrderList(searchMap);
			modelAndView.addObject("flag", "2");
			modelAndView.addObject("orderList",orderList);
			modelAndView.addObject("pageCount",pageCount);
		}
		
		
		modelAndView.addObject("totalCount", totalCount);
		modelAndView.addObject("currentPage", currentPage);
		modelAndView.setViewName("/backend");
		
		return modelAndView;
	}
	
	
	
	
	
	
	
}
