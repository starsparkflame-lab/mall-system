package com.entity.view;

import com.entity.DiscussmiaoshazhuanquEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 秒杀专区评论表
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2030-03-04 12:22:08
 */
@TableName("discussmiaoshazhuanqu")
public class DiscussmiaoshazhuanquView  extends DiscussmiaoshazhuanquEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public DiscussmiaoshazhuanquView(){
	}
 
 	public DiscussmiaoshazhuanquView(DiscussmiaoshazhuanquEntity discussmiaoshazhuanquEntity){
 	try {
			BeanUtils.copyProperties(this, discussmiaoshazhuanquEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
