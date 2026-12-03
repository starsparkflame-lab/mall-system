import Vue from 'vue';
//配置路由
import VueRouter from 'vue-router'
Vue.use(VueRouter);
//1.创建组件
import Index from '@/views/index'
import Home from '@/views/home'
import Login from '@/views/login'
import NotFound from '@/views/404'
import UpdatePassword from '@/views/update-password'
import pay from '@/views/pay'
import register from '@/views/register'
import center from '@/views/center'
    import lingshifenlei from '@/views/modules/lingshifenlei/list'
    import coupon from '@/views/modules/coupon/list'
    import yonghu from '@/views/modules/yonghu/list'
    import discussmiaoshazhuanqu from '@/views/modules/discussmiaoshazhuanqu/list'
    import chat from '@/views/modules/chat/list'
    import miaoshazhuanqu from '@/views/modules/miaoshazhuanqu/list'
    import pinpai from '@/views/modules/pinpai/list'
    import orders from '@/views/modules/orders/list'
    import config from '@/views/modules/config/list'
    import shangjia from '@/views/modules/shangjia/list'
    import lingshixinxi from '@/views/modules/lingshixinxi/list'
    import discusslingshixinxi from '@/views/modules/discusslingshixinxi/list'


//2.配置路由   注意：名字
export const routes = [{
    path: '/',
    name: '系统首页',
    component: Index,
    children: [{
      // 这里不设置值，是把main作为默认页面
      path: '/',
      name: '系统首页',
      component: Home,
      meta: {icon:'', title:'center', affix: true}
    }, {
      path: '/updatePassword',
      name: '修改密码',
      component: UpdatePassword,
      meta: {icon:'', title:'updatePassword'}
    }, {
      path: '/pay',
      name: '支付',
      component: pay,
      meta: {icon:'', title:'pay'}
    }, {
      path: '/center',
      name: '个人信息',
      component: center,
      meta: {icon:'', title:'center'}
    }
      ,{
	path: '/lingshifenlei',
        name: '零食分类',
        component: lingshifenlei
      }
      ,{
	path: '/coupon',
        name: '优惠券',
        component: coupon
      }
      ,{
	path: '/yonghu',
        name: '用户',
        component: yonghu
      }
      ,{
	path: '/discussmiaoshazhuanqu',
        name: '秒杀专区评论',
        component: discussmiaoshazhuanqu
      }
      ,{
	path: '/chat',
        name: '在线客服',
        component: chat
      }
      ,{
	path: '/miaoshazhuanqu',
        name: '秒杀专区',
        component: miaoshazhuanqu
      }
      ,{
	path: '/pinpai',
        name: '品牌',
        component: pinpai
      }
      ,{
        path: '/orders/:status',
        name: '订单管理',
        component: orders
      }
      ,{
	path: '/config',
        name: '轮播图管理',
        component: config
      }
      ,{
	path: '/shangjia',
        name: '商家',
        component: shangjia
      }
      ,{
	path: '/lingshixinxi',
        name: '零食信息',
        component: lingshixinxi
      }
      ,{
	path: '/discusslingshixinxi',
        name: '零食信息评论',
        component: discusslingshixinxi
      }
    ]
  },
  {
    path: '/login',
    name: 'login',
    component: Login,
    meta: {icon:'', title:'login'}
  },
  {
    path: '/register',
    name: 'register',
    component: register,
    meta: {icon:'', title:'register'}
  },
  {
    path: '*',
    component: NotFound
  }
]
//3.实例化VueRouter  注意：名字
const router = new VueRouter({
  mode: 'hash',
  /*hash模式改为history*/
  routes // （缩写）相当于 routes: routes
})
const originalPush = VueRouter.prototype.push
//修改原型对象中的push方法
VueRouter.prototype.push = function push(location) {
   return originalPush.call(this, location).catch(err => err)
}
export default router;
