package com.cookieshop.system.admin.type.service;

import java.util.List;

import com.cookieshop.system.admin.type.javaBean.Type;
import com.cookieshop.system.admin.type.javaBean.TypeExample;

public interface TypeService {
	public List<Type> findType(TypeExample typeExample);
}
