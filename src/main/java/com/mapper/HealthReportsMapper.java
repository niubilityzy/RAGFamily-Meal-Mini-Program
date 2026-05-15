package com.mapper;

import com.domain.HealthReports;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface HealthReportsMapper {
    int deleteByPrimaryKey(Long id);

    int insert(HealthReports record);

    int insertSelective(HealthReports record);

    HealthReports selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(HealthReports record);

    int updateByPrimaryKey(HealthReports record);
}