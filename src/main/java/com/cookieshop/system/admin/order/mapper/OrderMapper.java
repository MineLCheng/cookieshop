package com.cookieshop.system.admin.order.mapper;

import com.cookieshop.system.admin.order.javaBean.Order;
import com.cookieshop.system.admin.order.javaBean.OrderExample;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Param;

public interface OrderMapper {
    long countByExample(OrderExample example);

    int deleteByExample(OrderExample example);

    int deleteByPrimaryKey(String id);

    int insert(Order row);

    int insertSelective(Order row);

    List<Order> selectByExample(OrderExample example);

    Order selectByPrimaryKey(String id);

    int updateByExampleSelective(@Param("row") Order row, @Param("example") OrderExample example);

    int updateByExample(@Param("row") Order row, @Param("example") OrderExample example);

    int updateByPrimaryKeySelective(Order row);

    int updateByPrimaryKey(Order row);
    
    List<Map<String, Object>> findOrderList(Map<String, Object> searchMap);
    
    List<Map<String, Object>> findOrderDetail(Map<String, Object> searchMap);
    
}