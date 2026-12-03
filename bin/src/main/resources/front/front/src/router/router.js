import VueRouter from 'vue-router'

//引入组件
import Index from '../pages'
import Home from '../pages/home/home'
import Login from '../pages/login/login'
import Register from '../pages/register/register'
import Center from '../pages/center/center'
import Storeup from '../pages/storeup/list'
import AddrList from '../pages/shop-address/list'
import AddrAdd from '../pages/shop-address/addOrUpdate'
import Order from '../pages/shop-order/list'
import OrderConfirm from '../pages/shop-order/confirm'
import Cart from '../pages/shop-cart/list'
import payList from '../pages/pay'

import yonghuList from '../pages/yonghu/list'
import yonghuDetail from '../pages/yonghu/detail'
import yonghuAdd from '../pages/yonghu/add'
import shangjiaList from '../pages/shangjia/list'
import shangjiaDetail from '../pages/shangjia/detail'
import shangjiaAdd from '../pages/shangjia/add'
import lingshifenleiList from '../pages/lingshifenlei/list'
import lingshifenleiDetail from '../pages/lingshifenlei/detail'
import lingshifenleiAdd from '../pages/lingshifenlei/add'
import pinpaiList from '../pages/pinpai/list'
import pinpaiDetail from '../pages/pinpai/detail'
import pinpaiAdd from '../pages/pinpai/add'
import lingshixinxiList from '../pages/lingshixinxi/list'
import lingshixinxiDetail from '../pages/lingshixinxi/detail'
import lingshixinxiAdd from '../pages/lingshixinxi/add'
import miaoshazhuanquList from '../pages/miaoshazhuanqu/list'
import miaoshazhuanquDetail from '../pages/miaoshazhuanqu/detail'
import miaoshazhuanquAdd from '../pages/miaoshazhuanqu/add'
import couponList from '../pages/coupon/list'
import couponDetail from '../pages/coupon/detail'
import couponAdd from '../pages/coupon/add'
import mycouponList from '../pages/mycoupon/list'
import mycouponDetail from '../pages/mycoupon/detail'
import mycouponAdd from '../pages/mycoupon/add'
import discusslingshixinxiList from '../pages/discusslingshixinxi/list'
import discusslingshixinxiDetail from '../pages/discusslingshixinxi/detail'
import discusslingshixinxiAdd from '../pages/discusslingshixinxi/add'
import discussmiaoshazhuanquList from '../pages/discussmiaoshazhuanqu/list'
import discussmiaoshazhuanquDetail from '../pages/discussmiaoshazhuanqu/detail'
import discussmiaoshazhuanquAdd from '../pages/discussmiaoshazhuanqu/add'

const originalPush = VueRouter.prototype.push
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}

//配置路由
export default new VueRouter({
	routes:[
		{
      path: '/',
      redirect: '/index/home'
    },
		{
			path: '/index',
			component: Index,
			children:[
				{
					path: 'home',
					component: Home
				},
				{
					path: 'center',
					component: Center,
				},
				{
					path: 'pay',
					component: payList,
				},
				{
					path: 'storeup',
					component: Storeup
				},
                {
                    path: 'shop-address/list',
                    component: AddrList
                },
                {
                    path: 'shop-address/addOrUpdate',
                    component: AddrAdd
                },
				{
					path: 'shop-order/order',
					component: Order
				},
				{
					path: 'cart',
					component: Cart
				},
				{
					path: 'shop-order/orderConfirm',
					component: OrderConfirm
				},
				{
					path: 'yonghu',
					component: yonghuList
				},
				{
					path: 'yonghuDetail',
					component: yonghuDetail
				},
				{
					path: 'yonghuAdd',
					component: yonghuAdd
				},
				{
					path: 'shangjia',
					component: shangjiaList
				},
				{
					path: 'shangjiaDetail',
					component: shangjiaDetail
				},
				{
					path: 'shangjiaAdd',
					component: shangjiaAdd
				},
				{
					path: 'lingshifenlei',
					component: lingshifenleiList
				},
				{
					path: 'lingshifenleiDetail',
					component: lingshifenleiDetail
				},
				{
					path: 'lingshifenleiAdd',
					component: lingshifenleiAdd
				},
				{
					path: 'pinpai',
					component: pinpaiList
				},
				{
					path: 'pinpaiDetail',
					component: pinpaiDetail
				},
				{
					path: 'pinpaiAdd',
					component: pinpaiAdd
				},
				{
					path: 'lingshixinxi',
					component: lingshixinxiList
				},
				{
					path: 'lingshixinxiDetail',
					component: lingshixinxiDetail
				},
				{
					path: 'lingshixinxiAdd',
					component: lingshixinxiAdd
				},
				{
					path: 'miaoshazhuanqu',
					component: miaoshazhuanquList
				},
				{
					path: 'miaoshazhuanquDetail',
					component: miaoshazhuanquDetail
				},
				{
					path: 'miaoshazhuanquAdd',
					component: miaoshazhuanquAdd
				},
				{
					path: 'coupon',
					component: couponList
				},
				{
					path: 'couponDetail',
					component: couponDetail
				},
				{
					path: 'couponAdd',
					component: couponAdd
				},
				{
					path: 'mycoupon',
					component: mycouponList
				},
				{
					path: 'mycouponDetail',
					component: mycouponDetail
				},
				{
					path: 'mycouponAdd',
					component: mycouponAdd
				},
				{
					path: 'discusslingshixinxi',
					component: discusslingshixinxiList
				},
				{
					path: 'discusslingshixinxiDetail',
					component: discusslingshixinxiDetail
				},
				{
					path: 'discusslingshixinxiAdd',
					component: discusslingshixinxiAdd
				},
				{
					path: 'discussmiaoshazhuanqu',
					component: discussmiaoshazhuanquList
				},
				{
					path: 'discussmiaoshazhuanquDetail',
					component: discussmiaoshazhuanquDetail
				},
				{
					path: 'discussmiaoshazhuanquAdd',
					component: discussmiaoshazhuanquAdd
				},
			]
		},
		{
			path: '/login',
			component: Login
		},
		{
			path: '/register',
			component: Register
		},
	]
})
