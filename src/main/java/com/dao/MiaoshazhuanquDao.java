package com.dao;

import com.entity.MiaoshazhuanquEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.MiaoshazhuanquVO;
import com.entity.view.MiaoshazhuanquView;


/**
 * 秒杀专区
 * 
 * @author 
 * @email 
 * @date 2030-03-04 12:22:08
 */
public interface MiaoshazhuanquDao extends BaseMapper<MiaoshazhuanquEntity> {
	
	List<MiaoshazhuanquVO> selectListVO(@Param("ew") Wrapper<MiaoshazhuanquEntity> wrapper);
	
	MiaoshazhuanquVO selectVO(@Param("ew") Wrapper<MiaoshazhuanquEntity> wrapper);
	
	List<MiaoshazhuanquView> selectListView(@Param("ew") Wrapper<MiaoshazhuanquEntity> wrapper);

	List<MiaoshazhuanquView> selectListView(Pagination page,@Param("ew") Wrapper<MiaoshazhuanquEntity> wrapper);

	
	MiaoshazhuanquView selectView(@Param("ew") Wrapper<MiaoshazhuanquEntity> wrapper);
	

}
