package com.cookieshop.system.admin.goods.service;

import java.util.List;

import org.apache.ibatis.annotations.Param;

import com.cookieshop.system.admin.goods.javaBean.Goods;
import com.cookieshop.system.admin.goods.javaBean.GoodsExample;

public interface GoodsService {
	public List<Goods> findGoods(GoodsExample example);
	int updateByExampleSelective(@Param("row") Goods row, @Param("example") GoodsExample example);
}