package com.cookieshop.system.admin.user.service;

import java.util.List;




import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cookieshop.system.admin.user.javaBean.User;
import com.cookieshop.system.admin.user.javaBean.UserExample;
import com.cookieshop.system.admin.user.mapper.UserMapper;



@Service
public class UserServiceImpl implements UserService {

	@Autowired
	UserMapper userMapper;
	@Override
	public List<User> findUsers(UserExample example) {
		// TODO Auto-generated method stub
		return userMapper.selectByExample(example);
	}
	@Override
	public int saveUser(User user) {
		// TODO Auto-generated method stub
		return userMapper.insertSelective(user);
	}

}
