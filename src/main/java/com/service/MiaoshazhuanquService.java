package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.MiaoshazhuanquEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.MiaoshazhuanquVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.MiaoshazhuanquView;


/**
 * 秒杀专区
 *
 * @author 
 * @email 
 * @date 2030-03-04 12:22:08
 */
public interface MiaoshazhuanquService extends IService<MiaoshazhuanquEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<MiaoshazhuanquVO> selectListVO(Wrapper<MiaoshazhuanquEntity> wrapper);
   	
   	MiaoshazhuanquVO selectVO(@Param("ew") Wrapper<MiaoshazhuanquEntity> wrapper);
   	
   	List<MiaoshazhuanquView> selectListView(Wrapper<MiaoshazhuanquEntity> wrapper);
   	
   	MiaoshazhuanquView selectView(@Param("ew") Wrapper<MiaoshazhuanquEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<MiaoshazhuanquEntity> wrapper);

   	

}

