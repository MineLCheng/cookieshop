package com.cookieshop.system.admin.cart.mapper;

import com.cookieshop.system.admin.cart.javaBean.Cart;

import com.cookieshop.system.admin.cart.javaBean.CartExample;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Param;

public interface CartMapper {
    long countByExample(CartExample example);

    int deleteByExample(CartExample example);

    int deleteByPrimaryKey(Integer id);

    int insert(Cart row);

    int insertSelective(Cart row);

    List<Cart> selectByExample(CartExample example);

    Cart selectByPrimaryKey(Integer id);

    int updateByExampleSelective(@Param("row") Cart row, @Param("example") CartExample example);

    int updateByExample(@Param("row") Cart row, @Param("example") CartExample example);

    int updateByPrimaryKeySelective(Cart row);

    int updateByPrimaryKey(Cart row);
    
    List<Map<String, Object>> findCartList(Map<String, Object> searchMap);
    
    float getTotalPrice();
    
    int countAmount();
}