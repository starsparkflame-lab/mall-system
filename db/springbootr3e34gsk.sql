-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: springbootr3e34gsk
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `springbootr3e34gsk`
--

/*!40000 DROP DATABASE IF EXISTS `springbootr3e34gsk`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `springbootr3e34gsk` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `springbootr3e34gsk`;

--
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `address` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `address` varchar(200) NOT NULL COMMENT '地址',
  `name` varchar(200) NOT NULL COMMENT '收货人',
  `phone` varchar(200) NOT NULL COMMENT '电话',
  `isdefault` varchar(200) NOT NULL COMMENT '是否默认地址[是/否]',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COMMENT='地址';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,'2030-03-04 04:22:29',11,'宇宙银河系金星1号','金某','13823888881','是'),(2,'2030-03-04 04:22:29',12,'宇宙银河系木星1号','木某','13823888882','是'),(3,'2030-03-04 04:22:29',13,'宇宙银河系水星1号','水某','13823888883','是'),(4,'2030-03-04 04:22:29',14,'宇宙银河系火星1号','火某','13823888884','是'),(5,'2030-03-04 04:22:29',15,'宇宙银河系土星1号','土某','13823888885','是'),(6,'2030-03-04 04:22:29',16,'宇宙银河系月球1号','月某','13823888886','是'),(7,'2030-03-04 04:22:29',17,'宇宙银河系黑洞1号','黑某','13823888887','是'),(8,'2030-03-04 04:22:29',18,'宇宙银河系地球1号','地某','13823888888','是');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cart` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tablename` varchar(200) DEFAULT 'lingshixinxi' COMMENT '商品表名',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) DEFAULT NULL COMMENT '商品名称',
  `picture` longtext COMMENT '图片',
  `buynumber` int(11) NOT NULL COMMENT '购买数量',
  `price` double DEFAULT NULL COMMENT '单价',
  `dianpubianhao` varchar(200) DEFAULT NULL COMMENT '商户名称',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='购物车表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `adminid` bigint(20) DEFAULT NULL COMMENT '管理员id',
  `ask` longtext COMMENT '提问',
  `reply` longtext COMMENT '回复',
  `isreply` int(11) DEFAULT NULL COMMENT '是否回复',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=79 DEFAULT CHARSET=utf8 COMMENT='在线客服';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat`
--

LOCK TABLES `chat` WRITE;
/*!40000 ALTER TABLE `chat` DISABLE KEYS */;
INSERT INTO `chat` VALUES (71,'2030-03-04 04:22:29',1,1,'提问1','回复1',1),(72,'2030-03-04 04:22:29',2,2,'提问2','回复2',2),(73,'2030-03-04 04:22:29',3,3,'提问3','回复3',3),(74,'2030-03-04 04:22:29',4,4,'提问4','回复4',4),(75,'2030-03-04 04:22:29',5,5,'提问5','回复5',5),(76,'2030-03-04 04:22:29',6,6,'提问6','回复6',6),(77,'2030-03-04 04:22:29',7,7,'提问7','回复7',7),(78,'2030-03-04 04:22:29',8,8,'提问8','回复8',8);
/*!40000 ALTER TABLE `chat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg',NULL),(2,'picture2','upload/picture2.jpg',NULL),(3,'picture3','upload/picture3.jpg',NULL);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coupon`
--

DROP TABLE IF EXISTS `coupon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `coupon` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `type` varchar(200) NOT NULL COMMENT '券类型',
  `fullamount` double NOT NULL DEFAULT '0' COMMENT '满额',
  `discountamount` double NOT NULL DEFAULT '0' COMMENT '优惠额',
  `startime` datetime NOT NULL COMMENT '生效时间',
  `endtime` datetime NOT NULL COMMENT '过期时间',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `dianpubianhao` varchar(200) DEFAULT NULL COMMENT '商户名称',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='优惠券';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupon`
--

LOCK TABLES `coupon` WRITE;
/*!40000 ALTER TABLE `coupon` DISABLE KEYS */;
/*!40000 ALTER TABLE `coupon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discusslingshixinxi`
--

DROP TABLE IF EXISTS `discusslingshixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discusslingshixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='零食信息评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discusslingshixinxi`
--

LOCK TABLES `discusslingshixinxi` WRITE;
/*!40000 ALTER TABLE `discusslingshixinxi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discusslingshixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussmiaoshazhuanqu`
--

DROP TABLE IF EXISTS `discussmiaoshazhuanqu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussmiaoshazhuanqu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='秒杀专区评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussmiaoshazhuanqu`
--

LOCK TABLES `discussmiaoshazhuanqu` WRITE;
/*!40000 ALTER TABLE `discussmiaoshazhuanqu` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussmiaoshazhuanqu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lingshifenlei`
--

DROP TABLE IF EXISTS `lingshifenlei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lingshifenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `lingshifenlei` varchar(200) NOT NULL COMMENT '零食分类',
  `image` longtext COMMENT '图片',
  PRIMARY KEY (`id`),
  UNIQUE KEY `lingshifenlei` (`lingshifenlei`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8 COMMENT='零食分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lingshifenlei`
--

LOCK TABLES `lingshifenlei` WRITE;
/*!40000 ALTER TABLE `lingshifenlei` DISABLE KEYS */;
INSERT INTO `lingshifenlei` VALUES (31,'2030-03-04 04:22:29','零食分类1','upload/lingshifenlei_image1.jpg,upload/lingshifenlei_image2.jpg,upload/lingshifenlei_image3.jpg'),(32,'2030-03-04 04:22:29','零食分类2','upload/lingshifenlei_image2.jpg,upload/lingshifenlei_image3.jpg,upload/lingshifenlei_image4.jpg'),(33,'2030-03-04 04:22:29','零食分类3','upload/lingshifenlei_image3.jpg,upload/lingshifenlei_image4.jpg,upload/lingshifenlei_image5.jpg'),(34,'2030-03-04 04:22:29','零食分类4','upload/lingshifenlei_image4.jpg,upload/lingshifenlei_image5.jpg,upload/lingshifenlei_image6.jpg'),(35,'2030-03-04 04:22:29','零食分类5','upload/lingshifenlei_image5.jpg,upload/lingshifenlei_image6.jpg,upload/lingshifenlei_image7.jpg'),(36,'2030-03-04 04:22:29','零食分类6','upload/lingshifenlei_image6.jpg,upload/lingshifenlei_image7.jpg,upload/lingshifenlei_image8.jpg'),(37,'2030-03-04 04:22:29','零食分类7','upload/lingshifenlei_image7.jpg,upload/lingshifenlei_image8.jpg,upload/lingshifenlei_image9.jpg'),(38,'2030-03-04 04:22:29','零食分类8','upload/lingshifenlei_image8.jpg,upload/lingshifenlei_image9.jpg,upload/lingshifenlei_image10.jpg');
/*!40000 ALTER TABLE `lingshifenlei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lingshixinxi`
--

DROP TABLE IF EXISTS `lingshixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lingshixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `lingshimingcheng` varchar(200) NOT NULL COMMENT '零食名称',
  `lingshifenlei` varchar(200) NOT NULL COMMENT '零食分类',
  `lingshitupian` longtext COMMENT '零食图片',
  `pinpai` varchar(200) DEFAULT NULL COMMENT '品牌',
  `guige` varchar(200) DEFAULT NULL COMMENT '规格',
  `lingshijieshao` longtext COMMENT '零食介绍',
  `dianpubianhao` varchar(200) DEFAULT NULL COMMENT '店铺编号',
  `dianpumingcheng` varchar(200) DEFAULT NULL COMMENT '店铺名称',
  `shangjiadizhi` varchar(200) DEFAULT NULL COMMENT '商家地址',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `onelimittimes` int(11) DEFAULT NULL COMMENT '单限',
  `alllimittimes` int(11) DEFAULT NULL COMMENT '库存',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `price` double NOT NULL COMMENT '价格',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8 COMMENT='零食信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lingshixinxi`
--

LOCK TABLES `lingshixinxi` WRITE;
/*!40000 ALTER TABLE `lingshixinxi` DISABLE KEYS */;
INSERT INTO `lingshixinxi` VALUES (51,'2030-03-04 04:22:29','零食名称1','零食分类1','upload/lingshixinxi_lingshitupian1.jpg,upload/lingshixinxi_lingshitupian2.jpg,upload/lingshixinxi_lingshitupian3.jpg','品牌1','规格1','零食介绍1','店铺编号1','店铺名称1','商家地址1','联系电话1',1,99,'2030-03-04 12:22:29',1,0,99.9,1),(52,'2030-03-04 04:22:29','零食名称2','零食分类2','upload/lingshixinxi_lingshitupian2.jpg,upload/lingshixinxi_lingshitupian3.jpg,upload/lingshixinxi_lingshitupian4.jpg','品牌2','规格2','零食介绍2','店铺编号2','店铺名称2','商家地址2','联系电话2',2,99,'2030-03-04 12:22:29',2,0,99.9,2),(53,'2030-03-04 04:22:29','零食名称3','零食分类3','upload/lingshixinxi_lingshitupian3.jpg,upload/lingshixinxi_lingshitupian4.jpg,upload/lingshixinxi_lingshitupian5.jpg','品牌3','规格3','零食介绍3','店铺编号3','店铺名称3','商家地址3','联系电话3',3,99,'2030-03-04 12:22:29',3,0,99.9,3),(54,'2030-03-04 04:22:29','零食名称4','零食分类4','upload/lingshixinxi_lingshitupian4.jpg,upload/lingshixinxi_lingshitupian5.jpg,upload/lingshixinxi_lingshitupian6.jpg','品牌4','规格4','零食介绍4','店铺编号4','店铺名称4','商家地址4','联系电话4',4,99,'2030-03-04 12:22:29',4,0,99.9,4),(55,'2030-03-04 04:22:29','零食名称5','零食分类5','upload/lingshixinxi_lingshitupian5.jpg,upload/lingshixinxi_lingshitupian6.jpg,upload/lingshixinxi_lingshitupian7.jpg','品牌5','规格5','零食介绍5','店铺编号5','店铺名称5','商家地址5','联系电话5',5,99,'2030-03-04 12:22:29',5,0,99.9,5),(56,'2030-03-04 04:22:29','零食名称6','零食分类6','upload/lingshixinxi_lingshitupian6.jpg,upload/lingshixinxi_lingshitupian7.jpg,upload/lingshixinxi_lingshitupian8.jpg','品牌6','规格6','零食介绍6','店铺编号6','店铺名称6','商家地址6','联系电话6',6,99,'2030-03-04 12:22:29',6,0,99.9,6),(57,'2030-03-04 04:22:29','零食名称7','零食分类7','upload/lingshixinxi_lingshitupian7.jpg,upload/lingshixinxi_lingshitupian8.jpg,upload/lingshixinxi_lingshitupian9.jpg','品牌7','规格7','零食介绍7','店铺编号7','店铺名称7','商家地址7','联系电话7',7,99,'2030-03-04 12:22:29',7,0,99.9,7),(58,'2030-03-04 04:22:29','零食名称8','零食分类8','upload/lingshixinxi_lingshitupian8.jpg,upload/lingshixinxi_lingshitupian9.jpg,upload/lingshixinxi_lingshitupian10.jpg','品牌8','规格8','零食介绍8','店铺编号8','店铺名称8','商家地址8','联系电话8',8,99,'2030-03-04 12:22:29',8,0,99.9,8);
/*!40000 ALTER TABLE `lingshixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `miaoshazhuanqu`
--

DROP TABLE IF EXISTS `miaoshazhuanqu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `miaoshazhuanqu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) NOT NULL COMMENT '标题',
  `tupian` longtext COMMENT '图片',
  `neirong` longtext NOT NULL COMMENT '内容',
  `dianpubianhao` varchar(200) DEFAULT NULL COMMENT '店铺编号',
  `dianpumingcheng` varchar(200) DEFAULT NULL COMMENT '店铺名称',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `reversetime` datetime DEFAULT NULL COMMENT '倒计结束时间',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `price` double NOT NULL COMMENT '价格',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8 COMMENT='秒杀专区';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `miaoshazhuanqu`
--

LOCK TABLES `miaoshazhuanqu` WRITE;
/*!40000 ALTER TABLE `miaoshazhuanqu` DISABLE KEYS */;
INSERT INTO `miaoshazhuanqu` VALUES (61,'2030-03-04 04:22:29','标题1','upload/miaoshazhuanqu_tupian1.jpg,upload/miaoshazhuanqu_tupian2.jpg,upload/miaoshazhuanqu_tupian3.jpg','内容1','店铺编号1','店铺名称1','2030-03-04 12:22:29','2030-03-05 00:00:00',0,99.9,1),(62,'2030-03-04 04:22:29','标题2','upload/miaoshazhuanqu_tupian2.jpg,upload/miaoshazhuanqu_tupian3.jpg,upload/miaoshazhuanqu_tupian4.jpg','内容2','店铺编号2','店铺名称2','2030-03-04 12:22:29','2030-03-05 00:00:00',0,99.9,2),(63,'2030-03-04 04:22:29','标题3','upload/miaoshazhuanqu_tupian3.jpg,upload/miaoshazhuanqu_tupian4.jpg,upload/miaoshazhuanqu_tupian5.jpg','内容3','店铺编号3','店铺名称3','2030-03-04 12:22:29','2030-03-05 00:00:00',0,99.9,3),(64,'2030-03-04 04:22:29','标题4','upload/miaoshazhuanqu_tupian4.jpg,upload/miaoshazhuanqu_tupian5.jpg,upload/miaoshazhuanqu_tupian6.jpg','内容4','店铺编号4','店铺名称4','2030-03-04 12:22:29','2030-03-05 00:00:00',0,99.9,4),(65,'2030-03-04 04:22:29','标题5','upload/miaoshazhuanqu_tupian5.jpg,upload/miaoshazhuanqu_tupian6.jpg,upload/miaoshazhuanqu_tupian7.jpg','内容5','店铺编号5','店铺名称5','2030-03-04 12:22:29','2030-03-05 00:00:00',0,99.9,5),(66,'2030-03-04 04:22:29','标题6','upload/miaoshazhuanqu_tupian6.jpg,upload/miaoshazhuanqu_tupian7.jpg,upload/miaoshazhuanqu_tupian8.jpg','内容6','店铺编号6','店铺名称6','2030-03-04 12:22:29','2030-03-05 00:00:00',0,99.9,6),(67,'2030-03-04 04:22:29','标题7','upload/miaoshazhuanqu_tupian7.jpg,upload/miaoshazhuanqu_tupian8.jpg,upload/miaoshazhuanqu_tupian9.jpg','内容7','店铺编号7','店铺名称7','2030-03-04 12:22:29','2030-03-05 00:00:00',0,99.9,7),(68,'2030-03-04 04:22:29','标题8','upload/miaoshazhuanqu_tupian8.jpg,upload/miaoshazhuanqu_tupian9.jpg,upload/miaoshazhuanqu_tupian10.jpg','内容8','店铺编号8','店铺名称8','2030-03-04 12:22:29','2030-03-05 00:00:00',0,99.9,8);
/*!40000 ALTER TABLE `miaoshazhuanqu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mycoupon`
--

DROP TABLE IF EXISTS `mycoupon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mycoupon` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `couponid` bigint(20) NOT NULL COMMENT '优惠券id',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `couponnumber` varchar(200) NOT NULL COMMENT '券编号',
  `fullamount` double NOT NULL DEFAULT '0' COMMENT '满额',
  `discountamount` double NOT NULL DEFAULT '0' COMMENT '优惠额',
  `startime` datetime DEFAULT NULL COMMENT '生效时间',
  `endtime` datetime DEFAULT NULL COMMENT '过期时间',
  `type` varchar(200) DEFAULT NULL COMMENT '优惠券类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `status` varchar(200) DEFAULT NULL COMMENT '状态',
  `dianpubianhao` varchar(200) DEFAULT NULL COMMENT '商户名称',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='我的优惠券';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mycoupon`
--

LOCK TABLES `mycoupon` WRITE;
/*!40000 ALTER TABLE `mycoupon` DISABLE KEYS */;
/*!40000 ALTER TABLE `mycoupon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `orderid` varchar(200) NOT NULL COMMENT '订单编号',
  `tablename` varchar(200) DEFAULT 'miaoshazhuanqu' COMMENT '商品表名',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) DEFAULT NULL COMMENT '商品名称',
  `picture` longtext COMMENT '商品图片',
  `buynumber` int(11) NOT NULL COMMENT '购买数量',
  `price` double NOT NULL DEFAULT '0' COMMENT '价格',
  `total` double NOT NULL DEFAULT '0' COMMENT '总价格',
  `type` int(11) DEFAULT '1' COMMENT '支付类型',
  `status` varchar(200) DEFAULT NULL COMMENT '状态',
  `address` varchar(200) DEFAULT NULL COMMENT '地址',
  `tel` varchar(200) DEFAULT NULL COMMENT '电话',
  `consignee` varchar(200) DEFAULT NULL COMMENT '收货人',
  `logistics` longtext COMMENT '物流',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `dianpubianhao` varchar(200) DEFAULT NULL COMMENT '商户名称',
  `sfsh` varchar(200) DEFAULT '' COMMENT '是否审核',
  `shhf` longtext COMMENT '审核回复',
  `role` varchar(200) DEFAULT NULL COMMENT '用户角色',
  `couponnumber` varchar(200) DEFAULT NULL COMMENT '券编号',
  `discountamount` double DEFAULT '0' COMMENT '优惠额',
  `orderno` varchar(200) DEFAULT NULL COMMENT '统一订单编号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `orderid` (`orderid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pinpai`
--

DROP TABLE IF EXISTS `pinpai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pinpai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `pinpai` varchar(200) NOT NULL COMMENT '品牌',
  PRIMARY KEY (`id`),
  UNIQUE KEY `pinpai` (`pinpai`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8 COMMENT='品牌';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pinpai`
--

LOCK TABLES `pinpai` WRITE;
/*!40000 ALTER TABLE `pinpai` DISABLE KEYS */;
INSERT INTO `pinpai` VALUES (41,'2030-03-04 04:22:29','品牌1'),(42,'2030-03-04 04:22:29','品牌2'),(43,'2030-03-04 04:22:29','品牌3'),(44,'2030-03-04 04:22:29','品牌4'),(45,'2030-03-04 04:22:29','品牌5'),(46,'2030-03-04 04:22:29','品牌6'),(47,'2030-03-04 04:22:29','品牌7'),(48,'2030-03-04 04:22:29','品牌8');
/*!40000 ALTER TABLE `pinpai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shangjia`
--

DROP TABLE IF EXISTS `shangjia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shangjia` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dianpubianhao` varchar(200) NOT NULL COMMENT '店铺编号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `dianpumingcheng` varchar(200) NOT NULL COMMENT '店铺名称',
  `shangjiadizhi` varchar(200) DEFAULT NULL COMMENT '商家地址',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `dianputupian` longtext COMMENT '店铺图片',
  `money` double DEFAULT '0' COMMENT '余额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `dianpubianhao` (`dianpubianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8 COMMENT='商家';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shangjia`
--

LOCK TABLES `shangjia` WRITE;
/*!40000 ALTER TABLE `shangjia` DISABLE KEYS */;
INSERT INTO `shangjia` VALUES (21,'2030-03-04 04:22:29','店铺编号1','123456','店铺名称1','商家地址1','联系电话1','upload/shangjia_dianputupian1.jpg',200),(22,'2030-03-04 04:22:29','店铺编号2','123456','店铺名称2','商家地址2','联系电话2','upload/shangjia_dianputupian2.jpg',200),(23,'2030-03-04 04:22:29','店铺编号3','123456','店铺名称3','商家地址3','联系电话3','upload/shangjia_dianputupian3.jpg',200),(24,'2030-03-04 04:22:29','店铺编号4','123456','店铺名称4','商家地址4','联系电话4','upload/shangjia_dianputupian4.jpg',200),(25,'2030-03-04 04:22:29','店铺编号5','123456','店铺名称5','商家地址5','联系电话5','upload/shangjia_dianputupian5.jpg',200),(26,'2030-03-04 04:22:29','店铺编号6','123456','店铺名称6','商家地址6','联系电话6','upload/shangjia_dianputupian6.jpg',200),(27,'2030-03-04 04:22:29','店铺编号7','123456','店铺名称7','商家地址7','联系电话7','upload/shangjia_dianputupian7.jpg',200),(28,'2030-03-04 04:22:29','店铺编号8','123456','店铺名称8','商家地址8','联系电话8','upload/shangjia_dianputupian8.jpg',200);
/*!40000 ALTER TABLE `shangjia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext COMMENT '图片',
  `type` varchar(200) DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `image` varchar(200) DEFAULT NULL COMMENT '头像',
  `role` varchar(100) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='用户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','admin','upload/image1.jpg','管理员','2030-03-04 04:22:29');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuming` varchar(200) NOT NULL COMMENT '用户名',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `nicheng` varchar(200) NOT NULL COMMENT '昵称',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `shoujihao` varchar(200) DEFAULT NULL COMMENT '手机号',
  `touxiang` longtext COMMENT '头像',
  `money` double DEFAULT '0' COMMENT '余额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuming` (`yonghuming`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (11,'2030-03-04 04:22:29','用户名1','123456','昵称1','男',1,'13823888881','upload/yonghu_touxiang1.jpg',200),(12,'2030-03-04 04:22:29','用户名2','123456','昵称2','男',2,'13823888882','upload/yonghu_touxiang2.jpg',200),(13,'2030-03-04 04:22:29','用户名3','123456','昵称3','男',3,'13823888883','upload/yonghu_touxiang3.jpg',200),(14,'2030-03-04 04:22:29','用户名4','123456','昵称4','男',4,'13823888884','upload/yonghu_touxiang4.jpg',200),(15,'2030-03-04 04:22:29','用户名5','123456','昵称5','男',5,'13823888885','upload/yonghu_touxiang5.jpg',200),(16,'2030-03-04 04:22:29','用户名6','123456','昵称6','男',6,'13823888886','upload/yonghu_touxiang6.jpg',200),(17,'2030-03-04 04:22:29','用户名7','123456','昵称7','男',7,'13823888887','upload/yonghu_touxiang7.jpg',200),(18,'2030-03-04 04:22:29','用户名8','123456','昵称8','男',8,'13823888888','upload/yonghu_touxiang8.jpg',200);
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2030-03-10 17:56:54
