package com.cookieshop.system.admin.cart.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cookieshop.system.admin.cart.javaBean.Cart;
import com.cookieshop.system.admin.cart.javaBean.CartExample;
import com.cookieshop.system.admin.cart.mapper.CartMapper;
@Service
public class CartServiceImpl implements CartService {
	
	@Autowired
	CartMapper cartMapper;
	
	@Override
	public long countByExample(CartExample example) {
		// TODO Auto-generated method stub
		return cartMapper.countByExample(example);
	}

	@Override
	public List<Cart> findCarts(CartExample example) {
		// TODO Auto-generated method stub
		return cartMapper.selectByExample(example);
	}

	@Override
	public int insertSelective(Cart row) {
		// TODO Auto-generated method stub
		return cartMapper.insertSelective(row);
	}

	@Override
	public int updateByExampleSelective(Cart row, CartExample example) {
		// TODO Auto-generated method stub
		return cartMapper.updateByExampleSelective(row, example);
	}

	@Override
	public List<Map<String, Object>> findCartList(Map<String, Object> searchMap) {
		// TODO Auto-generated method stub
		return cartMapper.findCartList(searchMap);
	}

	@Override
	public float getTotalPrice() {
		// TODO Auto-generated method stub
		return cartMapper.getTotalPrice();
	}

	@Override
	public int countAmount() {
		// TODO Auto-generated method stub
		return cartMapper.countAmount();
	}

	@Override
	public int deleteByExample(CartExample example) {
		// TODO Auto-generated method stub
		return cartMapper.deleteByExample(example);
	}

}