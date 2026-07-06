package com.cookieshop.system.admin.order.service;


import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Param;

import com.cookieshop.system.admin.order.javaBean.Order;
import com.cookieshop.system.admin.order.javaBean.OrderExample;

public interface OrderService {
    int insertSelective(Order row);
    long countByExample(OrderExample example);
    List<Map<String, Object>> findOrderList(Map<String, Object> searchMap);
    int updateByExampleSelective(@Param("row") Order row, @Param("example") OrderExample example);
    List<Map<String, Object>> findOrderDetail(Map<String, Object> searchMap);
}
