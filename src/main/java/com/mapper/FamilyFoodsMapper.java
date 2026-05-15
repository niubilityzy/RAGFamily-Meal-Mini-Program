package com.mapper;

import com.domain.FamilyFoods;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface FamilyFoodsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(FamilyFoods record);

    int insertSelective(FamilyFoods record);

    FamilyFoods selectByPrimaryKey(Long id);

    /**
     * 根据家庭组ID查询食材列表
     */
    java.util.List<FamilyFoods> selectByFamilyId(Long familyId);

    int updateByPrimaryKeySelective(FamilyFoods record);

    int updateByPrimaryKey(FamilyFoods record);
}