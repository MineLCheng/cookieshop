package com.cookieshop.system.admin.user.interceptor;

import java.util.List;


import org.springframework.context.support.ClassPathXmlApplicationContext;

import com.cookieshop.system.admin.goods.javaBean.Goods;
import com.cookieshop.system.admin.goods.mapper.GoodsMapper;
import com.cookieshop.system.admin.user.javaBean.User;
import com.cookieshop.system.admin.user.mapper.UserMapper;



public class Test {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		ClassPathXmlApplicationContext ac = new ClassPathXmlApplicationContext("applicationContext.xml");       
		UserMapper userMapper =  (UserMapper) ac.getBean(UserMapper.class);        
		User user = (User)ac.getBean("user");
		List<User> result = userMapper.selectByExample(null);          
		System.out.println(result); 
//		GoodsMapper goodsMapper = ac.getBean(GoodsMapper.class);
//		Goods goods = (Goods) ac.getBean("goods");
//		List<Goods> res = goodsMapper.selectByExample(null);
//		System.out.println(res); 
		
	}

}
