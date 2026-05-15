package com.mapper;

import com.domain.DietRecords;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface DietRecordsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(DietRecords record);

    int insertSelective(DietRecords record);

    DietRecords selectByPrimaryKey(Long id);

    List<DietRecords> selectByUserId(@Param("userId") Long userId);

    /**
     * 根据用户ID和日期范围查询饮食记录
     */
    List<DietRecords> selectByUserIdAndDateRange(@Param("userId") Long userId,
                                                  @Param("startDate") java.util.Date startDate,
                                                  @Param("endDate") java.util.Date endDate);

    int updateByPrimaryKeySelective(DietRecords record);

    int updateByPrimaryKey(DietRecords record);
}