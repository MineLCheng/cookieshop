package com.cookieshop.system.admin.goods.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cookieshop.system.admin.goods.javaBean.Goods;
import com.cookieshop.system.admin.goods.javaBean.GoodsExample;
import com.cookieshop.system.admin.goods.mapper.GoodsMapper;

@Service
public class GoodsServiceImpl implements GoodsService {
	@Autowired
	GoodsMapper goodsMapper;
	@Override
	public List<Goods> findGoods(GoodsExample example) {
		// TODO Auto-generated method stub
		return goodsMapper.selectByExample(example);
	}
	@Override
	public int updateByExampleSelective(Goods row, GoodsExample example) {
		// TODO Auto-generated method stub
		return goodsMapper.updateByExampleSelective(row, example);
	}

}