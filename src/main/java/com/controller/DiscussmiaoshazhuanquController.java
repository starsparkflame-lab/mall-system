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

import com.entity.DiscussmiaoshazhuanquEntity;
import com.entity.view.DiscussmiaoshazhuanquView;

import com.service.DiscussmiaoshazhuanquService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 秒杀专区评论表
 * 后端接口
 * @author 
 * @email 
 * @date 2030-03-04 12:22:08
 */
@RestController
@RequestMapping("/discussmiaoshazhuanqu")
public class DiscussmiaoshazhuanquController {
    @Autowired
    private DiscussmiaoshazhuanquService discussmiaoshazhuanquService;




    



    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,DiscussmiaoshazhuanquEntity discussmiaoshazhuanqu,
		HttpServletRequest request){
        EntityWrapper<DiscussmiaoshazhuanquEntity> ew = new EntityWrapper<DiscussmiaoshazhuanquEntity>();

		PageUtils page = discussmiaoshazhuanquService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, discussmiaoshazhuanqu), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,DiscussmiaoshazhuanquEntity discussmiaoshazhuanqu, 
		HttpServletRequest request){
        EntityWrapper<DiscussmiaoshazhuanquEntity> ew = new EntityWrapper<DiscussmiaoshazhuanquEntity>();

		PageUtils page = discussmiaoshazhuanquService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, discussmiaoshazhuanqu), params), params));
        return R.ok().put("data", page);
    }



	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( DiscussmiaoshazhuanquEntity discussmiaoshazhuanqu){
       	EntityWrapper<DiscussmiaoshazhuanquEntity> ew = new EntityWrapper<DiscussmiaoshazhuanquEntity>();
      	ew.allEq(MPUtil.allEQMapPre( discussmiaoshazhuanqu, "discussmiaoshazhuanqu")); 
        return R.ok().put("data", discussmiaoshazhuanquService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(DiscussmiaoshazhuanquEntity discussmiaoshazhuanqu){
        EntityWrapper< DiscussmiaoshazhuanquEntity> ew = new EntityWrapper< DiscussmiaoshazhuanquEntity>();
 		ew.allEq(MPUtil.allEQMapPre( discussmiaoshazhuanqu, "discussmiaoshazhuanqu")); 
		DiscussmiaoshazhuanquView discussmiaoshazhuanquView =  discussmiaoshazhuanquService.selectView(ew);
		return R.ok("查询秒杀专区评论表成功").put("data", discussmiaoshazhuanquView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        DiscussmiaoshazhuanquEntity discussmiaoshazhuanqu = discussmiaoshazhuanquService.selectById(id);
        return R.ok().put("data", discussmiaoshazhuanqu);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        DiscussmiaoshazhuanquEntity discussmiaoshazhuanqu = discussmiaoshazhuanquService.selectById(id);
        return R.ok().put("data", discussmiaoshazhuanqu);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody DiscussmiaoshazhuanquEntity discussmiaoshazhuanqu, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(discussmiaoshazhuanqu);
        discussmiaoshazhuanquService.insert(discussmiaoshazhuanqu);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody DiscussmiaoshazhuanquEntity discussmiaoshazhuanqu, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(discussmiaoshazhuanqu);
        discussmiaoshazhuanquService.insert(discussmiaoshazhuanqu);
        return R.ok();
    }



     /**
     * 获取用户密保
     */
    @RequestMapping("/security")
    @IgnoreAuth
    public R security(@RequestParam String username){
        DiscussmiaoshazhuanquEntity discussmiaoshazhuanqu = discussmiaoshazhuanquService.selectOne(new EntityWrapper<DiscussmiaoshazhuanquEntity>().eq("", username));
        return R.ok().put("data", discussmiaoshazhuanqu);
    }


    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @IgnoreAuth
    public R update(@RequestBody DiscussmiaoshazhuanquEntity discussmiaoshazhuanqu, HttpServletRequest request){
        //ValidatorUtils.validateEntity(discussmiaoshazhuanqu);
        discussmiaoshazhuanquService.updateById(discussmiaoshazhuanqu);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        discussmiaoshazhuanquService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	
	/**
     * 前端智能排序
     */
	@IgnoreAuth
    @RequestMapping("/autoSort")
    public R autoSort(@RequestParam Map<String, Object> params,DiscussmiaoshazhuanquEntity discussmiaoshazhuanqu, HttpServletRequest request,String pre){
        EntityWrapper<DiscussmiaoshazhuanquEntity> ew = new EntityWrapper<DiscussmiaoshazhuanquEntity>();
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
		params.put("sort", "clicktime");
        params.put("order", "desc");
		PageUtils page = discussmiaoshazhuanquService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, discussmiaoshazhuanqu), params), params));
        return R.ok().put("data", page);
    }










}
