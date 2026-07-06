package com.cookieshop.system.admin.type.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cookieshop.system.admin.type.javaBean.Type;
import com.cookieshop.system.admin.type.javaBean.TypeExample;
import com.cookieshop.system.admin.type.mapper.TypeMapper;

@Service
public class TypeServiceImpl implements TypeService {
	@Autowired
	TypeMapper typeMapper;
	@Override
	public List<Type> findType(TypeExample typeExample) {
		// TODO Auto-generated method stub
		return typeMapper.selectByExample(typeExample);
	}

}
