package com.mapper;

import com.domain.Reminders;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface RemindersMapper {
    int deleteByPrimaryKey(Long id);

    int insert(Reminders record);

    int insertSelective(Reminders record);

    Reminders selectByPrimaryKey(Long id);

    int updateByPrimaryKeySelective(Reminders record);

    int updateByPrimaryKey(Reminders record);
}