package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Map;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;

import com.utils.ValidatorUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;

import com.entity.MiaoshazhuanquEntity;
import com.entity.view.MiaoshazhuanquView;

import com.service.MiaoshazhuanquService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;
import com.service.StoreupService;
import com.entity.StoreupEntity;

/**
 * 秒杀专区
 * 后端接口
 * @author 
 * @email 
 * @date 2030-03-04 12:22:08
 */
@RestController
@RequestMapping("/miaoshazhuanqu")
public class MiaoshazhuanquController {
    @Autowired
    private MiaoshazhuanquService miaoshazhuanquService;

    @Autowired
    private StoreupService storeupService;



    



    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,MiaoshazhuanquEntity miaoshazhuanqu,
                @RequestParam(required = false) Double pricestart,
                @RequestParam(required = false) Double priceend,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("shangjia")) {
			miaoshazhuanqu.setDianpubianhao((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<MiaoshazhuanquEntity> ew = new EntityWrapper<MiaoshazhuanquEntity>();
                if(pricestart!=null) ew.ge("price", pricestart);
                if(priceend!=null) ew.le("price", priceend);

		PageUtils page = miaoshazhuanquService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, miaoshazhuanqu), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,MiaoshazhuanquEntity miaoshazhuanqu, 
                @RequestParam(required = false) Double pricestart,
                @RequestParam(required = false) Double priceend,
		HttpServletRequest request){
        EntityWrapper<MiaoshazhuanquEntity> ew = new EntityWrapper<MiaoshazhuanquEntity>();
                if(pricestart!=null) ew.ge("price", pricestart);
                if(priceend!=null) ew.le("price", priceend);

		PageUtils page = miaoshazhuanquService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, miaoshazhuanqu), params), params));
        return R.ok().put("data", page);
    }



	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( MiaoshazhuanquEntity miaoshazhuanqu){
       	EntityWrapper<MiaoshazhuanquEntity> ew = new EntityWrapper<MiaoshazhuanquEntity>();
      	ew.allEq(MPUtil.allEQMapPre( miaoshazhuanqu, "miaoshazhuanqu")); 
        return R.ok().put("data", miaoshazhuanquService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(MiaoshazhuanquEntity miaoshazhuanqu){
        EntityWrapper< MiaoshazhuanquEntity> ew = new EntityWrapper< MiaoshazhuanquEntity>();
 		ew.allEq(MPUtil.allEQMapPre( miaoshazhuanqu, "miaoshazhuanqu")); 
		MiaoshazhuanquView miaoshazhuanquView =  miaoshazhuanquService.selectView(ew);
		return R.ok("查询秒杀专区成功").put("data", miaoshazhuanquView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        MiaoshazhuanquEntity miaoshazhuanqu = miaoshazhuanquService.selectById(id);
        return R.ok().put("data", miaoshazhuanqu);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        MiaoshazhuanquEntity miaoshazhuanqu = miaoshazhuanquService.selectById(id);
        return R.ok().put("data", miaoshazhuanqu);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody MiaoshazhuanquEntity miaoshazhuanqu, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(miaoshazhuanqu);
        miaoshazhuanquService.insert(miaoshazhuanqu);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody MiaoshazhuanquEntity miaoshazhuanqu, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(miaoshazhuanqu);
        miaoshazhuanquService.insert(miaoshazhuanqu);
        return R.ok();
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody MiaoshazhuanquEntity miaoshazhuanqu, HttpServletRequest request){
        //ValidatorUtils.validateEntity(miaoshazhuanqu);
        miaoshazhuanquService.updateById(miaoshazhuanqu);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        miaoshazhuanquService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	










}
