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


import com.dao.MiaoshazhuanquDao;
import com.entity.MiaoshazhuanquEntity;
import com.service.MiaoshazhuanquService;
import com.entity.vo.MiaoshazhuanquVO;
import com.entity.view.MiaoshazhuanquView;

@Service("miaoshazhuanquService")
public class MiaoshazhuanquServiceImpl extends ServiceImpl<MiaoshazhuanquDao, MiaoshazhuanquEntity> implements MiaoshazhuanquService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<MiaoshazhuanquEntity> page = this.selectPage(
                new Query<MiaoshazhuanquEntity>(params).getPage(),
                new EntityWrapper<MiaoshazhuanquEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<MiaoshazhuanquEntity> wrapper) {
		  Page<MiaoshazhuanquView> page =new Query<MiaoshazhuanquView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<MiaoshazhuanquVO> selectListVO(Wrapper<MiaoshazhuanquEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public MiaoshazhuanquVO selectVO(Wrapper<MiaoshazhuanquEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<MiaoshazhuanquView> selectListView(Wrapper<MiaoshazhuanquEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public MiaoshazhuanquView selectView(Wrapper<MiaoshazhuanquEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
