package com.cookieshop.system.admin.orderitem.mapper;

import com.cookieshop.system.admin.orderitem.javaBean.Orderitem;
import com.cookieshop.system.admin.orderitem.javaBean.OrderitemExample;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Param;

public interface OrderitemMapper {
    long countByExample(OrderitemExample example);

    int deleteByExample(OrderitemExample example);

    int deleteByPrimaryKey(Integer id);

    int insert(Orderitem row);

    int insertSelective(Orderitem row);

    List<Orderitem> selectByExample(OrderitemExample example);

    Orderitem selectByPrimaryKey(Integer id);

    int updateByExampleSelective(@Param("row") Orderitem row, @Param("example") OrderitemExample example);

    int updateByExample(@Param("row") Orderitem row, @Param("example") OrderitemExample example);

    int updateByPrimaryKeySelective(Orderitem row);

    int updateByPrimaryKey(Orderitem row);
    
    List<Map<String, Object>> findTopSeller();
    
    List<Map<String, Object>> findNewCake();
}