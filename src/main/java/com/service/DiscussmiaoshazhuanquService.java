package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.DiscussmiaoshazhuanquEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.DiscussmiaoshazhuanquVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.DiscussmiaoshazhuanquView;


/**
 * 秒杀专区评论表
 *
 * @author 
 * @email 
 * @date 2030-03-04 12:22:08
 */
public interface DiscussmiaoshazhuanquService extends IService<DiscussmiaoshazhuanquEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<DiscussmiaoshazhuanquVO> selectListVO(Wrapper<DiscussmiaoshazhuanquEntity> wrapper);
   	
   	DiscussmiaoshazhuanquVO selectVO(@Param("ew") Wrapper<DiscussmiaoshazhuanquEntity> wrapper);
   	
   	List<DiscussmiaoshazhuanquView> selectListView(Wrapper<DiscussmiaoshazhuanquEntity> wrapper);
   	
   	DiscussmiaoshazhuanquView selectView(@Param("ew") Wrapper<DiscussmiaoshazhuanquEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<DiscussmiaoshazhuanquEntity> wrapper);

   	

}

