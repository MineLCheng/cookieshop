package com.cookieshop.system.admin.goods.controller;

import java.util.List;


import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import com.cookieshop.system.admin.cart.javaBean.CartExample;
import com.cookieshop.system.admin.cart.service.CartService;
import com.cookieshop.system.admin.goods.javaBean.Goods;
import com.cookieshop.system.admin.goods.javaBean.GoodsExample;
import com.cookieshop.system.admin.goods.service.GoodsService;
import com.cookieshop.system.admin.type.javaBean.Type;
import com.cookieshop.system.admin.type.service.TypeService;
import com.cookieshop.system.admin.user.javaBean.User;
import com.cookieshop.system.admin.user.service.UserService;

@Controller
@RequestMapping("/goods")
public class GoodsController {
	@Autowired
	GoodsService goodsService;
	@Autowired
	TypeService typeService;
	@Autowired
	GoodsExample goodsExample;
	@Autowired
	CartService cartService;
	@Autowired
	CartExample cartExample;
	@RequestMapping("/goodsList")
	public ModelAndView goodsList(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		String typeid = request.getParameter("typeid");
		String name = request.getParameter("name");
		String id = request.getParameter("id");
		String msg = request.getParameter("msg");
		List<User> users = (List<User>) request.getSession().getAttribute("user");
		goodsExample.clear();
		GoodsExample.Criteria goodsCriteria = goodsExample.createCriteria();
		if (typeid != null) {
			goodsCriteria.andTypeIdEqualTo(Integer.parseInt(typeid));
		}
		if (name != null) {
			goodsCriteria.andNameLike("%"+name+"%");
		}
		if (id != null) {
			goodsCriteria.andIdEqualTo(Integer.parseInt(id));
		}
		List<Goods> goodsList = goodsService.findGoods(goodsExample);
	    List<Type> typeList = typeService.findType(null);
	    cartExample.clear();
		CartExample.Criteria cartCriteria = cartExample.createCriteria();
		cartCriteria.andUserNameEqualTo(users.get(0).getUsername());
		Long count = cartService.countByExample(cartExample);
		
		
		modelAndView.addObject("goodsList", goodsList);
		modelAndView.addObject("typeList", typeList);
		modelAndView.addObject("id", id);
		if (id != null && !"".equals(id)) {
			modelAndView.addObject("count", count);
			modelAndView.setViewName("/GoodsDetail");
		}else {
			modelAndView.addObject("flag","1");
			modelAndView.addObject("count", count);
			modelAndView.setViewName("/index");
		}
		return modelAndView;
	}
	
}
