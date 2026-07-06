package com.cookieshop.system.admin.order.service;




import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cookieshop.system.admin.order.javaBean.Order;
import com.cookieshop.system.admin.order.javaBean.OrderExample;
import com.cookieshop.system.admin.order.mapper.OrderMapper;

@Service
public class OrderServiceImpl implements OrderService {

	@Autowired
	OrderMapper orderMapper;
	@Override
	public int insertSelective(Order row) {
		// TODO Auto-generated method stub
		return orderMapper.insertSelective(row);
	}
	@Override
	public long countByExample(OrderExample example) {
		// TODO Auto-generated method stub
		return orderMapper.countByExample(example);
	}
	@Override
	public List<Map<String, Object>> findOrderList(Map<String, Object> searchMap) {
		// TODO Auto-generated method stub
		return orderMapper.findOrderList(searchMap);
	}
	@Override
	public int updateByExampleSelective(Order row, OrderExample example) {
		// TODO Auto-generated method stub
		return orderMapper.updateByExampleSelective(row, example);
	}
	@Override
	public List<Map<String, Object>> findOrderDetail(Map<String, Object> searchMap) {
		// TODO Auto-generated method stub
		return orderMapper.findOrderDetail(searchMap);
	}
	

}
