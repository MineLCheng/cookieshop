package com.cookieshop.system.admin.cart.controller;



import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import com.cookieshop.system.admin.cart.javaBean.Cart;
import com.cookieshop.system.admin.cart.javaBean.CartExample;
import com.cookieshop.system.admin.cart.service.CartService;
import com.cookieshop.system.admin.goods.javaBean.Goods;
import com.cookieshop.system.admin.goods.javaBean.GoodsExample;
import com.cookieshop.system.admin.goods.service.GoodsService;
import com.cookieshop.system.admin.order.javaBean.Order;
import com.cookieshop.system.admin.order.service.OrderService;
import com.cookieshop.system.admin.orderitem.javaBean.Orderitem;
import com.cookieshop.system.admin.orderitem.service.OrderitemService;
import com.cookieshop.system.admin.user.javaBean.User;
import com.cookieshop.system.admin.user.service.UserService;

@Controller
@RequestMapping("/cart")
public class CartController {
	@Autowired
	GoodsService goodsService;
	@Autowired
	GoodsExample goodsExample;
	@Autowired
	CartService cartService;
	@Autowired
	CartExample cartExample;
	@Autowired
	OrderService orderService;
	@Autowired
	OrderitemService orderitemService;
	
	@RequestMapping("/addToCart")
	public ModelAndView addToCart(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		String id = request.getParameter("id");
		String flag = request.getParameter("flag");
		goodsExample.clear();
		GoodsExample.Criteria goodsCriteria = goodsExample.createCriteria();
		goodsCriteria.andIdEqualTo(Integer.parseInt(id));
		List<Goods> goodsList = goodsService.findGoods(goodsExample);
		List<User> users = (List<User>) request.getSession().getAttribute("user");
		if (goodsList.get(0).getStock() > 0) {
			cartExample.clear();
			CartExample.Criteria cartCriteria = cartExample.createCriteria();
			cartCriteria.andUserNameEqualTo(users.get(0).getUsername());
			cartCriteria.andGoodIdEqualTo(id);
			List<Cart> isInCarts = cartService.findCarts(cartExample);		
			if (isInCarts.size() == 0) {
				String username = users.get(0).getUsername();
				String intro = goodsList.get(0).getIntro();
				int amount = 1;
				float price = goodsList.get(0).getPrice();
				float totalPrice = goodsList.get(0).getPrice();
				String cover = goodsList.get(0).getCover();
				Cart cart = new Cart(null, id, username, intro, amount, price, totalPrice, cover);
				int result = cartService.insertSelective(cart);
				if (result > 0) {
					modelAndView.addObject("msg","添加成功！");
					request.setAttribute("msg", "添加成功！");
					Goods goods = new Goods();
					goods.setStock(goodsList.get(0).getStock()-1);
					goodsService.updateByExampleSelective(goods, goodsExample);
					if (flag != null && flag.equals("4")) { 
						modelAndView.setViewName("forward:/order/topSeller.action");
					}else {
						modelAndView.setViewName("forward:/goods/goodsList.action");
					}
				}else {
					modelAndView.addObject("msg", "系统繁忙！");
					modelAndView.setViewName("forward:/goods/goodsList.action");
				}
			}else {
					int amount = isInCarts.get(0).getAmount() + 1;
					float totalPrice = isInCarts.get(0).getTotalPrice() + isInCarts.get(0).getPrice();
					Cart cart = new Cart();
					cart.setAmount(amount);
					cart.setTotalPrice(totalPrice);
					int result = cartService.updateByExampleSelective(cart, cartExample);
					if (result > 0) {
						modelAndView.addObject("msg","添加成功！");
						request.setAttribute("msg", "添加成功！");
						Goods goods = new Goods();
						goods.setStock(goodsList.get(0).getStock()-1);
						goodsService.updateByExampleSelective(goods, goodsExample);
						if (flag != null && flag.equals("4")) 
							modelAndView.setViewName("forward:/order/topSeller.action");
						else 
							modelAndView.setViewName("forward:/goods/goodsList.action");
					}else {
						modelAndView.addObject("msg", "系统繁忙！");
						modelAndView.setViewName("forward:/goods/goodsList.action");
					}
				}				
		}else {
			modelAndView.addObject("msg", "没有此商品了");
			modelAndView.setViewName("forward:/goods/goodsList.action");
		}
		return modelAndView;
	}
	@RequestMapping("/cartList")
	public ModelAndView cartList(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		String currentPage = request.getParameter("currentPage");
		String pageSize = request.getParameter("pageSize");
		List<User> users = (List<User>) request.getSession().getAttribute("user");
		
		if (currentPage == null || "".equals(currentPage.trim())) {
			currentPage = "0";
		}
		if (pageSize == null || "".equals(pageSize.trim())) {
			pageSize = "5";
		}
		Map<String, Object> searchMap = new HashMap<String, Object>();
		searchMap.put("currentPage", currentPage);
		searchMap.put("pageSize", pageSize);
		searchMap.put("user_name", users.get(0).getUsername());
		
//		 cartExample.clear();
//			CartExample.Criteria cartCriteria = cartExample.createCriteria();
//			cartCriteria.andUserNameEqualTo(users.get(0).getUsername());
		long totalCount = cartService.countByExample(null);
		if (totalCount > 0) {
			int pageCount = (int) (totalCount / Integer.parseInt(pageSize));
			if (totalCount % Integer.parseInt(pageSize) != 0) {
				pageCount++;
			}
			
			List<Map<String, Object>> cartList = cartService.findCartList(searchMap);
	
			float total = cartService.getTotalPrice();
			
			modelAndView.addObject("cartList",cartList);
			modelAndView.addObject("totalPrice",total);
			modelAndView.addObject("pageCount",pageCount);
		}
		modelAndView.addObject("totalCount", totalCount);
		modelAndView.addObject("currentPage", currentPage);
		modelAndView.addObject("user", users.get(0));
		modelAndView.setViewName("/myCart");
		return modelAndView;
	}
	
	@RequestMapping("/add")
	public ModelAndView add(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		String goods_id = request.getParameter("goodid");
		cartExample.clear();
		CartExample.Criteria cartCriteria = cartExample.createCriteria();
		cartCriteria.andGoodIdEqualTo(goods_id);
		List<Cart> carts = cartService.findCarts(cartExample);
		
		goodsExample.clear();
		GoodsExample.Criteria goodsCriteria = goodsExample.createCriteria();
		goodsCriteria.andIdEqualTo(Integer.parseInt(goods_id));
		List<Goods> goods = goodsService.findGoods(goodsExample);
		
		if (goods.get(0).getStock() > 0) {
			int amount = carts.get(0).getAmount() + 1;
			float totalPrice = carts.get(0).getPrice() + carts.get(0).getTotalPrice();
			
			Cart cart = new Cart();
			cart.setAmount(amount);
			cart.setTotalPrice(totalPrice);
			int result =  cartService.updateByExampleSelective(cart, cartExample);
			if (result > 0) {
				int stock = goods.get(0).getStock() - 1;
				
				Goods good = new Goods();
				good.setStock(stock);
				int result1 =  goodsService.updateByExampleSelective(good, goodsExample);
				if (result1 > 0) {
					modelAndView.addObject("msg","商品数量加一");
					modelAndView.setViewName("forward:/cart/cartList.action");
				}else {
					modelAndView.addObject("msg","系统繁忙");
					modelAndView.setViewName("forward:/cart/cartList.action");
				}
			}else {
				modelAndView.addObject("msg","系统繁忙");
				modelAndView.setViewName("forward:/cart/cartList.action");
			}
		}else {
			modelAndView.addObject("msg","没库存了");
			modelAndView.setViewName("forward:/cart/cartList.action");
		}
		
		return modelAndView;
	}
	
	@RequestMapping("/sub")
	public ModelAndView sub(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		String goods_id = request.getParameter("goodid");
		cartExample.clear();
		CartExample.Criteria cartCriteria = cartExample.createCriteria();
		cartCriteria.andGoodIdEqualTo(goods_id);
		List<Cart> carts = cartService.findCarts(cartExample);
		int amount = carts.get(0).getAmount() - 1;
		if (amount > 0) {
			float totalPrice = carts.get(0).getTotalPrice() - carts.get(0).getPrice();
			Cart cart = new Cart();
			cart.setAmount(amount);
			cart.setTotalPrice(totalPrice);
			int result = cartService.updateByExampleSelective(cart, cartExample);
			if (result > 0) {
				goodsExample.clear();
				GoodsExample.Criteria goodsCriteria = goodsExample.createCriteria();
				goodsCriteria.andIdEqualTo(Integer.parseInt(goods_id));
				List<Goods> goods = goodsService.findGoods(goodsExample);
				int stock = goods.get(0).getStock() + 1;
				
				Goods good = new Goods();
				good.setStock(stock);
				int result1 = goodsService.updateByExampleSelective(good, goodsExample);
				if (result1 > 0) {
					modelAndView.addObject("msg","商品数量减一");
					modelAndView.setViewName("forward:/cart/cartList.action");
				}else {
					modelAndView.addObject("msg","系统繁忙，请稍后再试！");
					modelAndView.setViewName("forward:/cart/cartList.action");
				}
				
			}else {
				modelAndView.addObject("msg","系统繁忙，请稍后再试！");
				modelAndView.setViewName("forward:/cart/cartList.action");
			}
			
		}else {
			modelAndView.addObject("msg","商品到底了");
			modelAndView.setViewName("forward:/cart/cartList.action");
		}
		
		return modelAndView;
	}
	@RequestMapping("/del")
	public ModelAndView del(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		String goods_id = request.getParameter("goodid");
		cartExample.clear();
		CartExample.Criteria cartCriteria = cartExample.createCriteria();
		cartCriteria.andGoodIdEqualTo(goods_id);
		List<Cart> carts = cartService.findCarts(cartExample);
		int amount = carts.get(0).getAmount();
		int result = cartService.deleteByExample(cartExample);
		if (result > 0) {
			goodsExample.clear();
			GoodsExample.Criteria goodsCriteria = goodsExample.createCriteria();
			goodsCriteria.andIdEqualTo(Integer.parseInt(goods_id));
			
			List<Goods> goods = goodsService.findGoods(goodsExample);
			int stock = goods.get(0).getStock() + amount;
			Goods good = new Goods();
			good.setStock(stock);
			int result1 = goodsService.updateByExampleSelective(good, goodsExample);
			if (result1 > 0) {
				modelAndView.addObject("msg","商品删除成功！");
				modelAndView.setViewName("forward:/cart/cartList.action");
			}else {
				modelAndView.addObject("msg","系统繁忙");
				modelAndView.setViewName("forward:/cart/cartList.action");
			}
		}else {
			modelAndView.addObject("msg","系统繁忙");
			modelAndView.setViewName("forward:/cart/cartList.action");
		}
		
		return modelAndView;
	}
	
	@RequestMapping("/pay")
	public ModelAndView pay(HttpServletRequest request) {
		ModelAndView modelAndView = new ModelAndView();
		String total = request.getParameter("total");
		long amount = cartService.countAmount();
		int status = 2;
		String payType = request.getParameter("exampleRadioOption1");
		String name = request.getParameter("name");
		String phone = request.getParameter("phone");
		String address = request.getParameter("address");
		Date date = new Date();
		DateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
		String format  = dateFormat.format(date);
		List<User> users =  (List<User>) request.getSession().getAttribute("user");
		int user_id = users.get(0).getId();
		long order_id = date.getTime();
		Order order = new Order(String.valueOf(order_id), Float.parseFloat(total), (int)(amount), status, Integer.parseInt(payType), name, phone, address, format, user_id);
		if (amount > 0) {
			int result = orderService.insertSelective(order);
			if (result > 0) {
				List<Cart> cartList = cartService.findCarts(null);
				for (int i = 0; i < cartList.size(); i++) {
					float price = cartList.get(i).getPrice();
					int amounts = cartList.get(i).getAmount();
					int good_id = Integer.parseInt((String) cartList.get(i).getGoodId());
					
					Orderitem orderitem = new Orderitem(null, price, amounts, good_id, String.valueOf(order_id));
					orderitemService.insertSelective(orderitem);
				}
				cartService.deleteByExample(null);
				modelAndView.addObject("msg","付款成功!");
				modelAndView.addObject("user",users.get(0));
				modelAndView.setViewName("/myCart");
			}else {
				modelAndView.addObject("msg","系统繁忙");
				modelAndView.setViewName("/myCart");
			}
		}else {
			modelAndView.addObject("msg","请现将产品加入到购物车");
			modelAndView.setViewName("/myCart");
		}
		return modelAndView;
	}
}