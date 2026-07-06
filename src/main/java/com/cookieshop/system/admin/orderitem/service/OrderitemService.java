package com.cookieshop.system.admin.orderitem.service;

import java.util.List;
import java.util.Map;

import com.cookieshop.system.admin.orderitem.javaBean.Orderitem;

public interface OrderitemService {
	  int insertSelective(Orderitem row);
	  List<Map<String, Object>> findTopSeller();
	  List<Map<String, Object>> findNewCake();
}
