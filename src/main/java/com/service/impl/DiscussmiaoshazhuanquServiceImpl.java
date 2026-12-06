package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.DiscussmiaoshazhuanquDao;
import com.entity.DiscussmiaoshazhuanquEntity;
import com.service.DiscussmiaoshazhuanquService;
import com.entity.vo.DiscussmiaoshazhuanquVO;
import com.entity.view.DiscussmiaoshazhuanquView;

@Service("discussmiaoshazhuanquService")
public class DiscussmiaoshazhuanquServiceImpl extends ServiceImpl<DiscussmiaoshazhuanquDao, DiscussmiaoshazhuanquEntity> implements DiscussmiaoshazhuanquService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<DiscussmiaoshazhuanquEntity> page = this.selectPage(
                new Query<DiscussmiaoshazhuanquEntity>(params).getPage(),
                new EntityWrapper<DiscussmiaoshazhuanquEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<DiscussmiaoshazhuanquEntity> wrapper) {
		  Page<DiscussmiaoshazhuanquView> page =new Query<DiscussmiaoshazhuanquView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<DiscussmiaoshazhuanquVO> selectListVO(Wrapper<DiscussmiaoshazhuanquEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public DiscussmiaoshazhuanquVO selectVO(Wrapper<DiscussmiaoshazhuanquEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<DiscussmiaoshazhuanquView> selectListView(Wrapper<DiscussmiaoshazhuanquEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public DiscussmiaoshazhuanquView selectView(Wrapper<DiscussmiaoshazhuanquEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
