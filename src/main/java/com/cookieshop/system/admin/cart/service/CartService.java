package com.cookieshop.system.admin.cart.service;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Param;

import com.cookieshop.system.admin.cart.javaBean.Cart;
import com.cookieshop.system.admin.cart.javaBean.CartExample;

public interface CartService {
	long countByExample(CartExample example);
    List<Cart> findCarts(CartExample example);
    int insertSelective(Cart row);
    int updateByExampleSelective(@Param("row") Cart row, @Param("example") CartExample example);
    List<Map<String, Object>> findCartList(Map<String, Object> searchMap);
    float getTotalPrice();
    int countAmount();
    int deleteByExample(CartExample example);
}