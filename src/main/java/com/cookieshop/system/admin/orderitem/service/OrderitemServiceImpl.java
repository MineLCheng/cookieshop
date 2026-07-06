package com.cookieshop.system.admin.orderitem.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cookieshop.system.admin.orderitem.javaBean.Orderitem;
import com.cookieshop.system.admin.orderitem.mapper.OrderitemMapper;

@Service
public class OrderitemServiceImpl implements OrderitemService {

	@Autowired
	OrderitemMapper orderitemMapper;
	
	@Override
	public int insertSelective(Orderitem row) {
		// TODO Auto-generated method stub
		return orderitemMapper.insertSelective(row);
	}

	@Override
	public List<Map<String, Object>> findTopSeller() {
		// TODO Auto-generated method stub
		return orderitemMapper.findTopSeller();
	}

	@Override
	public List<Map<String, Object>> findNewCake() {
		// TODO Auto-generated method stub
		return orderitemMapper.findNewCake();
	}

}
