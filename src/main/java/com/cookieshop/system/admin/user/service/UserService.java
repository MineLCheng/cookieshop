package com.cookieshop.system.admin.user.service;

import java.util.List;

import com.cookieshop.system.admin.user.javaBean.User;
import com.cookieshop.system.admin.user.javaBean.UserExample;

public interface UserService {
	public List<User> findUsers(UserExample example);
	public int saveUser(User user);

} 
