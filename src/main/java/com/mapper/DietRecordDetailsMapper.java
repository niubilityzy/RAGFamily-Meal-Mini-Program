package com.mapper;

import com.domain.DietRecordDetails;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface DietRecordDetailsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(DietRecordDetails record);

    int insertSelective(DietRecordDetails record);

    DietRecordDetails selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(DietRecordDetails record);

    int updateByPrimaryKey(DietRecordDetails record);

    /**
     * 查询所有用户的菜谱消费记录
     * @return 用户-菜谱消费记录列表
     */
    List<DietRecordDetails> selectAllRecipeConsumption();
}