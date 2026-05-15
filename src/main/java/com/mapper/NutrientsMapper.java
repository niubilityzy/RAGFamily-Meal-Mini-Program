package com.mapper;

import com.domain.Nutrients;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface NutrientsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(Nutrients record);

    int insertSelective(Nutrients record);

    Nutrients selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(Nutrients record);

    int updateByPrimaryKey(Nutrients record);

    /**
     * 查询所有营养素
     */
    java.util.List<Nutrients> selectAll();
}