package com.cookieshop.system.admin.goods.mapper;

import com.cookieshop.system.admin.goods.javaBean.Goods;
import com.cookieshop.system.admin.goods.javaBean.GoodsExample;
import java.util.List;
import org.apache.ibatis.annotations.Param;

public interface GoodsMapper {
    long countByExample(GoodsExample example);

    int deleteByExample(GoodsExample example);

    int deleteByPrimaryKey(Integer id);

    int insert(Goods row);

    int insertSelective(Goods row);

    List<Goods> selectByExample(GoodsExample example);

    Goods selectByPrimaryKey(Integer id);

    int updateByExampleSelective(@Param("row") Goods row, @Param("example") GoodsExample example);

    int updateByExample(@Param("row") Goods row, @Param("example") GoodsExample example);

    int updateByPrimaryKeySelective(Goods row);

    int updateByPrimaryKey(Goods row);
}