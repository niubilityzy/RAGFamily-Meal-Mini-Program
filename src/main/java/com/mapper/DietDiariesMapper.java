package com.mapper;

import com.domain.DietDiaries;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface DietDiariesMapper {
    int deleteByPrimaryKey(Long id);

    int insert(DietDiaries record);

    int insertSelective(DietDiaries record);

    DietDiaries selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(DietDiaries record);

    int updateByPrimaryKey(DietDiaries record);
}