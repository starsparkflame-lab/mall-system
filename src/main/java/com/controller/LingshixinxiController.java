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

import com.entity.LingshixinxiEntity;
import com.entity.view.LingshixinxiView;

import com.service.LingshixinxiService;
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
 * 零食信息
 * 后端接口
 * @author 
 * @email 
 * @date 2030-03-04 12:22:08
 */
@RestController
@RequestMapping("/lingshixinxi")
public class LingshixinxiController {
    @Autowired
    private LingshixinxiService lingshixinxiService;

    @Autowired
    private StoreupService storeupService;



    



    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,LingshixinxiEntity lingshixinxi,
                @RequestParam(required = false) Double pricestart,
                @RequestParam(required = false) Double priceend,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("shangjia")) {
			lingshixinxi.setDianpubianhao((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<LingshixinxiEntity> ew = new EntityWrapper<LingshixinxiEntity>();
                if(pricestart!=null) ew.ge("price", pricestart);
                if(priceend!=null) ew.le("price", priceend);

		PageUtils page = lingshixinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, lingshixinxi), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,LingshixinxiEntity lingshixinxi, 
                @RequestParam(required = false) Double pricestart,
                @RequestParam(required = false) Double priceend,
		HttpServletRequest request){
        EntityWrapper<LingshixinxiEntity> ew = new EntityWrapper<LingshixinxiEntity>();
                if(pricestart!=null) ew.ge("price", pricestart);
                if(priceend!=null) ew.le("price", priceend);

		PageUtils page = lingshixinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, lingshixinxi), params), params));
        return R.ok().put("data", page);
    }



	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( LingshixinxiEntity lingshixinxi){
       	EntityWrapper<LingshixinxiEntity> ew = new EntityWrapper<LingshixinxiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( lingshixinxi, "lingshixinxi")); 
        return R.ok().put("data", lingshixinxiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(LingshixinxiEntity lingshixinxi){
        EntityWrapper< LingshixinxiEntity> ew = new EntityWrapper< LingshixinxiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( lingshixinxi, "lingshixinxi")); 
		LingshixinxiView lingshixinxiView =  lingshixinxiService.selectView(ew);
		return R.ok("查询零食信息成功").put("data", lingshixinxiView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        LingshixinxiEntity lingshixinxi = lingshixinxiService.selectById(id);
		lingshixinxi.setClicknum(lingshixinxi.getClicknum()+1);
		lingshixinxi.setClicktime(new Date());
		lingshixinxiService.updateById(lingshixinxi);
        lingshixinxi = lingshixinxiService.selectView(new EntityWrapper<LingshixinxiEntity>().eq("id", id));
        return R.ok().put("data", lingshixinxi);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        LingshixinxiEntity lingshixinxi = lingshixinxiService.selectById(id);
		lingshixinxi.setClicknum(lingshixinxi.getClicknum()+1);
		lingshixinxi.setClicktime(new Date());
		lingshixinxiService.updateById(lingshixinxi);
        lingshixinxi = lingshixinxiService.selectView(new EntityWrapper<LingshixinxiEntity>().eq("id", id));
        return R.ok().put("data", lingshixinxi);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody LingshixinxiEntity lingshixinxi, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(lingshixinxi);
        lingshixinxiService.insert(lingshixinxi);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody LingshixinxiEntity lingshixinxi, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(lingshixinxi);
        lingshixinxiService.insert(lingshixinxi);
        return R.ok();
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody LingshixinxiEntity lingshixinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(lingshixinxi);
        lingshixinxiService.updateById(lingshixinxi);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        lingshixinxiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	
	/**
     * 前端智能排序
     */
	@IgnoreAuth
    @RequestMapping("/autoSort")
    public R autoSort(@RequestParam Map<String, Object> params,LingshixinxiEntity lingshixinxi, HttpServletRequest request,String pre){
        EntityWrapper<LingshixinxiEntity> ew = new EntityWrapper<LingshixinxiEntity>();
        Map<String, Object> newMap = new HashMap<String, Object>();
        Map<String, Object> param = new HashMap<String, Object>();
		Iterator<Map.Entry<String, Object>> it = param.entrySet().iterator();
		while (it.hasNext()) {
			Map.Entry<String, Object> entry = it.next();
			String key = entry.getKey();
			String newKey = entry.getKey();
			if (pre.endsWith(".")) {
				newMap.put(pre + newKey, entry.getValue());
			} else if (StringUtils.isEmpty(pre)) {
				newMap.put(newKey, entry.getValue());
			} else {
				newMap.put(pre + "." + newKey, entry.getValue());
			}
		}
		params.put("sort", "clicknum");
        params.put("order", "desc");
		PageUtils page = lingshixinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, lingshixinxi), params), params));
        return R.ok().put("data", page);
    }










}
