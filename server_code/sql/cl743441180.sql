-- MySQL dump 10.13  Distrib 5.7.44, for Linux (x86_64)
--
-- Host: localhost    Database: cl743441180
-- ------------------------------------------------------
-- Server version	5.7.44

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
-- Current Database: `cl743441180`
--

/*!40000 DROP DATABASE IF EXISTS `cl743441180`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl743441180` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl743441180`;

--
-- Table structure for table `aboutus`
--

DROP TABLE IF EXISTS `aboutus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aboutus` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `subtitle` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '副标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `picture1` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片1',
  `picture2` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片2',
  `picture3` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='发展历程';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aboutus`
--

LOCK TABLES `aboutus` WRITE;
/*!40000 ALTER TABLE `aboutus` DISABLE KEYS */;
INSERT INTO `aboutus` VALUES (1,'2025-03-15 17:38:10','发展历程','DEVELOPMENT HISTORY','山川如画，水光潋滟。在这美丽的自然世界里，我们不禁沉醉于那迷人的风景。春天，花儿盛开，绿树成荫，仿佛置身于童话之中\n；夏天，阳光明媚，海风拂面，让人心旷神怡；秋天，枫叶满山，金色的稻田波光粼粼，令人流连忘返。','file/aboutusPicture1.jpg','file/aboutusPicture2.jpg','file/aboutusPicture3.jpg');
/*!40000 ALTER TABLE `aboutus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `anquanjiankong`
--

DROP TABLE IF EXISTS `anquanjiankong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `anquanjiankong` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiankongshebei` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '监控设备',
  `jiankonghuamian` longtext COLLATE utf8mb4_unicode_ci COMMENT '监控画面',
  `shebeiweizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备位置',
  `jiankongshijianchuo` datetime DEFAULT NULL COMMENT '监控时间戳',
  `jiankongshipin` longtext COLLATE utf8mb4_unicode_ci COMMENT '监控视频',
  `jiankongzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '监控状态',
  `shijianjilu` longtext COLLATE utf8mb4_unicode_ci COMMENT '事件记录',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='安全监控';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `anquanjiankong`
--

LOCK TABLES `anquanjiankong` WRITE;
/*!40000 ALTER TABLE `anquanjiankong` DISABLE KEYS */;
INSERT INTO `anquanjiankong` VALUES (1,'2025-03-15 17:38:11','监控设备1','file/anquanjiankongJiankonghuamian1.jpg,file/anquanjiankongJiankonghuamian2.jpg,file/anquanjiankongJiankonghuamian3.jpg','设备位置1','2025-03-16 01:38:11','','正常运行','事件记录1'),(2,'2025-03-15 17:38:11','监控设备2','file/anquanjiankongJiankonghuamian2.jpg,file/anquanjiankongJiankonghuamian3.jpg,file/anquanjiankongJiankonghuamian4.jpg','设备位置2','2025-03-16 01:38:11','','正常运行','事件记录2'),(3,'2025-03-15 17:38:11','监控设备3','file/anquanjiankongJiankonghuamian3.jpg,file/anquanjiankongJiankonghuamian4.jpg,file/anquanjiankongJiankonghuamian5.jpg','设备位置3','2025-03-16 01:38:11','','正常运行','事件记录3'),(4,'2025-03-15 17:38:11','监控设备4','file/anquanjiankongJiankonghuamian4.jpg,file/anquanjiankongJiankonghuamian5.jpg,file/anquanjiankongJiankonghuamian6.jpg','设备位置4','2025-03-16 01:38:11','','正常运行','事件记录4'),(5,'2025-03-15 17:38:11','监控设备5','file/anquanjiankongJiankonghuamian5.jpg,file/anquanjiankongJiankonghuamian6.jpg,file/anquanjiankongJiankonghuamian7.jpg','设备位置5','2025-03-16 01:38:11','','正常运行','事件记录5'),(6,'2025-03-15 17:38:11','监控设备6','file/anquanjiankongJiankonghuamian6.jpg,file/anquanjiankongJiankonghuamian7.jpg,file/anquanjiankongJiankonghuamian8.jpg','设备位置6','2025-03-16 01:38:11','','正常运行','事件记录6'),(7,'2025-03-15 17:38:11','监控设备7','file/anquanjiankongJiankonghuamian7.jpg,file/anquanjiankongJiankonghuamian8.jpg,file/anquanjiankongJiankonghuamian9.jpg','设备位置7','2025-03-16 01:38:11','','正常运行','事件记录7'),(8,'2025-03-15 17:38:11','监控设备8','file/anquanjiankongJiankonghuamian8.jpg,file/anquanjiankongJiankonghuamian9.jpg,file/anquanjiankongJiankonghuamian10.jpg','设备位置8','2025-03-16 01:38:11','','正常运行','事件记录8'),(9,'2025-03-15 17:38:11','监控设备9','file/anquanjiankongJiankonghuamian9.jpg,file/anquanjiankongJiankonghuamian10.jpg,file/anquanjiankongJiankonghuamian11.jpg','设备位置9','2025-03-16 01:38:11','','正常运行','事件记录9'),(10,'2025-03-15 17:38:11','监控设备10','file/anquanjiankongJiankonghuamian10.jpg,file/anquanjiankongJiankonghuamian11.jpg,file/anquanjiankongJiankonghuamian12.jpg','设备位置10','2025-03-16 01:38:11','','正常运行','事件记录10');
/*!40000 ALTER TABLE `anquanjiankong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_friend`
--

DROP TABLE IF EXISTS `chat_friend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat_friend` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户id',
  `fid` bigint(20) NOT NULL COMMENT '好友id',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `alias` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '别名',
  `type` int(11) DEFAULT '0' COMMENT '类型(0:好友申请，1:好友，2:消息)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='好友表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_friend`
--

LOCK TABLES `chat_friend` WRITE;
/*!40000 ALTER TABLE `chat_friend` DISABLE KEYS */;
INSERT INTO `chat_friend` VALUES (1,'2025-03-15 17:38:11',1,1,'名称1','file/chat_friendPicture1.jpg,file/chat_friendPicture2.jpg,file/chat_friendPicture3.jpg','角色1','表名1','别名1',1),(2,'2025-03-15 17:38:11',2,2,'名称2','file/chat_friendPicture2.jpg,file/chat_friendPicture3.jpg,file/chat_friendPicture4.jpg','角色2','表名2','别名2',2),(3,'2025-03-15 17:38:11',3,3,'名称3','file/chat_friendPicture3.jpg,file/chat_friendPicture4.jpg,file/chat_friendPicture5.jpg','角色3','表名3','别名3',3),(4,'2025-03-15 17:38:11',4,4,'名称4','file/chat_friendPicture4.jpg,file/chat_friendPicture5.jpg,file/chat_friendPicture6.jpg','角色4','表名4','别名4',4),(5,'2025-03-15 17:38:11',5,5,'名称5','file/chat_friendPicture5.jpg,file/chat_friendPicture6.jpg,file/chat_friendPicture7.jpg','角色5','表名5','别名5',5),(6,'2025-03-15 17:38:11',6,6,'名称6','file/chat_friendPicture6.jpg,file/chat_friendPicture7.jpg,file/chat_friendPicture8.jpg','角色6','表名6','别名6',6),(7,'2025-03-15 17:38:11',7,7,'名称7','file/chat_friendPicture7.jpg,file/chat_friendPicture8.jpg,file/chat_friendPicture9.jpg','角色7','表名7','别名7',7),(8,'2025-03-15 17:38:11',8,8,'名称8','file/chat_friendPicture8.jpg,file/chat_friendPicture9.jpg,file/chat_friendPicture10.jpg','角色8','表名8','别名8',8),(9,'2025-03-15 17:38:11',9,9,'名称9','file/chat_friendPicture9.jpg,file/chat_friendPicture10.jpg,file/chat_friendPicture11.jpg','角色9','表名9','别名9',9),(10,'2025-03-15 17:38:11',10,10,'名称10','file/chat_friendPicture10.jpg,file/chat_friendPicture11.jpg,file/chat_friendPicture12.jpg','角色10','表名10','别名10',10);
/*!40000 ALTER TABLE `chat_friend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_message`
--

DROP TABLE IF EXISTS `chat_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat_message` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户id',
  `fid` bigint(20) NOT NULL COMMENT '好友id',
  `content` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `format` int(11) DEFAULT NULL COMMENT '格式(1:文字，2:图片)',
  `is_read` int(11) DEFAULT '0' COMMENT '消息已读(0:未读，1:已读)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='消息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_message`
--

LOCK TABLES `chat_message` WRITE;
/*!40000 ALTER TABLE `chat_message` DISABLE KEYS */;
INSERT INTO `chat_message` VALUES (1,'2025-03-15 17:38:11',1,1,'内容1',1,1),(2,'2025-03-15 17:38:11',2,2,'内容2',2,2),(3,'2025-03-15 17:38:11',3,3,'内容3',3,3),(4,'2025-03-15 17:38:11',4,4,'内容4',4,4),(5,'2025-03-15 17:38:11',5,5,'内容5',5,5),(6,'2025-03-15 17:38:11',6,6,'内容6',6,6),(7,'2025-03-15 17:38:11',7,7,'内容7',7,7),(8,'2025-03-15 17:38:11',8,8,'内容8',8,8),(9,'2025-03-15 17:38:11',9,9,'内容9',9,9),(10,'2025-03-15 17:38:11',10,10,'内容10',10,10);
/*!40000 ALTER TABLE `chat_message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `value` longtext COLLATE utf8mb4_unicode_ci COMMENT '值',
  `url` longtext COLLATE utf8mb4_unicode_ci COMMENT '链接',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='轮播图';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'2025-03-15 17:38:12','swiper1','file/swiperPicture1.jpg',NULL),(2,'2025-03-15 17:38:12','swiper2','file/swiperPicture2.jpg',NULL),(3,'2025-03-15 17:38:12','swiper3','file/swiperPicture3.jpg',NULL);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussfuwujilu`
--

DROP TABLE IF EXISTS `discussfuwujilu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussfuwujilu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `score` double DEFAULT NULL COMMENT '评分',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='服务记录评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussfuwujilu`
--

LOCK TABLES `discussfuwujilu` WRITE;
/*!40000 ALTER TABLE `discussfuwujilu` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussfuwujilu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discusshuodongcanjia`
--

DROP TABLE IF EXISTS `discusshuodongcanjia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discusshuodongcanjia` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `score` double DEFAULT NULL COMMENT '评分',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='活动参加评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discusshuodongcanjia`
--

LOCK TABLES `discusshuodongcanjia` WRITE;
/*!40000 ALTER TABLE `discusshuodongcanjia` DISABLE KEYS */;
/*!40000 ALTER TABLE `discusshuodongcanjia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjiankangzhishiwenzhang`
--

DROP TABLE IF EXISTS `discussjiankangzhishiwenzhang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjiankangzhishiwenzhang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康知识文章评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjiankangzhishiwenzhang`
--

LOCK TABLES `discussjiankangzhishiwenzhang` WRITE;
/*!40000 ALTER TABLE `discussjiankangzhishiwenzhang` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussjiankangzhishiwenzhang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussyingyangpeican`
--

DROP TABLE IF EXISTS `discussyingyangpeican`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussyingyangpeican` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='营养配餐评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussyingyangpeican`
--

LOCK TABLES `discussyingyangpeican` WRITE;
/*!40000 ALTER TABLE `discussyingyangpeican` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussyingyangpeican` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exampaper`
--

DROP TABLE IF EXISTS `exampaper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `exampaper` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '试卷名称',
  `time` int(11) NOT NULL COMMENT '考试时长(分钟)',
  `status` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '启用' COMMENT '试卷状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='试卷管理';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exampaper`
--

LOCK TABLES `exampaper` WRITE;
/*!40000 ALTER TABLE `exampaper` DISABLE KEYS */;
INSERT INTO `exampaper` VALUES (1,'2025-03-15 17:38:12','试卷1',120,'1');
/*!40000 ALTER TABLE `exampaper` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `examquestion`
--

DROP TABLE IF EXISTS `examquestion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `examquestion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `paperid` bigint(20) NOT NULL COMMENT '试卷id（外键）',
  `papername` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '试卷名称',
  `questionname` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '试题名称',
  `options` longtext COLLATE utf8mb4_unicode_ci COMMENT '选项，json字符串',
  `score` bigint(20) DEFAULT '0' COMMENT '分值',
  `answer` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '正确答案',
  `analysis` longtext COLLATE utf8mb4_unicode_ci COMMENT '答案解析',
  `type` bigint(20) DEFAULT NULL COMMENT '试题类型',
  `sequence` bigint(20) DEFAULT NULL COMMENT '试题排序，值越大排越前面',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='试题管理';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examquestion`
--

LOCK TABLES `examquestion` WRITE;
/*!40000 ALTER TABLE `examquestion` DISABLE KEYS */;
INSERT INTO `examquestion` VALUES (1,'2025-03-15 17:38:12',1,'试卷1','1+1等于多少?','[{\"text\":\"2\",\"code\":\"A\"},{\"text\":\"11\",\"code\":\"B\"},{\"text\":\"十\",\"code\":\"C\"},{\"text\":\"王\",\"code\":\"D\"}]',20,'A','2',0,1),(2,'2025-03-15 17:38:12',1,'试卷1','2-1等于1，对吗?','[{\"text\":\"对\",\"code\":\"A\"},{\"text\":\"错\",\"code\":\"B\"}]',20,'A','2-1等于1',2,2),(3,'2025-03-15 17:38:12',1,'试卷1','下面哪些数是质数？。','[{\"text\":\"2\",\"code\":\"A\"},{\"text\":\"3\",\"code\":\"B\"},{\"text\":\"4\",\"code\":\"C\"},{\"text\":\"5\",\"code\":\"D\"}]',30,'A,B,D','2,3,5属于质数',1,3),(4,'2025-03-15 17:38:12',1,'试卷1','最小的自然是( )。','[]',30,'0','最小的自然数是0',3,4);
/*!40000 ALTER TABLE `examquestion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `examquestionbank`
--

DROP TABLE IF EXISTS `examquestionbank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `examquestionbank` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `questionname` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '试题名称',
  `options` longtext COLLATE utf8mb4_unicode_ci COMMENT '选项，json字符串',
  `score` bigint(20) DEFAULT '0' COMMENT '分值',
  `answer` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '正确答案',
  `analysis` longtext COLLATE utf8mb4_unicode_ci COMMENT '答案解析',
  `type` bigint(20) DEFAULT NULL COMMENT '试题类型',
  `sequence` bigint(20) DEFAULT NULL COMMENT '试题排序，值越大排越前面',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='试题库管理';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examquestionbank`
--

LOCK TABLES `examquestionbank` WRITE;
/*!40000 ALTER TABLE `examquestionbank` DISABLE KEYS */;
INSERT INTO `examquestionbank` VALUES (1,'2025-03-15 17:38:12','试题名称1','选项，json字符串1',1,'正确答案1','答案解析1',1,1),(2,'2025-03-15 17:38:12','试题名称2','选项，json字符串2',2,'正确答案2','答案解析2',2,2),(3,'2025-03-15 17:38:12','试题名称3','选项，json字符串3',3,'正确答案3','答案解析3',3,3),(4,'2025-03-15 17:38:12','试题名称4','选项，json字符串4',4,'正确答案4','答案解析4',4,4),(5,'2025-03-15 17:38:12','试题名称5','选项，json字符串5',5,'正确答案5','答案解析5',5,5),(6,'2025-03-15 17:38:12','试题名称6','选项，json字符串6',6,'正确答案6','答案解析6',6,6),(7,'2025-03-15 17:38:12','试题名称7','选项，json字符串7',7,'正确答案7','答案解析7',7,7),(8,'2025-03-15 17:38:12','试题名称8','选项，json字符串8',8,'正确答案8','答案解析8',8,8),(9,'2025-03-15 17:38:12','试题名称9','选项，json字符串9',9,'正确答案9','答案解析9',9,9),(10,'2025-03-15 17:38:12','试题名称10','选项，json字符串10',10,'正确答案10','答案解析10',10,10);
/*!40000 ALTER TABLE `examquestionbank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `examrecord`
--

DROP TABLE IF EXISTS `examrecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `examrecord` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `paperid` bigint(20) NOT NULL COMMENT '试卷id（外键）',
  `papername` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '试卷名称',
  `questionid` bigint(20) NOT NULL COMMENT '试题id（外键）',
  `questionname` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '试题名称',
  `type` bigint(20) DEFAULT NULL COMMENT '试题类型',
  `ismark` bigint(20) DEFAULT NULL COMMENT '是否批卷',
  `options` longtext COLLATE utf8mb4_unicode_ci COMMENT '选项，json字符串',
  `score` bigint(20) DEFAULT '0' COMMENT '分值',
  `answer` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '正确答案',
  `analysis` longtext COLLATE utf8mb4_unicode_ci COMMENT '答案解析',
  `myscore` bigint(20) DEFAULT '0' COMMENT '试题得分',
  `myanswer` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '考生答案',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='考试记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examrecord`
--

LOCK TABLES `examrecord` WRITE;
/*!40000 ALTER TABLE `examrecord` DISABLE KEYS */;
/*!40000 ALTER TABLE `examrecord` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fankuiyujianyi`
--

DROP TABLE IF EXISTS `fankuiyujianyi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fankuiyujianyi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fankuibiaoti` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '反馈标题',
  `fankuileixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '反馈类型',
  `fankuineirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '反馈内容',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `fankuishijian` datetime DEFAULT NULL COMMENT '反馈时间',
  `fankuizhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '反馈状态',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='反馈与建议';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fankuiyujianyi`
--

LOCK TABLES `fankuiyujianyi` WRITE;
/*!40000 ALTER TABLE `fankuiyujianyi` DISABLE KEYS */;
INSERT INTO `fankuiyujianyi` VALUES (1,'2025-03-15 17:38:11','反馈标题1','投诉','反馈内容1','老人1','老人姓名1','2025-03-16 01:38:11','已处理',''),(2,'2025-03-15 17:38:11','反馈标题2','投诉','反馈内容2','老人2','老人姓名2','2025-03-16 01:38:11','已处理',''),(3,'2025-03-15 17:38:11','反馈标题3','投诉','反馈内容3','老人3','老人姓名3','2025-03-16 01:38:11','已处理',''),(4,'2025-03-15 17:38:11','反馈标题4','投诉','反馈内容4','老人4','老人姓名4','2025-03-16 01:38:11','已处理',''),(5,'2025-03-15 17:38:11','反馈标题5','投诉','反馈内容5','老人5','老人姓名5','2025-03-16 01:38:11','已处理',''),(6,'2025-03-15 17:38:11','反馈标题6','投诉','反馈内容6','老人6','老人姓名6','2025-03-16 01:38:11','已处理',''),(7,'2025-03-15 17:38:11','反馈标题7','投诉','反馈内容7','老人7','老人姓名7','2025-03-16 01:38:11','已处理',''),(8,'2025-03-15 17:38:11','反馈标题8','投诉','反馈内容8','老人8','老人姓名8','2025-03-16 01:38:11','已处理',''),(9,'2025-03-15 17:38:11','反馈标题9','投诉','反馈内容9','老人9','老人姓名9','2025-03-16 01:38:11','已处理',''),(10,'2025-03-15 17:38:11','反馈标题10','投诉','反馈内容10','老人10','老人姓名10','2025-03-16 01:38:11','已处理','');
/*!40000 ALTER TABLE `fankuiyujianyi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feiyongleixing`
--

DROP TABLE IF EXISTS `feiyongleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feiyongleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `feiyongleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '费用类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='费用类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feiyongleixing`
--

LOCK TABLES `feiyongleixing` WRITE;
/*!40000 ALTER TABLE `feiyongleixing` DISABLE KEYS */;
INSERT INTO `feiyongleixing` VALUES (1,'2025-03-15 17:38:12','费用类型1'),(2,'2025-03-15 17:38:12','费用类型2'),(3,'2025-03-15 17:38:12','费用类型3'),(4,'2025-03-15 17:38:12','费用类型4'),(5,'2025-03-15 17:38:12','费用类型5'),(6,'2025-03-15 17:38:12','费用类型6'),(7,'2025-03-15 17:38:12','费用类型7'),(8,'2025-03-15 17:38:12','费用类型8'),(9,'2025-03-15 17:38:12','费用类型9'),(10,'2025-03-15 17:38:12','费用类型10');
/*!40000 ALTER TABLE `feiyongleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feiyongzhangdan`
--

DROP TABLE IF EXISTS `feiyongzhangdan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feiyongzhangdan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhangdanbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账单编号',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '家属',
  `zhangdanriqi` datetime DEFAULT NULL COMMENT '账单日期',
  `feiyongleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '费用类型',
  `feiyongmingxi` longtext COLLATE utf8mb4_unicode_ci COMMENT '费用明细',
  `zongjine` double DEFAULT NULL COMMENT '总金额',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhangdanbianhao` (`zhangdanbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='费用账单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feiyongzhangdan`
--

LOCK TABLES `feiyongzhangdan` WRITE;
/*!40000 ALTER TABLE `feiyongzhangdan` DISABLE KEYS */;
INSERT INTO `feiyongzhangdan` VALUES (1,'2025-03-15 17:38:12','1111111111','老人1','老人姓名1','家属1','2025-03-16 01:38:12','费用类型1','费用明细1',1,'未支付'),(2,'2025-03-15 17:38:12','2222222222','老人2','老人姓名2','家属2','2025-03-16 01:38:12','费用类型2','费用明细2',2,'未支付'),(3,'2025-03-15 17:38:12','3333333333','老人3','老人姓名3','家属3','2025-03-16 01:38:12','费用类型3','费用明细3',3,'未支付'),(4,'2025-03-15 17:38:12','4444444444','老人4','老人姓名4','家属4','2025-03-16 01:38:12','费用类型4','费用明细4',4,'未支付'),(5,'2025-03-15 17:38:12','5555555555','老人5','老人姓名5','家属5','2025-03-16 01:38:12','费用类型5','费用明细5',5,'未支付'),(6,'2025-03-15 17:38:12','6666666666','老人6','老人姓名6','家属6','2025-03-16 01:38:12','费用类型6','费用明细6',6,'未支付'),(7,'2025-03-15 17:38:12','7777777777','老人7','老人姓名7','家属7','2025-03-16 01:38:12','费用类型7','费用明细7',7,'未支付'),(8,'2025-03-15 17:38:12','8888888888','老人8','老人姓名8','家属8','2025-03-16 01:38:12','费用类型8','费用明细8',8,'未支付'),(9,'2025-03-15 17:38:12','9999999999','老人9','老人姓名9','家属9','2025-03-16 01:38:12','费用类型9','费用明细9',9,'未支付'),(10,'2025-03-15 17:38:12','11111111110','老人10','老人姓名10','家属10','2025-03-16 01:38:12','费用类型10','费用明细10',10,'未支付');
/*!40000 ALTER TABLE `feiyongzhangdan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum`
--

DROP TABLE IF EXISTS `forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `isdone` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '状态',
  `is_top` int(11) DEFAULT '0' COMMENT '是否置顶',
  `top_time` datetime DEFAULT NULL COMMENT '置顶时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='论坛交流';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum`
--

LOCK TABLES `forum` WRITE;
/*!40000 ALTER TABLE `forum` DISABLE KEYS */;
INSERT INTO `forum` VALUES (1,'2025-03-15 17:38:11','帖子标题1','帖子内容1',0,1,'用户名1','file/forumAvatarurl1.jpg,file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg','开放',0,'2025-03-16 01:38:11'),(2,'2025-03-15 17:38:11','帖子标题2','帖子内容2',0,2,'用户名2','file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg','开放',0,'2025-03-16 01:38:11'),(3,'2025-03-15 17:38:11','帖子标题3','帖子内容3',0,3,'用户名3','file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg','开放',0,'2025-03-16 01:38:11'),(4,'2025-03-15 17:38:11','帖子标题4','帖子内容4',0,4,'用户名4','file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg','开放',0,'2025-03-16 01:38:11'),(5,'2025-03-15 17:38:11','帖子标题5','帖子内容5',0,5,'用户名5','file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg','开放',0,'2025-03-16 01:38:11'),(6,'2025-03-15 17:38:11','帖子标题6','帖子内容6',0,6,'用户名6','file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg,file/forumAvatarurl8.jpg','开放',0,'2025-03-16 01:38:11'),(7,'2025-03-15 17:38:11','帖子标题7','帖子内容7',0,7,'用户名7','file/forumAvatarurl7.jpg,file/forumAvatarurl8.jpg,file/forumAvatarurl9.jpg','开放',0,'2025-03-16 01:38:11'),(8,'2025-03-15 17:38:11','帖子标题8','帖子内容8',0,8,'用户名8','file/forumAvatarurl8.jpg,file/forumAvatarurl9.jpg,file/forumAvatarurl10.jpg','开放',0,'2025-03-16 01:38:11'),(9,'2025-03-15 17:38:11','帖子标题9','帖子内容9',0,9,'用户名9','file/forumAvatarurl9.jpg,file/forumAvatarurl10.jpg,file/forumAvatarurl11.jpg','开放',0,'2025-03-16 01:38:11'),(10,'2025-03-15 17:38:11','帖子标题10','帖子内容10',0,10,'用户名10','file/forumAvatarurl10.jpg,file/forumAvatarurl11.jpg,file/forumAvatarurl12.jpg','开放',0,'2025-03-16 01:38:11');
/*!40000 ALTER TABLE `forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fuwudingdan`
--

DROP TABLE IF EXISTS `fuwudingdan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fuwudingdan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fuwumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '服务名称',
  `fuwutupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '服务图片',
  `fuwuleixing` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '服务类型',
  `fuwufanwei` longtext COLLATE utf8mb4_unicode_ci COMMENT '服务范围',
  `fuwujiage` double DEFAULT NULL COMMENT '服务价格',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '家属',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  `gonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工号',
  `gongzuorenyuan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作人员',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='服务订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuwudingdan`
--

LOCK TABLES `fuwudingdan` WRITE;
/*!40000 ALTER TABLE `fuwudingdan` DISABLE KEYS */;
INSERT INTO `fuwudingdan` VALUES (1,'2025-03-15 17:38:12','服务名称1','file/fuwudingdanFuwutupian1.jpg,file/fuwudingdanFuwutupian2.jpg,file/fuwudingdanFuwutupian3.jpg','服务类型1','服务范围1',1,'老人1','老人姓名1','家属1','2025-03-16 01:38:12','工号1','工作人员1'),(2,'2025-03-15 17:38:12','服务名称2','file/fuwudingdanFuwutupian2.jpg,file/fuwudingdanFuwutupian3.jpg,file/fuwudingdanFuwutupian4.jpg','服务类型2','服务范围2',2,'老人2','老人姓名2','家属2','2025-03-16 01:38:12','工号2','工作人员2'),(3,'2025-03-15 17:38:12','服务名称3','file/fuwudingdanFuwutupian3.jpg,file/fuwudingdanFuwutupian4.jpg,file/fuwudingdanFuwutupian5.jpg','服务类型3','服务范围3',3,'老人3','老人姓名3','家属3','2025-03-16 01:38:12','工号3','工作人员3'),(4,'2025-03-15 17:38:12','服务名称4','file/fuwudingdanFuwutupian4.jpg,file/fuwudingdanFuwutupian5.jpg,file/fuwudingdanFuwutupian6.jpg','服务类型4','服务范围4',4,'老人4','老人姓名4','家属4','2025-03-16 01:38:12','工号4','工作人员4'),(5,'2025-03-15 17:38:12','服务名称5','file/fuwudingdanFuwutupian5.jpg,file/fuwudingdanFuwutupian6.jpg,file/fuwudingdanFuwutupian7.jpg','服务类型5','服务范围5',5,'老人5','老人姓名5','家属5','2025-03-16 01:38:12','工号5','工作人员5'),(6,'2025-03-15 17:38:12','服务名称6','file/fuwudingdanFuwutupian6.jpg,file/fuwudingdanFuwutupian7.jpg,file/fuwudingdanFuwutupian8.jpg','服务类型6','服务范围6',6,'老人6','老人姓名6','家属6','2025-03-16 01:38:12','工号6','工作人员6'),(7,'2025-03-15 17:38:12','服务名称7','file/fuwudingdanFuwutupian7.jpg,file/fuwudingdanFuwutupian8.jpg,file/fuwudingdanFuwutupian9.jpg','服务类型7','服务范围7',7,'老人7','老人姓名7','家属7','2025-03-16 01:38:12','工号7','工作人员7'),(8,'2025-03-15 17:38:12','服务名称8','file/fuwudingdanFuwutupian8.jpg,file/fuwudingdanFuwutupian9.jpg,file/fuwudingdanFuwutupian10.jpg','服务类型8','服务范围8',8,'老人8','老人姓名8','家属8','2025-03-16 01:38:12','工号8','工作人员8'),(9,'2025-03-15 17:38:12','服务名称9','file/fuwudingdanFuwutupian9.jpg,file/fuwudingdanFuwutupian10.jpg,file/fuwudingdanFuwutupian11.jpg','服务类型9','服务范围9',9,'老人9','老人姓名9','家属9','2025-03-16 01:38:12','工号9','工作人员9'),(10,'2025-03-15 17:38:12','服务名称10','file/fuwudingdanFuwutupian10.jpg,file/fuwudingdanFuwutupian11.jpg,file/fuwudingdanFuwutupian12.jpg','服务类型10','服务范围10',10,'老人10','老人姓名10','家属10','2025-03-16 01:38:12','工号10','工作人员10');
/*!40000 ALTER TABLE `fuwudingdan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fuwujilu`
--

DROP TABLE IF EXISTS `fuwujilu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fuwujilu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fuwumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '服务名称',
  `fuwutupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '服务图片',
  `fuwuleixing` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '服务类型',
  `gonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工号',
  `gongzuorenyuan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作人员',
  `fuwufanwei` longtext COLLATE utf8mb4_unicode_ci COMMENT '服务范围',
  `fuwujiage` double DEFAULT NULL COMMENT '服务价格',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '家属',
  `discuss_number` int(11) DEFAULT NULL COMMENT '评论数',
  `fuwuneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '服务内容',
  `fuwuxiaoguo` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '服务效果',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='服务记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuwujilu`
--

LOCK TABLES `fuwujilu` WRITE;
/*!40000 ALTER TABLE `fuwujilu` DISABLE KEYS */;
INSERT INTO `fuwujilu` VALUES (1,'2025-03-15 17:38:12','服务名称1','file/fuwujiluFuwutupian1.jpg,file/fuwujiluFuwutupian2.jpg,file/fuwujiluFuwutupian3.jpg','服务类型1','工号1','工作人员1','服务范围1',1,'老人1','老人姓名1','家属1',1,'服务内容1','服务效果1'),(2,'2025-03-15 17:38:12','服务名称2','file/fuwujiluFuwutupian2.jpg,file/fuwujiluFuwutupian3.jpg,file/fuwujiluFuwutupian4.jpg','服务类型2','工号2','工作人员2','服务范围2',2,'老人2','老人姓名2','家属2',2,'服务内容2','服务效果2'),(3,'2025-03-15 17:38:12','服务名称3','file/fuwujiluFuwutupian3.jpg,file/fuwujiluFuwutupian4.jpg,file/fuwujiluFuwutupian5.jpg','服务类型3','工号3','工作人员3','服务范围3',3,'老人3','老人姓名3','家属3',3,'服务内容3','服务效果3'),(4,'2025-03-15 17:38:12','服务名称4','file/fuwujiluFuwutupian4.jpg,file/fuwujiluFuwutupian5.jpg,file/fuwujiluFuwutupian6.jpg','服务类型4','工号4','工作人员4','服务范围4',4,'老人4','老人姓名4','家属4',4,'服务内容4','服务效果4'),(5,'2025-03-15 17:38:12','服务名称5','file/fuwujiluFuwutupian5.jpg,file/fuwujiluFuwutupian6.jpg,file/fuwujiluFuwutupian7.jpg','服务类型5','工号5','工作人员5','服务范围5',5,'老人5','老人姓名5','家属5',5,'服务内容5','服务效果5'),(6,'2025-03-15 17:38:12','服务名称6','file/fuwujiluFuwutupian6.jpg,file/fuwujiluFuwutupian7.jpg,file/fuwujiluFuwutupian8.jpg','服务类型6','工号6','工作人员6','服务范围6',6,'老人6','老人姓名6','家属6',6,'服务内容6','服务效果6'),(7,'2025-03-15 17:38:12','服务名称7','file/fuwujiluFuwutupian7.jpg,file/fuwujiluFuwutupian8.jpg,file/fuwujiluFuwutupian9.jpg','服务类型7','工号7','工作人员7','服务范围7',7,'老人7','老人姓名7','家属7',7,'服务内容7','服务效果7'),(8,'2025-03-15 17:38:12','服务名称8','file/fuwujiluFuwutupian8.jpg,file/fuwujiluFuwutupian9.jpg,file/fuwujiluFuwutupian10.jpg','服务类型8','工号8','工作人员8','服务范围8',8,'老人8','老人姓名8','家属8',8,'服务内容8','服务效果8'),(9,'2025-03-15 17:38:12','服务名称9','file/fuwujiluFuwutupian9.jpg,file/fuwujiluFuwutupian10.jpg,file/fuwujiluFuwutupian11.jpg','服务类型9','工号9','工作人员9','服务范围9',9,'老人9','老人姓名9','家属9',9,'服务内容9','服务效果9'),(10,'2025-03-15 17:38:12','服务名称10','file/fuwujiluFuwutupian10.jpg,file/fuwujiluFuwutupian11.jpg,file/fuwujiluFuwutupian12.jpg','服务类型10','工号10','工作人员10','服务范围10',10,'老人10','老人姓名10','家属10',10,'服务内容10','服务效果10');
/*!40000 ALTER TABLE `fuwujilu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fuwuleixing`
--

DROP TABLE IF EXISTS `fuwuleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fuwuleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fuwuleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '服务类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='服务类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuwuleixing`
--

LOCK TABLES `fuwuleixing` WRITE;
/*!40000 ALTER TABLE `fuwuleixing` DISABLE KEYS */;
INSERT INTO `fuwuleixing` VALUES (1,'2025-03-15 17:38:10','服务类型1'),(2,'2025-03-15 17:38:10','服务类型2'),(3,'2025-03-15 17:38:10','服务类型3'),(4,'2025-03-15 17:38:10','服务类型4'),(5,'2025-03-15 17:38:10','服务类型5'),(6,'2025-03-15 17:38:10','服务类型6'),(7,'2025-03-15 17:38:10','服务类型7'),(8,'2025-03-15 17:38:10','服务类型8'),(9,'2025-03-15 17:38:10','服务类型9'),(10,'2025-03-15 17:38:10','服务类型10');
/*!40000 ALTER TABLE `fuwuleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fuwuxinxi`
--

DROP TABLE IF EXISTS `fuwuxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fuwuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fuwumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '服务名称',
  `fuwutupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '服务图片',
  `fuwuleixing` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '服务类型',
  `fuwufanwei` longtext COLLATE utf8mb4_unicode_ci COMMENT '服务范围',
  `fuwuxiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '服务详情',
  `fuwujiage` double DEFAULT NULL COMMENT '服务价格',
  `storeup_number` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='服务信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuwuxinxi`
--

LOCK TABLES `fuwuxinxi` WRITE;
/*!40000 ALTER TABLE `fuwuxinxi` DISABLE KEYS */;
INSERT INTO `fuwuxinxi` VALUES (1,'2025-03-15 17:38:11','服务名称1','file/fuwuxinxiFuwutupian1.jpg,file/fuwuxinxiFuwutupian2.jpg,file/fuwuxinxiFuwutupian3.jpg','服务类型1','服务范围1','服务详情1',1,1),(2,'2025-03-15 17:38:11','服务名称2','file/fuwuxinxiFuwutupian2.jpg,file/fuwuxinxiFuwutupian3.jpg,file/fuwuxinxiFuwutupian4.jpg','服务类型2','服务范围2','服务详情2',2,2),(3,'2025-03-15 17:38:11','服务名称3','file/fuwuxinxiFuwutupian3.jpg,file/fuwuxinxiFuwutupian4.jpg,file/fuwuxinxiFuwutupian5.jpg','服务类型3','服务范围3','服务详情3',3,3),(4,'2025-03-15 17:38:11','服务名称4','file/fuwuxinxiFuwutupian4.jpg,file/fuwuxinxiFuwutupian5.jpg,file/fuwuxinxiFuwutupian6.jpg','服务类型4','服务范围4','服务详情4',4,4),(5,'2025-03-15 17:38:11','服务名称5','file/fuwuxinxiFuwutupian5.jpg,file/fuwuxinxiFuwutupian6.jpg,file/fuwuxinxiFuwutupian7.jpg','服务类型5','服务范围5','服务详情5',5,5),(6,'2025-03-15 17:38:11','服务名称6','file/fuwuxinxiFuwutupian6.jpg,file/fuwuxinxiFuwutupian7.jpg,file/fuwuxinxiFuwutupian8.jpg','服务类型6','服务范围6','服务详情6',6,6),(7,'2025-03-15 17:38:11','服务名称7','file/fuwuxinxiFuwutupian7.jpg,file/fuwuxinxiFuwutupian8.jpg,file/fuwuxinxiFuwutupian9.jpg','服务类型7','服务范围7','服务详情7',7,7),(8,'2025-03-15 17:38:11','服务名称8','file/fuwuxinxiFuwutupian8.jpg,file/fuwuxinxiFuwutupian9.jpg,file/fuwuxinxiFuwutupian10.jpg','服务类型8','服务范围8','服务详情8',8,8),(9,'2025-03-15 17:38:11','服务名称9','file/fuwuxinxiFuwutupian9.jpg,file/fuwuxinxiFuwutupian10.jpg,file/fuwuxinxiFuwutupian11.jpg','服务类型9','服务范围9','服务详情9',9,9),(10,'2025-03-15 17:38:11','服务名称10','file/fuwuxinxiFuwutupian10.jpg,file/fuwuxinxiFuwutupian11.jpg,file/fuwuxinxiFuwutupian12.jpg','服务类型10','服务范围10','服务详情10',10,10);
/*!40000 ALTER TABLE `fuwuxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fuwuyuyue`
--

DROP TABLE IF EXISTS `fuwuyuyue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fuwuyuyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fuwumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '服务名称',
  `fuwutupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '服务图片',
  `fuwuleixing` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '服务类型',
  `fuwufanwei` longtext COLLATE utf8mb4_unicode_ci COMMENT '服务范围',
  `fuwujiage` double DEFAULT NULL COMMENT '服务价格',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '家属',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='服务预约';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuwuyuyue`
--

LOCK TABLES `fuwuyuyue` WRITE;
/*!40000 ALTER TABLE `fuwuyuyue` DISABLE KEYS */;
INSERT INTO `fuwuyuyue` VALUES (1,'2025-03-15 17:38:11','服务名称1','file/fuwuyuyueFuwutupian1.jpg,file/fuwuyuyueFuwutupian2.jpg,file/fuwuyuyueFuwutupian3.jpg','服务类型1','服务范围1',1,'老人1','老人姓名1','家属1','2025-03-16 01:38:11'),(2,'2025-03-15 17:38:11','服务名称2','file/fuwuyuyueFuwutupian2.jpg,file/fuwuyuyueFuwutupian3.jpg,file/fuwuyuyueFuwutupian4.jpg','服务类型2','服务范围2',2,'老人2','老人姓名2','家属2','2025-03-16 01:38:11'),(3,'2025-03-15 17:38:11','服务名称3','file/fuwuyuyueFuwutupian3.jpg,file/fuwuyuyueFuwutupian4.jpg,file/fuwuyuyueFuwutupian5.jpg','服务类型3','服务范围3',3,'老人3','老人姓名3','家属3','2025-03-16 01:38:11'),(4,'2025-03-15 17:38:11','服务名称4','file/fuwuyuyueFuwutupian4.jpg,file/fuwuyuyueFuwutupian5.jpg,file/fuwuyuyueFuwutupian6.jpg','服务类型4','服务范围4',4,'老人4','老人姓名4','家属4','2025-03-16 01:38:11'),(5,'2025-03-15 17:38:11','服务名称5','file/fuwuyuyueFuwutupian5.jpg,file/fuwuyuyueFuwutupian6.jpg,file/fuwuyuyueFuwutupian7.jpg','服务类型5','服务范围5',5,'老人5','老人姓名5','家属5','2025-03-16 01:38:11'),(6,'2025-03-15 17:38:11','服务名称6','file/fuwuyuyueFuwutupian6.jpg,file/fuwuyuyueFuwutupian7.jpg,file/fuwuyuyueFuwutupian8.jpg','服务类型6','服务范围6',6,'老人6','老人姓名6','家属6','2025-03-16 01:38:11'),(7,'2025-03-15 17:38:11','服务名称7','file/fuwuyuyueFuwutupian7.jpg,file/fuwuyuyueFuwutupian8.jpg,file/fuwuyuyueFuwutupian9.jpg','服务类型7','服务范围7',7,'老人7','老人姓名7','家属7','2025-03-16 01:38:11'),(8,'2025-03-15 17:38:11','服务名称8','file/fuwuyuyueFuwutupian8.jpg,file/fuwuyuyueFuwutupian9.jpg,file/fuwuyuyueFuwutupian10.jpg','服务类型8','服务范围8',8,'老人8','老人姓名8','家属8','2025-03-16 01:38:11'),(9,'2025-03-15 17:38:11','服务名称9','file/fuwuyuyueFuwutupian9.jpg,file/fuwuyuyueFuwutupian10.jpg,file/fuwuyuyueFuwutupian11.jpg','服务类型9','服务范围9',9,'老人9','老人姓名9','家属9','2025-03-16 01:38:11'),(10,'2025-03-15 17:38:11','服务名称10','file/fuwuyuyueFuwutupian10.jpg,file/fuwuyuyueFuwutupian11.jpg,file/fuwuyuyueFuwutupian12.jpg','服务类型10','服务范围10',10,'老人10','老人姓名10','家属10','2025-03-16 01:38:11');
/*!40000 ALTER TABLE `fuwuyuyue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gongzuorenyuan`
--

DROP TABLE IF EXISTS `gongzuorenyuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gongzuorenyuan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gonghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '工号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `gongzuorenyuan` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '工作人员',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  PRIMARY KEY (`id`),
  UNIQUE KEY `gonghao` (`gonghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1742060544283 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='工作人员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gongzuorenyuan`
--

LOCK TABLES `gongzuorenyuan` WRITE;
/*!40000 ALTER TABLE `gongzuorenyuan` DISABLE KEYS */;
INSERT INTO `gongzuorenyuan` VALUES (91,'2025-03-15 17:38:10','工号1','123456','工作人员1','男','file/gongzuorenyuanTouxiang1.jpg',1),(92,'2025-03-15 17:38:10','工号2','123456','工作人员2','男','file/gongzuorenyuanTouxiang2.jpg',2),(93,'2025-03-15 17:38:10','工号3','123456','工作人员3','男','file/gongzuorenyuanTouxiang3.jpg',3),(94,'2025-03-15 17:38:10','工号4','123456','工作人员4','男','file/gongzuorenyuanTouxiang4.jpg',4),(95,'2025-03-15 17:38:10','工号5','123456','工作人员5','男','file/gongzuorenyuanTouxiang5.jpg',5),(96,'2025-03-15 17:38:10','工号6','123456','工作人员6','男','file/gongzuorenyuanTouxiang6.jpg',6),(97,'2025-03-15 17:38:10','工号7','123456','工作人员7','男','file/gongzuorenyuanTouxiang7.jpg',7),(98,'2025-03-15 17:38:10','工号8','123456','工作人员8','男','file/gongzuorenyuanTouxiang8.jpg',8),(99,'2025-03-15 17:38:10','工号9','123456','工作人员9','男','file/gongzuorenyuanTouxiang9.jpg',9),(100,'2025-03-15 17:38:10','工号10','123456','工作人员10','男','file/gongzuorenyuanTouxiang10.jpg',10),(1742060544282,'2025-03-15 17:42:24','3','3','王强','男','file/1742060542939.jpeg',35);
/*!40000 ALTER TABLE `gongzuorenyuan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `huodongcanjia`
--

DROP TABLE IF EXISTS `huodongcanjia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `huodongcanjia` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '活动名称',
  `huodongtupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '活动图片',
  `kaishishijian` datetime DEFAULT NULL COMMENT '开始时间',
  `jieshushijian` datetime DEFAULT NULL COMMENT '结束时间',
  `huodongdidian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动地点',
  `huodongneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '活动内容',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `discuss_number` int(11) DEFAULT '0' COMMENT '评论数',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='活动参加';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `huodongcanjia`
--

LOCK TABLES `huodongcanjia` WRITE;
/*!40000 ALTER TABLE `huodongcanjia` DISABLE KEYS */;
INSERT INTO `huodongcanjia` VALUES (1,'2025-03-15 17:38:11','活动名称1','file/huodongcanjiaHuodongtupian1.jpg,file/huodongcanjiaHuodongtupian2.jpg,file/huodongcanjiaHuodongtupian3.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点1','活动内容1','2025-03-16 01:38:11','老人1','老人姓名1',1,1,1),(2,'2025-03-15 17:38:11','活动名称2','file/huodongcanjiaHuodongtupian2.jpg,file/huodongcanjiaHuodongtupian3.jpg,file/huodongcanjiaHuodongtupian4.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点2','活动内容2','2025-03-16 01:38:11','老人2','老人姓名2',2,2,2),(3,'2025-03-15 17:38:11','活动名称3','file/huodongcanjiaHuodongtupian3.jpg,file/huodongcanjiaHuodongtupian4.jpg,file/huodongcanjiaHuodongtupian5.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点3','活动内容3','2025-03-16 01:38:11','老人3','老人姓名3',3,3,3),(4,'2025-03-15 17:38:11','活动名称4','file/huodongcanjiaHuodongtupian4.jpg,file/huodongcanjiaHuodongtupian5.jpg,file/huodongcanjiaHuodongtupian6.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点4','活动内容4','2025-03-16 01:38:11','老人4','老人姓名4',4,4,4),(5,'2025-03-15 17:38:11','活动名称5','file/huodongcanjiaHuodongtupian5.jpg,file/huodongcanjiaHuodongtupian6.jpg,file/huodongcanjiaHuodongtupian7.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点5','活动内容5','2025-03-16 01:38:11','老人5','老人姓名5',5,5,5),(6,'2025-03-15 17:38:11','活动名称6','file/huodongcanjiaHuodongtupian6.jpg,file/huodongcanjiaHuodongtupian7.jpg,file/huodongcanjiaHuodongtupian8.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点6','活动内容6','2025-03-16 01:38:11','老人6','老人姓名6',6,6,6),(7,'2025-03-15 17:38:11','活动名称7','file/huodongcanjiaHuodongtupian7.jpg,file/huodongcanjiaHuodongtupian8.jpg,file/huodongcanjiaHuodongtupian9.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点7','活动内容7','2025-03-16 01:38:11','老人7','老人姓名7',7,7,7),(8,'2025-03-15 17:38:11','活动名称8','file/huodongcanjiaHuodongtupian8.jpg,file/huodongcanjiaHuodongtupian9.jpg,file/huodongcanjiaHuodongtupian10.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点8','活动内容8','2025-03-16 01:38:11','老人8','老人姓名8',8,8,8),(9,'2025-03-15 17:38:11','活动名称9','file/huodongcanjiaHuodongtupian9.jpg,file/huodongcanjiaHuodongtupian10.jpg,file/huodongcanjiaHuodongtupian11.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点9','活动内容9','2025-03-16 01:38:11','老人9','老人姓名9',9,9,9),(10,'2025-03-15 17:38:11','活动名称10','file/huodongcanjiaHuodongtupian10.jpg,file/huodongcanjiaHuodongtupian11.jpg,file/huodongcanjiaHuodongtupian12.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点10','活动内容10','2025-03-16 01:38:11','老人10','老人姓名10',10,10,10);
/*!40000 ALTER TABLE `huodongcanjia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `huodongleixing`
--

DROP TABLE IF EXISTS `huodongleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `huodongleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='活动类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `huodongleixing`
--

LOCK TABLES `huodongleixing` WRITE;
/*!40000 ALTER TABLE `huodongleixing` DISABLE KEYS */;
INSERT INTO `huodongleixing` VALUES (1,'2025-03-15 17:38:11','活动类型1'),(2,'2025-03-15 17:38:11','活动类型2'),(3,'2025-03-15 17:38:11','活动类型3'),(4,'2025-03-15 17:38:11','活动类型4'),(5,'2025-03-15 17:38:11','活动类型5'),(6,'2025-03-15 17:38:11','活动类型6'),(7,'2025-03-15 17:38:11','活动类型7'),(8,'2025-03-15 17:38:11','活动类型8'),(9,'2025-03-15 17:38:11','活动类型9'),(10,'2025-03-15 17:38:11','活动类型10');
/*!40000 ALTER TABLE `huodongleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangdangan`
--

DROP TABLE IF EXISTS `jiankangdangan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangdangan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '家属',
  `danganleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '档案类型',
  `danganwenjian` longtext COLLATE utf8mb4_unicode_ci COMMENT '档案文件',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康档案';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangdangan`
--

LOCK TABLES `jiankangdangan` WRITE;
/*!40000 ALTER TABLE `jiankangdangan` DISABLE KEYS */;
INSERT INTO `jiankangdangan` VALUES (1,'2025-03-15 17:38:11','老人1','老人姓名1','家属1','体检报告',''),(2,'2025-03-15 17:38:11','老人2','老人姓名2','家属2','体检报告',''),(3,'2025-03-15 17:38:11','老人3','老人姓名3','家属3','体检报告',''),(4,'2025-03-15 17:38:11','老人4','老人姓名4','家属4','体检报告',''),(5,'2025-03-15 17:38:11','老人5','老人姓名5','家属5','体检报告',''),(6,'2025-03-15 17:38:11','老人6','老人姓名6','家属6','体检报告',''),(7,'2025-03-15 17:38:11','老人7','老人姓名7','家属7','体检报告',''),(8,'2025-03-15 17:38:11','老人8','老人姓名8','家属8','体检报告',''),(9,'2025-03-15 17:38:11','老人9','老人姓名9','家属9','体检报告',''),(10,'2025-03-15 17:38:11','老人10','老人姓名10','家属10','体检报告','');
/*!40000 ALTER TABLE `jiankangdangan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangkecheng`
--

DROP TABLE IF EXISTS `jiankangkecheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangkecheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kechengmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '课程名称',
  `kechengfengmian` longtext COLLATE utf8mb4_unicode_ci COMMENT '课程封面',
  `kechengneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '课程内容',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `zhangjie` longtext COLLATE utf8mb4_unicode_ci COMMENT '章节',
  `shipin` longtext COLLATE utf8mb4_unicode_ci COMMENT '视频',
  `storeup_number` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康课程';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangkecheng`
--

LOCK TABLES `jiankangkecheng` WRITE;
/*!40000 ALTER TABLE `jiankangkecheng` DISABLE KEYS */;
INSERT INTO `jiankangkecheng` VALUES (1,'2025-03-15 17:38:12','课程名称1','file/jiankangkechengKechengfengmian1.jpg,file/jiankangkechengKechengfengmian2.jpg,file/jiankangkechengKechengfengmian3.jpg','课程内容1','2025-03-16 01:38:12','章节1','',1),(2,'2025-03-15 17:38:12','课程名称2','file/jiankangkechengKechengfengmian2.jpg,file/jiankangkechengKechengfengmian3.jpg,file/jiankangkechengKechengfengmian4.jpg','课程内容2','2025-03-16 01:38:12','章节2','',2),(3,'2025-03-15 17:38:12','课程名称3','file/jiankangkechengKechengfengmian3.jpg,file/jiankangkechengKechengfengmian4.jpg,file/jiankangkechengKechengfengmian5.jpg','课程内容3','2025-03-16 01:38:12','章节3','',3),(4,'2025-03-15 17:38:12','课程名称4','file/jiankangkechengKechengfengmian4.jpg,file/jiankangkechengKechengfengmian5.jpg,file/jiankangkechengKechengfengmian6.jpg','课程内容4','2025-03-16 01:38:12','章节4','',4),(5,'2025-03-15 17:38:12','课程名称5','file/jiankangkechengKechengfengmian5.jpg,file/jiankangkechengKechengfengmian6.jpg,file/jiankangkechengKechengfengmian7.jpg','课程内容5','2025-03-16 01:38:12','章节5','',5),(6,'2025-03-15 17:38:12','课程名称6','file/jiankangkechengKechengfengmian6.jpg,file/jiankangkechengKechengfengmian7.jpg,file/jiankangkechengKechengfengmian8.jpg','课程内容6','2025-03-16 01:38:12','章节6','',6),(7,'2025-03-15 17:38:12','课程名称7','file/jiankangkechengKechengfengmian7.jpg,file/jiankangkechengKechengfengmian8.jpg,file/jiankangkechengKechengfengmian9.jpg','课程内容7','2025-03-16 01:38:12','章节7','',7),(8,'2025-03-15 17:38:12','课程名称8','file/jiankangkechengKechengfengmian8.jpg,file/jiankangkechengKechengfengmian9.jpg,file/jiankangkechengKechengfengmian10.jpg','课程内容8','2025-03-16 01:38:12','章节8','',8),(9,'2025-03-15 17:38:12','课程名称9','file/jiankangkechengKechengfengmian9.jpg,file/jiankangkechengKechengfengmian10.jpg,file/jiankangkechengKechengfengmian11.jpg','课程内容9','2025-03-16 01:38:12','章节9','',9),(10,'2025-03-15 17:38:12','课程名称10','file/jiankangkechengKechengfengmian10.jpg,file/jiankangkechengKechengfengmian11.jpg,file/jiankangkechengKechengfengmian12.jpg','课程内容10','2025-03-16 01:38:12','章节10','',10);
/*!40000 ALTER TABLE `jiankangkecheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangshuju`
--

DROP TABLE IF EXISTS `jiankangshuju`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangshuju` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '家属',
  `shengao` double DEFAULT NULL COMMENT '身高',
  `tizhong` double DEFAULT NULL COMMENT '体重',
  `xueya` double DEFAULT NULL COMMENT '血压',
  `xuetang` double DEFAULT NULL COMMENT '血糖',
  `xinlv` double DEFAULT NULL COMMENT '心率',
  `pifuzhuangkuang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '皮肤状况',
  `jingshenzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '精神状态',
  `dengjishijian` datetime DEFAULT NULL COMMENT '登记时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康数据';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangshuju`
--

LOCK TABLES `jiankangshuju` WRITE;
/*!40000 ALTER TABLE `jiankangshuju` DISABLE KEYS */;
INSERT INTO `jiankangshuju` VALUES (1,'2025-03-15 17:38:11','老人1','老人姓名1','家属1',1,1,1,1,1,'皮肤状况1','精神状态1','2025-03-16 01:38:11'),(2,'2025-03-15 17:38:11','老人2','老人姓名2','家属2',2,2,2,2,2,'皮肤状况2','精神状态2','2025-03-16 01:38:11'),(3,'2025-03-15 17:38:11','老人3','老人姓名3','家属3',3,3,3,3,3,'皮肤状况3','精神状态3','2025-03-16 01:38:11'),(4,'2025-03-15 17:38:11','老人4','老人姓名4','家属4',4,4,4,4,4,'皮肤状况4','精神状态4','2025-03-16 01:38:11'),(5,'2025-03-15 17:38:11','老人5','老人姓名5','家属5',5,5,5,5,5,'皮肤状况5','精神状态5','2025-03-16 01:38:11'),(6,'2025-03-15 17:38:11','老人6','老人姓名6','家属6',6,6,6,6,6,'皮肤状况6','精神状态6','2025-03-16 01:38:11'),(7,'2025-03-15 17:38:11','老人7','老人姓名7','家属7',7,7,7,7,7,'皮肤状况7','精神状态7','2025-03-16 01:38:11'),(8,'2025-03-15 17:38:11','老人8','老人姓名8','家属8',8,8,8,8,8,'皮肤状况8','精神状态8','2025-03-16 01:38:11'),(9,'2025-03-15 17:38:11','老人9','老人姓名9','家属9',9,9,9,9,9,'皮肤状况9','精神状态9','2025-03-16 01:38:11'),(10,'2025-03-15 17:38:11','老人10','老人姓名10','家属10',10,10,10,10,10,'皮肤状况10','精神状态10','2025-03-16 01:38:11');
/*!40000 ALTER TABLE `jiankangshuju` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangzhishiwenzhang`
--

DROP TABLE IF EXISTS `jiankangzhishiwenzhang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangzhishiwenzhang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `jianjie` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `neirong` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `fabushijian` date DEFAULT NULL COMMENT '发布时间',
  `storeup_number` int(11) DEFAULT '0' COMMENT '收藏数',
  `discuss_number` int(11) DEFAULT '0' COMMENT '评论数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康知识文章';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangzhishiwenzhang`
--

LOCK TABLES `jiankangzhishiwenzhang` WRITE;
/*!40000 ALTER TABLE `jiankangzhishiwenzhang` DISABLE KEYS */;
INSERT INTO `jiankangzhishiwenzhang` VALUES (1,'2025-03-15 17:38:11','标题1','简介1','file/jiankangzhishiwenzhangTupian1.jpg,file/jiankangzhishiwenzhangTupian2.jpg,file/jiankangzhishiwenzhangTupian3.jpg','内容1','2025-03-16',1,1),(2,'2025-03-15 17:38:11','标题2','简介2','file/jiankangzhishiwenzhangTupian2.jpg,file/jiankangzhishiwenzhangTupian3.jpg,file/jiankangzhishiwenzhangTupian4.jpg','内容2','2025-03-16',2,2),(3,'2025-03-15 17:38:11','标题3','简介3','file/jiankangzhishiwenzhangTupian3.jpg,file/jiankangzhishiwenzhangTupian4.jpg,file/jiankangzhishiwenzhangTupian5.jpg','内容3','2025-03-16',3,3),(4,'2025-03-15 17:38:11','标题4','简介4','file/jiankangzhishiwenzhangTupian4.jpg,file/jiankangzhishiwenzhangTupian5.jpg,file/jiankangzhishiwenzhangTupian6.jpg','内容4','2025-03-16',4,4),(5,'2025-03-15 17:38:11','标题5','简介5','file/jiankangzhishiwenzhangTupian5.jpg,file/jiankangzhishiwenzhangTupian6.jpg,file/jiankangzhishiwenzhangTupian7.jpg','内容5','2025-03-16',5,5),(6,'2025-03-15 17:38:11','标题6','简介6','file/jiankangzhishiwenzhangTupian6.jpg,file/jiankangzhishiwenzhangTupian7.jpg,file/jiankangzhishiwenzhangTupian8.jpg','内容6','2025-03-16',6,6),(7,'2025-03-15 17:38:11','标题7','简介7','file/jiankangzhishiwenzhangTupian7.jpg,file/jiankangzhishiwenzhangTupian8.jpg,file/jiankangzhishiwenzhangTupian9.jpg','内容7','2025-03-16',7,7),(8,'2025-03-15 17:38:11','标题8','简介8','file/jiankangzhishiwenzhangTupian8.jpg,file/jiankangzhishiwenzhangTupian9.jpg,file/jiankangzhishiwenzhangTupian10.jpg','内容8','2025-03-16',8,8),(9,'2025-03-15 17:38:11','标题9','简介9','file/jiankangzhishiwenzhangTupian9.jpg,file/jiankangzhishiwenzhangTupian10.jpg,file/jiankangzhishiwenzhangTupian11.jpg','内容9','2025-03-16',9,9),(10,'2025-03-15 17:38:11','标题10','简介10','file/jiankangzhishiwenzhangTupian10.jpg,file/jiankangzhishiwenzhangTupian11.jpg,file/jiankangzhishiwenzhangTupian12.jpg','内容10','2025-03-16',10,10);
/*!40000 ALTER TABLE `jiankangzhishiwenzhang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiashu`
--

DROP TABLE IF EXISTS `jiashu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiashu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '姓名',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `lianxifangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系方式',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghu` (`yonghu`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='家属';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiashu`
--

LOCK TABLES `jiashu` WRITE;
/*!40000 ALTER TABLE `jiashu` DISABLE KEYS */;
INSERT INTO `jiashu` VALUES (71,'2025-03-15 17:38:10','用户1','123456','姓名1','男','file/jiashuTouxiang1.jpg',1,'19819881111'),(72,'2025-03-15 17:38:10','用户2','123456','姓名2','男','file/jiashuTouxiang2.jpg',2,'19819881112'),(73,'2025-03-15 17:38:10','用户3','123456','姓名3','男','file/jiashuTouxiang3.jpg',3,'19819881113'),(74,'2025-03-15 17:38:10','用户4','123456','姓名4','男','file/jiashuTouxiang4.jpg',4,'19819881114'),(75,'2025-03-15 17:38:10','用户5','123456','姓名5','男','file/jiashuTouxiang5.jpg',5,'19819881115'),(76,'2025-03-15 17:38:10','用户6','123456','姓名6','男','file/jiashuTouxiang6.jpg',6,'19819881116'),(77,'2025-03-15 17:38:10','用户7','123456','姓名7','男','file/jiashuTouxiang7.jpg',7,'19819881117'),(78,'2025-03-15 17:38:10','用户8','123456','姓名8','男','file/jiashuTouxiang8.jpg',8,'19819881118'),(79,'2025-03-15 17:38:10','用户9','123456','姓名9','男','file/jiashuTouxiang9.jpg',9,'19819881119'),(80,'2025-03-15 17:38:10','用户10','123456','姓名10','男','file/jiashuTouxiang10.jpg',10,'198198811110');
/*!40000 ALTER TABLE `jiashu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jinjijiuyuan`
--

DROP TABLE IF EXISTS `jinjijiuyuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jinjijiuyuan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '家属',
  `lianxidianhua` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `qiuzhushijian` datetime DEFAULT NULL COMMENT '求助时间',
  `qiuzhuneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '求助内容',
  `gonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工号',
  `gongzuorenyuan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作人员',
  `jiuyuanshijian` datetime DEFAULT NULL COMMENT '救援时间',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='紧急救援';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jinjijiuyuan`
--

LOCK TABLES `jinjijiuyuan` WRITE;
/*!40000 ALTER TABLE `jinjijiuyuan` DISABLE KEYS */;
INSERT INTO `jinjijiuyuan` VALUES (1,'2025-03-15 17:38:11','老人1','老人姓名1','file/jinjijiuyuanTouxiang1.jpg,file/jinjijiuyuanTouxiang2.jpg,file/jinjijiuyuanTouxiang3.jpg','家属1','19819881111','2025-03-16 01:38:11','求助内容1','工号1','工作人员1','2025-03-16 01:38:11',1,1),(2,'2025-03-15 17:38:11','老人2','老人姓名2','file/jinjijiuyuanTouxiang2.jpg,file/jinjijiuyuanTouxiang3.jpg,file/jinjijiuyuanTouxiang4.jpg','家属2','19819881112','2025-03-16 01:38:11','求助内容2','工号2','工作人员2','2025-03-16 01:38:11',2,2),(3,'2025-03-15 17:38:11','老人3','老人姓名3','file/jinjijiuyuanTouxiang3.jpg,file/jinjijiuyuanTouxiang4.jpg,file/jinjijiuyuanTouxiang5.jpg','家属3','19819881113','2025-03-16 01:38:11','求助内容3','工号3','工作人员3','2025-03-16 01:38:11',3,3),(4,'2025-03-15 17:38:11','老人4','老人姓名4','file/jinjijiuyuanTouxiang4.jpg,file/jinjijiuyuanTouxiang5.jpg,file/jinjijiuyuanTouxiang6.jpg','家属4','19819881114','2025-03-16 01:38:11','求助内容4','工号4','工作人员4','2025-03-16 01:38:11',4,4),(5,'2025-03-15 17:38:11','老人5','老人姓名5','file/jinjijiuyuanTouxiang5.jpg,file/jinjijiuyuanTouxiang6.jpg,file/jinjijiuyuanTouxiang7.jpg','家属5','19819881115','2025-03-16 01:38:11','求助内容5','工号5','工作人员5','2025-03-16 01:38:11',5,5),(6,'2025-03-15 17:38:11','老人6','老人姓名6','file/jinjijiuyuanTouxiang6.jpg,file/jinjijiuyuanTouxiang7.jpg,file/jinjijiuyuanTouxiang8.jpg','家属6','19819881116','2025-03-16 01:38:11','求助内容6','工号6','工作人员6','2025-03-16 01:38:11',6,6),(7,'2025-03-15 17:38:11','老人7','老人姓名7','file/jinjijiuyuanTouxiang7.jpg,file/jinjijiuyuanTouxiang8.jpg,file/jinjijiuyuanTouxiang9.jpg','家属7','19819881117','2025-03-16 01:38:11','求助内容7','工号7','工作人员7','2025-03-16 01:38:11',7,7),(8,'2025-03-15 17:38:11','老人8','老人姓名8','file/jinjijiuyuanTouxiang8.jpg,file/jinjijiuyuanTouxiang9.jpg,file/jinjijiuyuanTouxiang10.jpg','家属8','19819881118','2025-03-16 01:38:11','求助内容8','工号8','工作人员8','2025-03-16 01:38:11',8,8),(9,'2025-03-15 17:38:11','老人9','老人姓名9','file/jinjijiuyuanTouxiang9.jpg,file/jinjijiuyuanTouxiang10.jpg,file/jinjijiuyuanTouxiang11.jpg','家属9','19819881119','2025-03-16 01:38:11','求助内容9','工号9','工作人员9','2025-03-16 01:38:11',9,9),(10,'2025-03-15 17:38:11','老人10','老人姓名10','file/jinjijiuyuanTouxiang10.jpg,file/jinjijiuyuanTouxiang11.jpg,file/jinjijiuyuanTouxiang12.jpg','家属10','198198811110','2025-03-16 01:38:11','求助内容10','工号10','工作人员10','2025-03-16 01:38:11',10,10);
/*!40000 ALTER TABLE `jinjijiuyuan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jinjilianxiren`
--

DROP TABLE IF EXISTS `jinjilianxiren`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jinjilianxiren` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '紧急联系人',
  `guanxi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '关系',
  `lianxidianhua` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='紧急联系人';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jinjilianxiren`
--

LOCK TABLES `jinjilianxiren` WRITE;
/*!40000 ALTER TABLE `jinjilianxiren` DISABLE KEYS */;
INSERT INTO `jinjilianxiren` VALUES (1,'2025-03-15 17:38:12','老人1','老人姓名1','紧急联系人1','关系1','19819881111'),(2,'2025-03-15 17:38:12','老人2','老人姓名2','紧急联系人2','关系2','19819881112'),(3,'2025-03-15 17:38:12','老人3','老人姓名3','紧急联系人3','关系3','19819881113'),(4,'2025-03-15 17:38:12','老人4','老人姓名4','紧急联系人4','关系4','19819881114'),(5,'2025-03-15 17:38:12','老人5','老人姓名5','紧急联系人5','关系5','19819881115'),(6,'2025-03-15 17:38:12','老人6','老人姓名6','紧急联系人6','关系6','19819881116'),(7,'2025-03-15 17:38:12','老人7','老人姓名7','紧急联系人7','关系7','19819881117'),(8,'2025-03-15 17:38:12','老人8','老人姓名8','紧急联系人8','关系8','19819881118'),(9,'2025-03-15 17:38:12','老人9','老人姓名9','紧急联系人9','关系9','19819881119'),(10,'2025-03-15 17:38:12','老人10','老人姓名10','紧急联系人10','关系10','198198811110');
/*!40000 ALTER TABLE `jinjilianxiren` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jinjiqiuzhu`
--

DROP TABLE IF EXISTS `jinjiqiuzhu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jinjiqiuzhu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '家属',
  `lianxidianhua` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `qiuzhushijian` datetime DEFAULT NULL COMMENT '求助时间',
  `qiuzhuneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '求助内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='紧急求助';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jinjiqiuzhu`
--

LOCK TABLES `jinjiqiuzhu` WRITE;
/*!40000 ALTER TABLE `jinjiqiuzhu` DISABLE KEYS */;
INSERT INTO `jinjiqiuzhu` VALUES (1,'2025-03-15 17:38:11','老人1','老人姓名1','file/jinjiqiuzhuTouxiang1.jpg,file/jinjiqiuzhuTouxiang2.jpg,file/jinjiqiuzhuTouxiang3.jpg','家属1','19819881111','2025-03-16 01:38:11','求助内容1'),(2,'2025-03-15 17:38:11','老人2','老人姓名2','file/jinjiqiuzhuTouxiang2.jpg,file/jinjiqiuzhuTouxiang3.jpg,file/jinjiqiuzhuTouxiang4.jpg','家属2','19819881112','2025-03-16 01:38:11','求助内容2'),(3,'2025-03-15 17:38:11','老人3','老人姓名3','file/jinjiqiuzhuTouxiang3.jpg,file/jinjiqiuzhuTouxiang4.jpg,file/jinjiqiuzhuTouxiang5.jpg','家属3','19819881113','2025-03-16 01:38:11','求助内容3'),(4,'2025-03-15 17:38:11','老人4','老人姓名4','file/jinjiqiuzhuTouxiang4.jpg,file/jinjiqiuzhuTouxiang5.jpg,file/jinjiqiuzhuTouxiang6.jpg','家属4','19819881114','2025-03-16 01:38:11','求助内容4'),(5,'2025-03-15 17:38:11','老人5','老人姓名5','file/jinjiqiuzhuTouxiang5.jpg,file/jinjiqiuzhuTouxiang6.jpg,file/jinjiqiuzhuTouxiang7.jpg','家属5','19819881115','2025-03-16 01:38:11','求助内容5'),(6,'2025-03-15 17:38:11','老人6','老人姓名6','file/jinjiqiuzhuTouxiang6.jpg,file/jinjiqiuzhuTouxiang7.jpg,file/jinjiqiuzhuTouxiang8.jpg','家属6','19819881116','2025-03-16 01:38:11','求助内容6'),(7,'2025-03-15 17:38:11','老人7','老人姓名7','file/jinjiqiuzhuTouxiang7.jpg,file/jinjiqiuzhuTouxiang8.jpg,file/jinjiqiuzhuTouxiang9.jpg','家属7','19819881117','2025-03-16 01:38:11','求助内容7'),(8,'2025-03-15 17:38:11','老人8','老人姓名8','file/jinjiqiuzhuTouxiang8.jpg,file/jinjiqiuzhuTouxiang9.jpg,file/jinjiqiuzhuTouxiang10.jpg','家属8','19819881118','2025-03-16 01:38:11','求助内容8'),(9,'2025-03-15 17:38:11','老人9','老人姓名9','file/jinjiqiuzhuTouxiang9.jpg,file/jinjiqiuzhuTouxiang10.jpg,file/jinjiqiuzhuTouxiang11.jpg','家属9','19819881119','2025-03-16 01:38:11','求助内容9'),(10,'2025-03-15 17:38:11','老人10','老人姓名10','file/jinjiqiuzhuTouxiang10.jpg,file/jinjiqiuzhuTouxiang11.jpg,file/jinjiqiuzhuTouxiang12.jpg','家属10','198198811110','2025-03-16 01:38:11','求助内容10');
/*!40000 ALTER TABLE `jinjiqiuzhu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kaishipeixun`
--

DROP TABLE IF EXISTS `kaishipeixun`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kaishipeixun` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题',
  `peixunfangxiang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '培训方向',
  `peixunneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '培训内容',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `gonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工号',
  `gongzuorenyuan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作人员',
  `peixunzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '培训状态',
  `peixunshijian` datetime DEFAULT NULL COMMENT '培训时间',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='开始培训';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kaishipeixun`
--

LOCK TABLES `kaishipeixun` WRITE;
/*!40000 ALTER TABLE `kaishipeixun` DISABLE KEYS */;
INSERT INTO `kaishipeixun` VALUES (1,'2025-03-15 17:38:11','标题1','培训方向1','培训内容1','2025-03-16 01:38:11','工号1','工作人员1','培训完成','2025-03-16 01:38:11',1,1),(2,'2025-03-15 17:38:11','标题2','培训方向2','培训内容2','2025-03-16 01:38:11','工号2','工作人员2','培训完成','2025-03-16 01:38:11',2,2),(3,'2025-03-15 17:38:11','标题3','培训方向3','培训内容3','2025-03-16 01:38:11','工号3','工作人员3','培训完成','2025-03-16 01:38:11',3,3),(4,'2025-03-15 17:38:11','标题4','培训方向4','培训内容4','2025-03-16 01:38:11','工号4','工作人员4','培训完成','2025-03-16 01:38:11',4,4),(5,'2025-03-15 17:38:11','标题5','培训方向5','培训内容5','2025-03-16 01:38:11','工号5','工作人员5','培训完成','2025-03-16 01:38:11',5,5),(6,'2025-03-15 17:38:11','标题6','培训方向6','培训内容6','2025-03-16 01:38:11','工号6','工作人员6','培训完成','2025-03-16 01:38:11',6,6),(7,'2025-03-15 17:38:11','标题7','培训方向7','培训内容7','2025-03-16 01:38:11','工号7','工作人员7','培训完成','2025-03-16 01:38:11',7,7),(8,'2025-03-15 17:38:11','标题8','培训方向8','培训内容8','2025-03-16 01:38:11','工号8','工作人员8','培训完成','2025-03-16 01:38:11',8,8),(9,'2025-03-15 17:38:11','标题9','培训方向9','培训内容9','2025-03-16 01:38:11','工号9','工作人员9','培训完成','2025-03-16 01:38:11',9,9),(10,'2025-03-15 17:38:11','标题10','培训方向10','培训内容10','2025-03-16 01:38:11','工号10','工作人员10','培训完成','2025-03-16 01:38:11',10,10);
/*!40000 ALTER TABLE `kaishipeixun` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kaohepinggu`
--

DROP TABLE IF EXISTS `kaohepinggu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kaohepinggu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工号',
  `gongzuorenyuan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作人员',
  `kaohezhouqi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '考核周期',
  `kaohezhibiao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '考核指标',
  `zhibiaobiaozhun` longtext COLLATE utf8mb4_unicode_ci COMMENT '指标标准',
  `kaohepingfen` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '考核评分',
  `kaoheriqi` datetime DEFAULT NULL COMMENT '考核日期',
  `kaohejieguomiaoshu` longtext COLLATE utf8mb4_unicode_ci COMMENT '考核结果描述',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='考核评估';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kaohepinggu`
--

LOCK TABLES `kaohepinggu` WRITE;
/*!40000 ALTER TABLE `kaohepinggu` DISABLE KEYS */;
INSERT INTO `kaohepinggu` VALUES (1,'2025-03-15 17:38:11','工号1','工作人员1','考核周期1','已完成','指标标准1','1','2025-03-16 01:38:11','考核结果描述1'),(2,'2025-03-15 17:38:11','工号2','工作人员2','考核周期2','已完成','指标标准2','1','2025-03-16 01:38:11','考核结果描述2'),(3,'2025-03-15 17:38:11','工号3','工作人员3','考核周期3','已完成','指标标准3','1','2025-03-16 01:38:11','考核结果描述3'),(4,'2025-03-15 17:38:11','工号4','工作人员4','考核周期4','已完成','指标标准4','1','2025-03-16 01:38:11','考核结果描述4'),(5,'2025-03-15 17:38:11','工号5','工作人员5','考核周期5','已完成','指标标准5','1','2025-03-16 01:38:11','考核结果描述5'),(6,'2025-03-15 17:38:11','工号6','工作人员6','考核周期6','已完成','指标标准6','1','2025-03-16 01:38:11','考核结果描述6'),(7,'2025-03-15 17:38:11','工号7','工作人员7','考核周期7','已完成','指标标准7','1','2025-03-16 01:38:11','考核结果描述7'),(8,'2025-03-15 17:38:11','工号8','工作人员8','考核周期8','已完成','指标标准8','1','2025-03-16 01:38:11','考核结果描述8'),(9,'2025-03-15 17:38:11','工号9','工作人员9','考核周期9','已完成','指标标准9','1','2025-03-16 01:38:11','考核结果描述9'),(10,'2025-03-15 17:38:11','工号10','工作人员10','考核周期10','已完成','指标标准10','1','2025-03-16 01:38:11','考核结果描述10');
/*!40000 ALTER TABLE `kaohepinggu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `laoren`
--

DROP TABLE IF EXISTS `laoren`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `laoren` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '老人',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '老人姓名',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `lianxifangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '家属',
  `longitude` double DEFAULT NULL COMMENT '经度',
  `latitude` double DEFAULT NULL COMMENT '纬度',
  `fulladdress` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`),
  UNIQUE KEY `laoren` (`laoren`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='老人';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `laoren`
--

LOCK TABLES `laoren` WRITE;
/*!40000 ALTER TABLE `laoren` DISABLE KEYS */;
INSERT INTO `laoren` VALUES (81,'2025-03-15 17:38:10','老人1','123456','老人姓名1','男','file/laorenTouxiang1.jpg',1,'19819881111','家属1',1,1,'宇宙银河系地球1号'),(82,'2025-03-15 17:38:10','老人2','123456','老人姓名2','男','file/laorenTouxiang2.jpg',2,'19819881112','家属2',2,2,'宇宙银河系地球2号'),(83,'2025-03-15 17:38:10','老人3','123456','老人姓名3','男','file/laorenTouxiang3.jpg',3,'19819881113','家属3',3,3,'宇宙银河系地球3号'),(84,'2025-03-15 17:38:10','老人4','123456','老人姓名4','男','file/laorenTouxiang4.jpg',4,'19819881114','家属4',4,4,'宇宙银河系地球4号'),(85,'2025-03-15 17:38:10','老人5','123456','老人姓名5','男','file/laorenTouxiang5.jpg',5,'19819881115','家属5',5,5,'宇宙银河系地球5号'),(86,'2025-03-15 17:38:10','老人6','123456','老人姓名6','男','file/laorenTouxiang6.jpg',6,'19819881116','家属6',6,6,'宇宙银河系地球6号'),(87,'2025-03-15 17:38:10','老人7','123456','老人姓名7','男','file/laorenTouxiang7.jpg',7,'19819881117','家属7',7,7,'宇宙银河系地球7号'),(88,'2025-03-15 17:38:10','老人8','123456','老人姓名8','男','file/laorenTouxiang8.jpg',8,'19819881118','家属8',8,8,'宇宙银河系地球8号'),(89,'2025-03-15 17:38:10','老人9','123456','老人姓名9','男','file/laorenTouxiang9.jpg',9,'19819881119','家属9',9,9,'宇宙银河系地球9号'),(90,'2025-03-15 17:38:10','老人10','123456','老人姓名10','男','file/laorenTouxiang10.jpg',10,'198198811110','家属10',10,10,'宇宙银河系地球10号');
/*!40000 ALTER TABLE `laoren` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2025-03-15 17:38:12','[{\"backMenu\":[{\"child\":[{\"allButtons\":[\"菜单管理\"],\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"菜单管理\"],\"classname\":\"menu\",\"menu\":\"菜单\",\"menuJump\":\"列表\",\"tableName\":\"menu\"}],\"fontClass\":\"icon-common3\",\"menu\":\"菜单管理\",\"unicode\":\"&#xeda5;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"classname\":\"jiankangzhishiwenzhang\",\"menu\":\"健康知识文章\",\"menuJump\":\"列表\",\"tableName\":\"jiankangzhishiwenzhang\"}],\"fontClass\":\"icon-common31\",\"menu\":\"健康知识文章管理\",\"unicode\":\"&#xee48;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"anquanjiankong\",\"menu\":\"安全监控\",\"menuJump\":\"列表\",\"tableName\":\"anquanjiankong\"}],\"fontClass\":\"icon-common47\",\"menu\":\"安全监控管理\",\"unicode\":\"&#xef63;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"popupRemind\",\"menu\":\"弹窗提醒\",\"menuJump\":\"列表\",\"tableName\":\"popup_remind\"}],\"fontClass\":\"icon-common5\",\"menu\":\"弹窗提醒管理\",\"unicode\":\"&#xedae;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"classname\":\"fankuiyujianyi\",\"menu\":\"反馈与建议\",\"menuJump\":\"列表\",\"tableName\":\"fankuiyujianyi\"}],\"fontClass\":\"icon-common37\",\"menu\":\"反馈与建议管理\",\"unicode\":\"&#xeea4;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"kaohepinggu\",\"menu\":\"考核评估\",\"menuJump\":\"列表\",\"tableName\":\"kaohepinggu\"}],\"fontClass\":\"icon-common12\",\"menu\":\"考核评估管理\",\"unicode\":\"&#xedf4;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"paibanxinxi\",\"menu\":\"排班信息\",\"menuJump\":\"列表\",\"tableName\":\"paibanxinxi\"}],\"fontClass\":\"icon-common25\",\"menu\":\"排班信息管理\",\"unicode\":\"&#xee09;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"jiankangkecheng\",\"menu\":\"健康课程\",\"menuJump\":\"列表\",\"tableName\":\"jiankangkecheng\"}],\"fontClass\":\"icon-common17\",\"menu\":\"健康课程管理\",\"unicode\":\"&#xedfe;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"私信\"],\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"jinjilianxiren\",\"menu\":\"紧急联系人\",\"menuJump\":\"列表\",\"tableName\":\"jinjilianxiren\"}],\"fontClass\":\"icon-common19\",\"menu\":\"紧急联系人管理\",\"unicode\":\"&#xee00;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"查看评论\"],\"classname\":\"forum\",\"menu\":\"论坛交流\",\"tableName\":\"forum\"}],\"menu\":\"论坛管理\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"查看评论\",\"新增\"],\"classname\":\"yingyangpeican\",\"menu\":\"营养配餐\",\"menuJump\":\"列表\",\"tableName\":\"yingyangpeican\"}],\"fontClass\":\"icon-common22\",\"menu\":\"营养配餐管理\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"身高变化统计\",\"体重变化统计\",\"血压变化统计\",\"血糖变化统计\",\"首页总数\",\"首页统计\"],\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"身高变化统计\",\"体重变化统计\",\"血压变化统计\",\"血糖变化统计\",\"首页总数\",\"首页统计\",\"评估\"],\"classname\":\"jiankangshuju\",\"menu\":\"健康数据\",\"menuJump\":\"列表\",\"tableName\":\"jiankangshuju\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"jiankangdangan\",\"menu\":\"健康档案\",\"menuJump\":\"列表\",\"tableName\":\"jiankangdangan\"}],\"fontClass\":\"icon-common32\",\"menu\":\"健康数据管理\",\"unicode\":\"&#xee66;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"安排\"],\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"安排\"],\"classname\":\"yuyuetanshi\",\"menu\":\"预约探视\",\"menuJump\":\"列表\",\"tableName\":\"yuyuetanshi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"tanshianpai\",\"menu\":\"探视安排\",\"menuJump\":\"列表\",\"tableName\":\"tanshianpai\"}],\"fontClass\":\"icon-common25\",\"menu\":\"预约探视管理\",\"unicode\":\"&#xee09;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"支付\"],\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"feiyongzhangdan\",\"menu\":\"费用账单\",\"menuJump\":\"列表\",\"tableName\":\"feiyongzhangdan\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"feiyongleixing\",\"menu\":\"费用类型\",\"menuJump\":\"列表\",\"tableName\":\"feiyongleixing\"}],\"fontClass\":\"icon-common49\",\"menu\":\"费用账单管理\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"维护\"],\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"维护\"],\"classname\":\"shebeixinxi\",\"menu\":\"设备信息\",\"menuJump\":\"列表\",\"tableName\":\"shebeixinxi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"维护完成\"],\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"shebeiweihu\",\"menu\":\"设备维护\",\"menuJump\":\"列表\",\"tableName\":\"shebeiweihu\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"weihuwancheng\",\"menu\":\"维护完成\",\"menuJump\":\"列表\",\"tableName\":\"weihuwancheng\"}],\"fontClass\":\"icon-common17\",\"menu\":\"设备信息管理\",\"unicode\":\"&#xedfe;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"组卷\",\"调查统计\"],\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"组卷\",\"调查统计\"],\"classname\":\"exampaper\",\"menu\":\"试卷管理\",\"tableName\":\"exampaper\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"打印\",\"导出\"],\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"打印\",\"导出\"],\"classname\":\"examquestion\",\"menu\":\"试题管理\",\"menuJump\":\"列表\",\"tableName\":\"examquestion\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"批卷\"],\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"批卷\"],\"classname\":\"examrecord\",\"menu\":\"考试记录\",\"tableName\":\"examrecord\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"打印\",\"导出\"],\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"打印\",\"导出\"],\"classname\":\"examquestionbank\",\"menu\":\"试题库管理\",\"menuJump\":\"列表\",\"tableName\":\"examquestionbank\"}],\"fontClass\":\"icon-common32\",\"menu\":\"调查问卷管理\",\"unicode\":\"&#xee66;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"fuwuleixing\",\"menu\":\"服务类型\",\"menuJump\":\"列表\",\"tableName\":\"fuwuleixing\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"预约\"],\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"预约\"],\"classname\":\"fuwuxinxi\",\"menu\":\"服务信息\",\"menuJump\":\"列表\",\"tableName\":\"fuwuxinxi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"服务预约统计\",\"首页总数\",\"首页统计\",\"指派\"],\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"服务预约统计\",\"首页总数\",\"首页统计\",\"指派\"],\"classname\":\"fuwuyuyue\",\"menu\":\"服务预约\",\"menuJump\":\"列表\",\"tableName\":\"fuwuyuyue\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"classname\":\"fuwujilu\",\"menu\":\"服务记录\",\"menuJump\":\"列表\",\"tableName\":\"fuwujilu\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"服务完成统计\",\"首页总数\",\"首页统计\",\"记录\"],\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"服务完成统计\",\"首页总数\",\"首页统计\"],\"classname\":\"fuwudingdan\",\"menu\":\"服务订单\",\"menuJump\":\"列表\",\"tableName\":\"fuwudingdan\"}],\"fontClass\":\"icon-common46\",\"menu\":\"服务信息管理\",\"unicode\":\"&#xef3d;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"紧急求助统计\",\"首页总数\",\"首页统计\",\"救援\"],\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"紧急求助统计\",\"首页总数\",\"首页统计\",\"救援\"],\"classname\":\"jinjiqiuzhu\",\"menu\":\"紧急求助\",\"menuJump\":\"列表\",\"tableName\":\"jinjiqiuzhu\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"jinjijiuyuan\",\"menu\":\"紧急救援\",\"menuJump\":\"列表\",\"tableName\":\"jinjijiuyuan\"}],\"fontClass\":\"icon-common50\",\"menu\":\"紧急求助管理\",\"unicode\":\"&#xef96;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"导出\",\"私信\"],\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"导出\",\"私信\"],\"classname\":\"laoren\",\"menu\":\"老人\",\"menuJump\":\"列表\",\"tableName\":\"laoren\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"users\",\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"导出\",\"私信\"],\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"导出\",\"私信\"],\"classname\":\"jiashu\",\"menu\":\"家属\",\"menuJump\":\"列表\",\"tableName\":\"jiashu\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"导出\",\"私信\"],\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"导出\",\"私信\"],\"classname\":\"gongzuorenyuan\",\"menu\":\"工作人员\",\"menuJump\":\"列表\",\"tableName\":\"gongzuorenyuan\"}],\"fontClass\":\"icon-user5\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9b;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"开始培训\"],\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"yuangongpeixun\",\"menu\":\"员工培训\",\"menuJump\":\"列表\",\"tableName\":\"yuangongpeixun\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"完成\"],\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"kaishipeixun\",\"menu\":\"开始培训\",\"menuJump\":\"列表\",\"tableName\":\"kaishipeixun\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"peixunwancheng\",\"menu\":\"培训完成\",\"menuJump\":\"列表\",\"tableName\":\"peixunwancheng\"}],\"fontClass\":\"icon-common5\",\"menu\":\"员工培训管理\",\"unicode\":\"&#xedae;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"参加\"],\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"classname\":\"wenyuhuodong\",\"menu\":\"文娱活动\",\"menuJump\":\"列表\",\"tableName\":\"wenyuhuodong\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"classname\":\"huodongcanjia\",\"menu\":\"活动参加\",\"menuJump\":\"列表\",\"tableName\":\"huodongcanjia\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"huodongleixing\",\"menu\":\"活动类型\",\"menuJump\":\"列表\",\"tableName\":\"huodongleixing\"}],\"fontClass\":\"icon-common14\",\"menu\":\"文娱活动管理\",\"unicode\":\"&#xedfb;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"采购\"],\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"采购\"],\"classname\":\"yaopinxinxi\",\"menu\":\"药品信息\",\"menuJump\":\"列表\",\"tableName\":\"yaopinxinxi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"yaopinleixing\",\"menu\":\"药品类型\",\"menuJump\":\"列表\",\"tableName\":\"yaopinleixing\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"yaopincaigou\",\"menu\":\"药品采购\",\"menuJump\":\"列表\",\"tableName\":\"yaopincaigou\"}],\"fontClass\":\"icon-common24\",\"menu\":\"药品信息管理\",\"unicode\":\"&#xee07;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"syslog\",\"menu\":\"操作日志\",\"menuJump\":\"列表\",\"tableName\":\"syslog\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"查看\",\"修改\"],\"classname\":\"config\",\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\",\"修改\"],\"classname\":\"aboutus\",\"menu\":\"发展历程\",\"menuJump\":\"列表\",\"tableName\":\"aboutus\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\",\"修改\"],\"classname\":\"systemintro\",\"menu\":\"网站介绍\",\"menuJump\":\"列表\",\"tableName\":\"systemintro\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"news\",\"menu\":\"活动通知\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common19\",\"menu\":\"网站功能\",\"unicode\":\"&#xee00;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"查看\",\"新增\"],\"classname\":\"forum\",\"menu\":\"论坛交流\",\"menuJump\":\"列表\",\"tableName\":\"forum\"}],\"menu\":\"论坛交流\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\"],\"classname\":\"exampaper\",\"menu\":\"试卷列表\",\"menuJump\":\"12\",\"tableName\":\"exampaper\"}],\"menu\":\"考试管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\"],\"classname\":\"news\",\"menu\":\"活动通知\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"参加\"],\"classname\":\"wenyuhuodong\",\"menu\":\"文娱活动\",\"menuJump\":\"列表\",\"tableName\":\"wenyuhuodong\"}],\"menu\":\"文娱活动管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"查看\"],\"classname\":\"jiankangzhishiwenzhang\",\"menu\":\"健康知识文章\",\"menuJump\":\"列表\",\"tableName\":\"jiankangzhishiwenzhang\"}],\"menu\":\"健康知识文章管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"查看\",\"预约\"],\"classname\":\"fuwuxinxi\",\"menu\":\"服务信息\",\"menuJump\":\"列表\",\"tableName\":\"fuwuxinxi\"}],\"menu\":\"服务信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\"],\"classname\":\"jiankangkecheng\",\"menu\":\"健康课程\",\"menuJump\":\"列表\",\"tableName\":\"jiankangkecheng\"}],\"menu\":\"健康课程管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\"],\"classname\":\"anquanjiankong\",\"menu\":\"安全监控\",\"menuJump\":\"列表\",\"tableName\":\"anquanjiankong\"}],\"menu\":\"安全监控管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"pathName\":\"users\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\"],\"classname\":\"storeup\",\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common48\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xef65;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\"],\"classname\":\"yingyangpeican\",\"menu\":\"营养配餐\",\"menuJump\":\"列表\",\"tableName\":\"yingyangpeican\"}],\"fontClass\":\"icon-common22\",\"menu\":\"营养配餐管理\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"forum\",\"menu\":\"我的发布\",\"menuJump\":\"14\",\"tableName\":\"forum\"}],\"menu\":\"论坛管理\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"身高变化统计\",\"体重变化统计\",\"血压变化统计\",\"血糖变化统计\",\"首页总数\",\"首页统计\"],\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\",\"身高变化统计\",\"体重变化统计\",\"血压变化统计\",\"血糖变化统计\",\"首页总数\",\"首页统计\"],\"classname\":\"jiankangshuju\",\"menu\":\"健康数据\",\"menuJump\":\"列表\",\"tableName\":\"jiankangshuju\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"查看\"],\"classname\":\"jiankangdangan\",\"menu\":\"健康档案\",\"menuJump\":\"列表\",\"tableName\":\"jiankangdangan\"}],\"fontClass\":\"icon-common32\",\"menu\":\"健康数据管理\",\"unicode\":\"&#xee66;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"导出\",\"私信\"],\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\",\"私信\"],\"classname\":\"laoren\",\"menu\":\"老人\",\"menuJump\":\"列表\",\"tableName\":\"laoren\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"导出\",\"私信\"],\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"私信\"],\"classname\":\"gongzuorenyuan\",\"menu\":\"工作人员\",\"menuJump\":\"列表\",\"tableName\":\"gongzuorenyuan\"}],\"fontClass\":\"icon-user5\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9b;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"安排\"],\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\",\"新增\"],\"classname\":\"yuyuetanshi\",\"menu\":\"预约探视\",\"menuJump\":\"列表\",\"tableName\":\"yuyuetanshi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\"],\"classname\":\"tanshianpai\",\"menu\":\"探视安排\",\"menuJump\":\"列表\",\"tableName\":\"tanshianpai\"}],\"fontClass\":\"icon-common25\",\"menu\":\"预约探视管理\",\"unicode\":\"&#xee09;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"支付\"],\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\",\"支付\"],\"classname\":\"feiyongzhangdan\",\"menu\":\"费用账单\",\"menuJump\":\"列表\",\"tableName\":\"feiyongzhangdan\"}],\"fontClass\":\"icon-common49\",\"menu\":\"费用账单管理\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"预约\"],\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\",\"预约\"],\"classname\":\"fuwuxinxi\",\"menu\":\"服务信息\",\"menuJump\":\"列表\",\"tableName\":\"fuwuxinxi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"服务预约统计\",\"首页总数\",\"首页统计\",\"指派\"],\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"查看\",\"服务预约统计\",\"首页总数\",\"首页统计\"],\"classname\":\"fuwuyuyue\",\"menu\":\"服务预约\",\"menuJump\":\"列表\",\"tableName\":\"fuwuyuyue\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\"],\"classname\":\"fuwujilu\",\"menu\":\"服务记录\",\"menuJump\":\"列表\",\"tableName\":\"fuwujilu\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"服务完成统计\",\"首页总数\",\"首页统计\",\"记录\"],\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"查看\",\"服务完成统计\",\"首页总数\",\"首页统计\"],\"classname\":\"fuwudingdan\",\"menu\":\"服务订单\",\"menuJump\":\"列表\",\"tableName\":\"fuwudingdan\"}],\"fontClass\":\"icon-common46\",\"menu\":\"服务信息管理\",\"unicode\":\"&#xef3d;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"批卷\"],\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"查看\"],\"classname\":\"examrecord\",\"menu\":\"考试记录\",\"tableName\":\"examrecord\"}],\"menu\":\"调查问卷管理\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"查看\",\"新增\"],\"classname\":\"forum\",\"menu\":\"论坛交流\",\"menuJump\":\"列表\",\"tableName\":\"forum\"}],\"menu\":\"论坛交流\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\"],\"classname\":\"exampaper\",\"menu\":\"试卷列表\",\"menuJump\":\"12\",\"tableName\":\"exampaper\"}],\"menu\":\"考试管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\"],\"classname\":\"news\",\"menu\":\"活动通知\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"参加\"],\"classname\":\"wenyuhuodong\",\"menu\":\"文娱活动\",\"menuJump\":\"列表\",\"tableName\":\"wenyuhuodong\"}],\"menu\":\"文娱活动管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"查看\"],\"classname\":\"jiankangzhishiwenzhang\",\"menu\":\"健康知识文章\",\"menuJump\":\"列表\",\"tableName\":\"jiankangzhishiwenzhang\"}],\"menu\":\"健康知识文章管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"查看\",\"预约\"],\"classname\":\"fuwuxinxi\",\"menu\":\"服务信息\",\"menuJump\":\"列表\",\"tableName\":\"fuwuxinxi\"}],\"menu\":\"服务信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\"],\"classname\":\"jiankangkecheng\",\"menu\":\"健康课程\",\"menuJump\":\"列表\",\"tableName\":\"jiankangkecheng\"}],\"menu\":\"健康课程管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\"],\"classname\":\"anquanjiankong\",\"menu\":\"安全监控\",\"menuJump\":\"列表\",\"tableName\":\"anquanjiankong\"}],\"menu\":\"安全监控管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"pathName\":\"jiashu\",\"roleName\":\"家属\",\"tableName\":\"jiashu\"},{\"backMenu\":[{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"私信\"],\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"jinjilianxiren\",\"menu\":\"紧急联系人\",\"menuJump\":\"列表\",\"tableName\":\"jinjilianxiren\"}],\"fontClass\":\"icon-common19\",\"menu\":\"紧急联系人管理\",\"unicode\":\"&#xee00;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\"],\"classname\":\"storeup\",\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common48\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xef65;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\",\"新增\"],\"classname\":\"fankuiyujianyi\",\"menu\":\"反馈与建议\",\"menuJump\":\"列表\",\"tableName\":\"fankuiyujianyi\"}],\"fontClass\":\"icon-common37\",\"menu\":\"反馈与建议管理\",\"unicode\":\"&#xeea4;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\"],\"classname\":\"yingyangpeican\",\"menu\":\"营养配餐\",\"menuJump\":\"列表\",\"tableName\":\"yingyangpeican\"}],\"fontClass\":\"icon-common22\",\"menu\":\"营养配餐管理\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"支付\"],\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\",\"支付\"],\"classname\":\"feiyongzhangdan\",\"menu\":\"费用账单\",\"menuJump\":\"列表\",\"tableName\":\"feiyongzhangdan\"}],\"fontClass\":\"icon-common49\",\"menu\":\"费用账单管理\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"身高变化统计\",\"体重变化统计\",\"血压变化统计\",\"血糖变化统计\",\"首页总数\",\"首页统计\"],\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\"],\"classname\":\"jiankangshuju\",\"menu\":\"健康数据\",\"menuJump\":\"列表\",\"tableName\":\"jiankangshuju\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"查看\"],\"classname\":\"jiankangdangan\",\"menu\":\"健康档案\",\"menuJump\":\"列表\",\"tableName\":\"jiankangdangan\"}],\"fontClass\":\"icon-common32\",\"menu\":\"健康数据管理\",\"unicode\":\"&#xee66;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"紧急求助统计\",\"首页总数\",\"首页统计\",\"救援\"],\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\",\"新增\"],\"classname\":\"jinjiqiuzhu\",\"menu\":\"紧急求助\",\"menuJump\":\"列表\",\"tableName\":\"jinjiqiuzhu\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\"],\"classname\":\"jinjijiuyuan\",\"menu\":\"紧急救援\",\"menuJump\":\"列表\",\"tableName\":\"jinjijiuyuan\"}],\"fontClass\":\"icon-common50\",\"menu\":\"紧急求助管理\",\"unicode\":\"&#xef96;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"查看\"],\"classname\":\"huodongcanjia\",\"menu\":\"活动参加\",\"menuJump\":\"列表\",\"tableName\":\"huodongcanjia\"}],\"fontClass\":\"icon-common14\",\"menu\":\"文娱活动管理\",\"unicode\":\"&#xedfb;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"服务预约统计\",\"首页总数\",\"首页统计\",\"指派\"],\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"查看\"],\"classname\":\"fuwuyuyue\",\"menu\":\"服务预约\",\"menuJump\":\"列表\",\"tableName\":\"fuwuyuyue\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\",\"查看评论\"],\"classname\":\"fuwujilu\",\"menu\":\"服务记录\",\"menuJump\":\"列表\",\"tableName\":\"fuwujilu\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"服务完成统计\",\"首页总数\",\"首页统计\",\"记录\"],\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"查看\"],\"classname\":\"fuwudingdan\",\"menu\":\"服务订单\",\"menuJump\":\"列表\",\"tableName\":\"fuwudingdan\"}],\"fontClass\":\"icon-common46\",\"menu\":\"服务信息管理\",\"unicode\":\"&#xef3d;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"批卷\"],\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"查看\"],\"classname\":\"examrecord\",\"menu\":\"考试记录\",\"tableName\":\"examrecord\"}],\"menu\":\"调查问卷管理\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"查看\",\"新增\"],\"classname\":\"forum\",\"menu\":\"论坛交流\",\"menuJump\":\"列表\",\"tableName\":\"forum\"}],\"menu\":\"论坛交流\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\"],\"classname\":\"exampaper\",\"menu\":\"试卷列表\",\"menuJump\":\"12\",\"tableName\":\"exampaper\"}],\"menu\":\"考试管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\"],\"classname\":\"news\",\"menu\":\"活动通知\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"参加\"],\"classname\":\"wenyuhuodong\",\"menu\":\"文娱活动\",\"menuJump\":\"列表\",\"tableName\":\"wenyuhuodong\"}],\"menu\":\"文娱活动管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"查看\"],\"classname\":\"jiankangzhishiwenzhang\",\"menu\":\"健康知识文章\",\"menuJump\":\"列表\",\"tableName\":\"jiankangzhishiwenzhang\"}],\"menu\":\"健康知识文章管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"查看\",\"预约\"],\"classname\":\"fuwuxinxi\",\"menu\":\"服务信息\",\"menuJump\":\"列表\",\"tableName\":\"fuwuxinxi\"}],\"menu\":\"服务信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\"],\"classname\":\"jiankangkecheng\",\"menu\":\"健康课程\",\"menuJump\":\"列表\",\"tableName\":\"jiankangkecheng\"}],\"menu\":\"健康课程管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\"],\"classname\":\"anquanjiankong\",\"menu\":\"安全监控\",\"menuJump\":\"列表\",\"tableName\":\"anquanjiankong\"}],\"menu\":\"安全监控管理\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"pathName\":\"laoren\",\"roleName\":\"老人\",\"tableName\":\"laoren\"},{\"backMenu\":[{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\"],\"classname\":\"kaohepinggu\",\"menu\":\"考核评估\",\"menuJump\":\"列表\",\"tableName\":\"kaohepinggu\"}],\"fontClass\":\"icon-common12\",\"menu\":\"考核评估管理\",\"unicode\":\"&#xedf4;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\"],\"classname\":\"paibanxinxi\",\"menu\":\"排班信息\",\"menuJump\":\"列表\",\"tableName\":\"paibanxinxi\"}],\"fontClass\":\"icon-common25\",\"menu\":\"排班信息管理\",\"unicode\":\"&#xee09;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"安排\"],\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"yuyuetanshi\",\"menu\":\"预约探视\",\"menuJump\":\"列表\",\"tableName\":\"yuyuetanshi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\"],\"classname\":\"tanshianpai\",\"menu\":\"探视安排\",\"menuJump\":\"列表\",\"tableName\":\"tanshianpai\"}],\"fontClass\":\"icon-common25\",\"menu\":\"预约探视管理\",\"unicode\":\"&#xee09;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"维护\"],\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\"],\"classname\":\"shebeixinxi\",\"menu\":\"设备信息\",\"menuJump\":\"列表\",\"tableName\":\"shebeixinxi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"维护完成\"],\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"查看\",\"维护完成\"],\"classname\":\"shebeiweihu\",\"menu\":\"设备维护\",\"menuJump\":\"列表\",\"tableName\":\"shebeiweihu\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\"],\"classname\":\"weihuwancheng\",\"menu\":\"维护完成\",\"menuJump\":\"列表\",\"tableName\":\"weihuwancheng\"}],\"fontClass\":\"icon-common17\",\"menu\":\"设备信息管理\",\"unicode\":\"&#xedfe;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"开始培训\"],\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"查看\",\"开始培训\"],\"classname\":\"yuangongpeixun\",\"menu\":\"员工培训\",\"menuJump\":\"列表\",\"tableName\":\"yuangongpeixun\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"完成\"],\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"完成\",\"修改\",\"删除\"],\"classname\":\"kaishipeixun\",\"menu\":\"开始培训\",\"menuJump\":\"列表\",\"tableName\":\"kaishipeixun\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"peixunwancheng\",\"menu\":\"培训完成\",\"menuJump\":\"列表\",\"tableName\":\"peixunwancheng\"}],\"fontClass\":\"icon-common5\",\"menu\":\"员工培训管理\",\"unicode\":\"&#xedae;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"导出\",\"私信\"],\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\",\"私信\"],\"classname\":\"laoren\",\"menu\":\"老人\",\"menuJump\":\"列表\",\"tableName\":\"laoren\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"导出\",\"私信\"],\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\",\"私信\"],\"classname\":\"jiashu\",\"menu\":\"家属\",\"menuJump\":\"列表\",\"tableName\":\"jiashu\"}],\"fontClass\":\"icon-user5\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9b;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"预约\"],\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\"],\"classname\":\"fuwuxinxi\",\"menu\":\"服务信息\",\"menuJump\":\"列表\",\"tableName\":\"fuwuxinxi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"服务预约统计\",\"首页总数\",\"首页统计\",\"指派\"],\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"查看\",\"服务预约统计\",\"首页总数\",\"首页统计\"],\"classname\":\"fuwuyuyue\",\"menu\":\"服务预约\",\"menuJump\":\"列表\",\"tableName\":\"fuwuyuyue\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\",\"查看评论\"],\"classname\":\"fuwujilu\",\"menu\":\"服务记录\",\"menuJump\":\"列表\",\"tableName\":\"fuwujilu\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"服务完成统计\",\"首页总数\",\"首页统计\",\"记录\"],\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"查看\",\"记录\",\"服务完成统计\",\"首页总数\",\"首页统计\"],\"classname\":\"fuwudingdan\",\"menu\":\"服务订单\",\"menuJump\":\"列表\",\"tableName\":\"fuwudingdan\"}],\"fontClass\":\"icon-common46\",\"menu\":\"服务信息管理\",\"unicode\":\"&#xef3d;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\"],\"classname\":\"jinjijiuyuan\",\"menu\":\"紧急救援\",\"menuJump\":\"列表\",\"tableName\":\"jinjijiuyuan\"}],\"fontClass\":\"icon-common50\",\"menu\":\"紧急求助管理\",\"unicode\":\"&#xef96;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"查看\",\"新增\"],\"classname\":\"forum\",\"menu\":\"论坛交流\",\"menuJump\":\"列表\",\"tableName\":\"forum\"}],\"menu\":\"论坛交流\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\"],\"classname\":\"exampaper\",\"menu\":\"试卷列表\",\"menuJump\":\"12\",\"tableName\":\"exampaper\"}],\"menu\":\"考试管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\"],\"classname\":\"news\",\"menu\":\"活动通知\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"参加\"],\"classname\":\"wenyuhuodong\",\"menu\":\"文娱活动\",\"menuJump\":\"列表\",\"tableName\":\"wenyuhuodong\"}],\"menu\":\"文娱活动管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"查看\"],\"classname\":\"jiankangzhishiwenzhang\",\"menu\":\"健康知识文章\",\"menuJump\":\"列表\",\"tableName\":\"jiankangzhishiwenzhang\"}],\"menu\":\"健康知识文章管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"查看\",\"预约\"],\"classname\":\"fuwuxinxi\",\"menu\":\"服务信息\",\"menuJump\":\"列表\",\"tableName\":\"fuwuxinxi\"}],\"menu\":\"服务信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\"],\"classname\":\"jiankangkecheng\",\"menu\":\"健康课程\",\"menuJump\":\"列表\",\"tableName\":\"jiankangkecheng\"}],\"menu\":\"健康课程管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\"],\"classname\":\"anquanjiankong\",\"menu\":\"安全监控\",\"menuJump\":\"列表\",\"tableName\":\"anquanjiankong\"}],\"menu\":\"安全监控管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"pathName\":\"gongzuorenyuan\",\"roleName\":\"工作人员\",\"tableName\":\"gongzuorenyuan\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `introduction` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='活动通知';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (1,'2025-03-15 17:38:10','余生，愿你活出自己的精彩','曾几何时，为了让自己显得合群，选择去做自己不喜欢的事;为了讨好喜欢的人，一次次地委屈自己;甚至，为了陌生人的一个眼神，就陷入了深深的自我怀疑。','file/newsPicture1.jpg','可是，这样小心翼翼的你，一定很累吧。你以为照顾了所有人的想法，就能得到他们的喜欢;你以为逼着自己合群，就能真的合群。直到后来才发现，在日复一日对自己的为难中，你逐渐弄丢了真实的自己.\n殊不知，人生在世，最不值得的事情，就是在别人的眼光中，迷失自己。其实，正如世界上没有十全十美的人，你也同样无法做到让每个人满意。\n世上没有不快乐的人，只有不肯让自己快乐的心。有一句话说:\n如果一段关系让你变得卑微，你可以选择抽身离去;如果一个人总是让你悲伤哭泣，你要学会放手。\n始终相信，每个人最初的样子，都是最美好的。真正喜欢你的人，会喜欢你原来的样子:真正爱你的从来不需要你的委曲求全。\n后半生，请把身上的枷锁，全部解除。去做喜欢的事，去听自己内心的声音。你会发现，这世上没有什么事情比活出自己更加幸福。\n要相信，真实的自己亦是一道风景线。你若盛开，清风自来。愿你此生尽兴，不负韶华，'),(2,'2025-03-15 17:38:10','岁月无常，好好珍惜','常听到这样的话，如果一切可以重新开始，我一定改掉任性，学会坚持，如果有下辈子，我一定好好珍惜，不会再弄丢原本属于自己的幸福。','file/newsPicture2.jpg','然而，世上有很多事情没有再来一次的机会，一旦错失就意味着无法弥补，正如人与人之间，有的只是一世的缘分，一旦转身，就意味着再无可能。\n这一生只活一次，有些人也只爱一回。\n所以，在拥有时就好好把握，对于来世，可以适当憧憬，但不要一昧去幻想，活着，唯有珍惜身边做好眼前事，才能让明天少一些遗憾。人，\n既然有幸来到这个世上，那就要努力把这辈子活好。岁月其实远没有想象中的那么漫长，若是能爱就好好爱，别让说好相伴一生的人，中途散走;若是当下能相知相守，就别去等待虚无缥缈的未来。\n就像一位网友留言说的:我从来不去期待下辈子，我要的只有今生，世事无常，来世是怎样的光景，谁都无法预知。对我来说，在有限的时光里，善待爱自己及自己爱的人，用心珍惜相聚的每一时刻，努力过好当下就足够了。\n时光匆匆，韶华似水，每个人都只有这短暂的一生。\n有些事，如果喜欢就坚定努力的去做，有些人，如果爱就真诚用心地去爱，别幻想着重来，别总是寄希望于下辈子。\n下辈子，彼此也许再也不会遇见，就算遇见了，谁还会记得谁，今生相互承诺的两个人，来生也许相见不相识。\n想起之前看过的一句话:人生没有假如，我们没有来世，下辈子，你我也许只是大千世界里互不相识的两个陌生人。\n的确，生命只有一次，今生有幸相遇的人，下辈子不一定能遇见，就算能遇见，谁能把谁陪伴，谁又是谁的谁?\n余生不长，趁着岁月未老，好好珍惜这辈子的缘分吧，别等到失去了才悔不该当初。'),(3,'2025-03-15 17:38:10','与其背着烦恼活，不如带着美好过','一直觉得，感情里，无疾而终并不可怕，可怕的是结束后，你还抱着回忆不肯放;岁月中，失去并不可怕，可怕的是失去后，你还揪着曾经不肯忘。\n有些事，明知道不应该继续，却始终没有转身的勇气;有些人，明知道已经成为过去，却还是舍不得放手;有时候，明知道纠缠于往事旧人只会徒增伤悲，却仍然执着的去回忆，去留恋。','file/newsPicture3.jpg','人生短短几十年，为什么要蹉跎浪费在无可挽回的失去上，为什么不酒脱一点，看开一点，活得轻松快乐一点。\n这世间，没有谁的人生是十全十美的，总要面对一些离别，总要经历一些失去，如果总对身边的一切执念太深，只会越活越累。\n时间不停向前，人也不可避免的要向前看。面对一些不如意、不顺心的事，该放的就放，该忘的就忘，别总把自己困在失败的悲伤中。\n生而为人，放不是无能，而是一种洒脱，忘更不是懦弱，而是一种智慧。\n在来去匆匆，聚散不定的现实里，放下不属于自己的感情，才能有新的开始，忘记心中的烦恼，才能收获愉快的心情。\n所以，有些离开的人，该放就放下吧，一直念念不忘，伤害的是自己，有些烦心事，该忘就忘了吧一直耿耿于怀，痛苦的是自己。\n-辈子本就不长，何必让自己活得那么累，过去的情就让它过去，别再留恋，想不通的事就算了，别再纠结。\n人生的旅途，总有些事让人烦，总有些情让人伤。只有学会忘记过往的不如意，忘记一些不必要的烦恼，以轻盈的身心重新出发，才不会被旧人旧事所累。\n记得，每个人心灵的空间都是有限的，当装多了纠结与伤感，就装不下自在与欢快了。要想日子过得简单轻松一点，就要懂得放下执念，忘掉痛苦，清除伤。'),(4,'2025-03-15 17:38:10','理想很丰满，现实很骨感','游戏里的你帅气无比，乘风御剑，通关杀敌无所不能，你满足于那其中的成就感，你满足于通关的畅快淋漓。','file/newsPicture4.jpg','年轻人，可那毕竟不是现实，理想很丰满，现实很骨感这不是玩笑，你不走出来，怎么会知\n你真的想等到某天喜欢上一个姑娘时，才去纠结咖啡钱电影钱你要如何与爸妈张口，才去苦恼为她买礼物你要怎样省吃俭用节衣缩食?\n你没有挥金如土的.魄力，没有殷实的家境，没有既定的光芒锦绣的前程，二十出头的年纪，你不努力，你想拿什么报答那个在你身边用最好的青春陪伴你的姑娘?你又拿什么报答含辛茹苦养育你这么多年的父母?\n生活不是游戏，不会给你那么多反复再来的机会，青春年少风华正茂，年轻人，你不努力，你想指望什么?\n年轻人，走出来奋斗吧!累也好苦也罢。如果你现在对自己各种放纵，你指望以后你用什么条件来放松?\n年轻人，你要努力赚钱，为了自己，也为了你爸妈。为了他们在以后逛商场的时候，可以给自己买东西像给你买东西一样毫不犹豫。为了他们可以在同老友谈起你时可以一脸安详，而不是想着，这个月，儿子交了房租还有钱吃饭么。我们这个年龄的人，已经像吸血鬼一样巴着父母活了二十多年了，还真的要继续吸着他们的血活下去么?\n年轻人，停止期望凡事简单容易。如果总是挑简单的事情做，那你永远成不了大器，生活总会在始料不及时考验你，所以你必须挑战困难，保持坚强，世上任何值得拥有的东西都需要付诸努力，勤奋与自律，倘若自甘平庸，那你就会变得庸碌无为。\n年轻人，与我们一起，挑战一下自己，拥抱一下梦想。你想要的生活，跳起来，一定够得到!'),(5,'2025-03-15 17:38:10','理想是一种精神上的追求','如果前方是一片黑暗，理想是否会黯淡?黑暗终究不能限制理想的步伐，只是需要时间。','file/newsPicture5.jpg','是否会撕裂黑暗的结界?给理想一点时间，是否会完成理想的目标?太多时候，黑给黑暗一缕曙光，暗限制了理想的脚步，时间成了撕裂黑暗的曙光。社会的压抑，未知的迷茫，甚至是事实的打击，都成了所谓的黑暗。\n理想应该是一种精神上的追求，一种我们内心深处的渴望。也许理想的种类太多，不一样的人也有不一样的理想。但唯一的共同点就是我们在追求，追求自己精神上亦或是心中的目标。但总是不尽人意，一来存在太多不确定因素，二来时间还不够。理想并不是一而就的空话。\n想过放弃，因为理想与现实的差距。但又不想放弃，因为理想是精神上的追求心中的渴望。纠结了太多，却是否想过在纠结的时候，已经选择了错过。被刻意选择的错过是什么?是路过。我们在不经意间路过了多少理想，只是因为纠结。如果坚定自己的理想，用时间去行动，是否会少几次刻意的错过:-次，与一位朋友谈到如何乐观，然后追求理想。朋友想了一会儿，给我的回答是正能量与时间。他说，想要乐观就要不断给自己正能量。事物有阴阳两面，如果阳代表乐观，那在我们看待一件事时要看阳面千万别看阴面。这样自己不会消极，某种程度上来说就是一种正能量。想要追求理想，务必要花费时间。正如没有风平浪静的大海，想要追求理想，要时间。给理想一点时间，让自己去追求，不顾切的追求。\n点点滴滴的小事构成了我们的生活，点点滴滴的努力给理想铺平了路。每一次小成功都为理想迈进了一步。每一次失败，都告诉我们一些教训，反方向来说为下一次成功提供了经验。不要觉得失败是可怕的，长远来看，正是失败才有了成功。\n时间在流逝。如果安于现状，就会乐不思。理想需要时间不代表我们可以挥霍，我们能做的是珍惜时间，去为理想拼搏。\n间接意义上讲，理想的时间是我们的努力。\n如果正在路上，一直任性向前走，忘记时间不回头。'),(6,'2025-03-15 17:38:10','人生如梦，梦想是帆','人生如梦，梦想是帆，每个人都有一个只属于自己的梦，但我们同属一个国家，所以每个人的梦又与国家的兴衰荣辱紧密相连。先哲顾炎武曾说:天下兴亡，匹夫有责。只有国家好，大家才能好。','file/newsPicture6.jpg','我依然清楚的记得:\n当甲午战争战败，日寇无礼踏破中国的门户;当八国联军侵入北京，无情掠夺中国的财产:当七七事变发生，中国的老人、妇孺被残忍杀害的时候，我在想那时中国的梦是怎样的!\n我虽不曾亲眼看到，但那却是铁一般的事实。因为从老人们那深邃的眼神中可以感到无尽的愤懑;从他们干瘪的脸颊可以看到深情的泪水，从他们嘹亮的军歌中可以想到那奋勇杀敌时的豪迈;从他们激昂话语中听到那誓要捍卫家园振兴中华的誓言。作为新一代青年的我们难道不应该树立远大的理想，付之以踏实的行动，去继承先辈们的使命。去实现中华民族的伟大崛起和复兴吗?\n有梦才能使中国繁荣!\n在改革开放以来中国取得了一系列的可以载入中国史册的成就。香港、澳门的回归，经济特区的建立，使中国成为发展国家中的经济大国，科技先进国和军事强国。当中国成功举办奥运的时候，当神九飞天的时候，当蛟龙入海的时候，当航母下水的时候，当莫言荣获诺贝尔文学奖的时候。我相信每个人都感觉到了无比的自豪。但是现在的中国与其他发达国家还有很大差距。作为新一代的我们，难道不应该志存高远吗?\n我想有的人会说，我们的力量是有限的。的确个人的力量很渺小，但是中国梦就是因一个个微不足道的个人的梦一直汇集、汇集，然后凝聚成的一个巨大的梦。冯至在《十四行诗》中写道，我们准备着，深深领受，那些意想不到的奇迹，在漫长的岁月里，忽然有彗星的出现，狂风乍起。\n梦想是美丽的，它是美的期望;梦想是阳光的，它使人由浮躁走向踏实;梦想是充满力量的，它可以激发人身体里无限的潜能。我们期盼的是国泰民安、经济发展、政治清明、文化繁荣、社会和谐、生态良\n好、公平正义。这才是中国人伟大的梦'),(7,'2025-03-15 17:38:10','若月亮没来-王宇宙Leto，乔浚丞','《若月亮没来(若是月亮还没来)》是王宇宙Leto，乔浚丞演唱的歌曲，于2024年1月22日上线发行。','file/newsPicture7.jpg','风吹过山 船靠了岸  风光呀 一点点看  我走向北 你去往南\n故事呀 一篇篇翻  好烦 又加班到很晚  你搭上空荡的 地铁已是末班\n好烦 很爱却要分开  恋爱谈不明白  好烦 接近理想好难 却又还很不甘\n如何拥抱平淡  如果 最难得到圆满  不如选择坦然 若是月亮还没来\n路灯也可照窗台  照着白色的山茶花微微开  若是晨风还没来\n晚风也可吹入怀  吹着那一地树影温柔摇摆  你总以为你不够好\n不够苗条和美貌  可是完美谁能达到  做你自己就很好\n烦恼烦恼拥有太少  没有房车没有钞票  可爱你的人永远会 \n把你当做心尖珍宝  我也懂大多数的时候  你只想逃离这世界\n我也懂太多的情绪在  一个人失眠的深夜 你可以是悲伤或者埋怨\n但请不要放弃明天  这一直灰暗的世界  我想看见你的笑脸\n若是月亮还没来  路灯也可照窗台  照着白色的山茶花微微开\n若是晨风还没来  晚风也可吹入怀  吹着那一地树影温柔摇摆\n若是月亮还没来  路灯也可照窗台  照着白色的山茶花微微开\n若是晨风还没来  晚风也可吹入怀  吹着那一地树影温柔摇摆\n李哲今年1月份创作了《若月亮没来》这首歌。随着歌曲的热度不断上升，约他写歌的人越来越多，他的工作变得更加繁忙。\n近年来，李哲凭借对音乐的热爱和不懈的努力，创作了几百首音乐作品，其中不乏广为人知的佳作，例如王栎鑫的《一个人》、何赛飞与叶炫清在央视演唱的《木兰诗》等歌曲，都是由李哲作曲。\n如今，李哲的音乐才华和努力得到了业界的广泛认可，他的音乐作品多次登上各大音乐平台的热歌榜，成为备受瞩目的新生代音乐人。现在，走在街头、坐在车里，经常会听到自己的作品。看到自己的音乐作品受到如此广泛的喜爱和认可，我感到非常有成就感。李哲笑着说，他会努力创作更多优秀音乐作品，为家乡争光。'),(8,'2025-03-15 17:38:10','-米阳光传递一份温暖','黑暗中跌倒，坚强里苦笑。只是因为青春还在，所以梦想一直在路上。当年华未曾老去，青春没有散场，留给幽暗的岁月，还有几分值得珍藏?孤独无助时、伤心难过时总爱恣意挥霍愤怒。伤了、痛了原本以为就都结束了;可是心里还不甘愿放弃，就只为一个理由，有梦想的人永不孤单。','file/newsPicture8.jpg','放进去了的青春，走不出来的悲伤却总是给年少时的我们留下太多无法割舍的情怀。记录岁月的足迹，聆听时光的故事。然轻吟浅唱出，青春嘉年华。\n故事里总会有，那些太多感慨于时间的无情，太多对往事的追忆，太多的太多，而今刻在了心里也停泻在了流年里。一段无法抹去的回忆，也只不过是一场烟火燃放的瞬间，却也一辈子在脑海里兜兜转转。很是怀念那些相遇的日子，邂逅了幸福也留在了时间轨迹里。时而想起，那些曾肩并肩奋斗的日子，那些写满感动与快乐的岁月。\n如今，我们似乎渐行渐远，彼此奋斗着青春的轮回。渐渐的，我们都长大了，时间改变了我们时刻分享彼此快乐与不快乐的习惯，青春的渐逝，岁月的更迭让我们变得都不再联系，身边的朋友也越来越少;那些欢笑，那些幸福的流年也随着我们的陌生而变得更加奢侈。也许多年以后，我们都有了自己的朋友，有了自己关心的人。那时，我们再细数那些癫狂在你生命里一辈子的记忆故事，蓦然发现一切都停留在了回忆里。'),(9,'2025-03-15 17:38:10','自己的路自己走，自己的心自己懂','岛上书店》中有句话:每个人的生命里，都有最艰难的那一年，将人生变得美好而辽阔。\n你有没有经历过那么一年，在走过的岁月中跋涉得异常艰难困苦，却仍无法灭前行的勇气。哪怕所有人都极力劝阻，也要不甘心地试一试;哪怕前方已没有道路，却还在坚定前行;哪怕再看不到任何希望，也要竭尽全力地为自己争取一个机会。','file/newsPicture9.jpg','你开始不动声色的扮演着一个大人，经历着生活日复一日的打。\n每天醒在天还没亮的五六点，挤过早高峰的地下铁，面对成山的工作，加班到深夜倒下就睡更成为了日常，还要应付各色的人际关系，逐渐开始接受努力也不一定有回报的道理。\n这段日子也许很长，但你没有放弃对生活的信心，始终相信人生总会变得一帆风顺，更坚信每件事的最后都会有一个好的结局，如果不是，说明还没到最后。\n于是你树立新的目标，让这一年的奔波更有方向。\n虽然永远无法预料明天是晴是雨，也无法预知你在乎的人是否还在身边，你一直以来的坚持究竟能换来什么。\n但你能决定的是，今天有没有备好雨伞，有没有好好爱人以及是否为自己追求的理想拼尽全力。\n永远不要只看见前方路途遥远而忘了从前的自己坚持了多久才走到了这里，\n今天拼尽全力虽然艰辛万分，在未来都将成为落在你身上的礼物。'),(10,'2025-03-15 17:38:10','愿你有明天可奔赴，有过往可回头','此去经年，用一张离家的车票，换一段有故事可说的人生。\n大概就是那时候怀揣着梦想，背上了行囊，一腔热血决定远行的你。独自拎着一只行李箱，背着双肩包在深夜抵达一个陌生的城市，站在人潮涌动的车站出口，望着宽敞公路上车水马龙的喧嚣，城市里亮如白昼的繁华。','file/newsPicture10.jpg','这世界上的人们都活的匆匆忙忙，每个人看起来都很焦虑，每个人都有自己的苦楚，却往往找不到人可以诉说。也许你的倾诉，对别人来说是一种打扰，而且别人没经历过你的经历，所以无法体会你的心情。我们总是在心情不好的时候拿着手机，翻翻通讯录，然后再默默放下手机，压住心中那股想要找人说说话的想法。\n等到低落的情绪慢慢有些好转，才开始明白，人这一生，无论是什么样的路，都是自己的选择，冲动也好，深思熟虑也罢，自己选的路，不管多难，都要自己走下去。心中的感受，不管是复杂还是简单，都只能自己来懂，别人帮不了你，也安慰不了你，顶多给你一些无济于事的劝告，最后还得靠自己想开。你选的幸福，你自己享受;你选的眼泪，你自己来流，生活就是如此，自己的路，自己走;自己的心，自己懂。');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paibanxinxi`
--

DROP TABLE IF EXISTS `paibanxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `paibanxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工号',
  `gongzuorenyuan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作人员',
  `riqi` date DEFAULT NULL COMMENT '日期',
  `banci` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '班次',
  `shangbanshijian` datetime DEFAULT NULL COMMENT '上班时间',
  `xiabanshijian` datetime DEFAULT NULL COMMENT '下班时间',
  `beizhu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='排班信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paibanxinxi`
--

LOCK TABLES `paibanxinxi` WRITE;
/*!40000 ALTER TABLE `paibanxinxi` DISABLE KEYS */;
INSERT INTO `paibanxinxi` VALUES (1,'2025-03-15 17:38:11','工号1','工作人员1','2025-03-16','早班','2025-03-16 01:38:11','2025-03-16 01:38:11','备注1'),(2,'2025-03-15 17:38:11','工号2','工作人员2','2025-03-16','早班','2025-03-16 01:38:11','2025-03-16 01:38:11','备注2'),(3,'2025-03-15 17:38:11','工号3','工作人员3','2025-03-16','早班','2025-03-16 01:38:11','2025-03-16 01:38:11','备注3'),(4,'2025-03-15 17:38:11','工号4','工作人员4','2025-03-16','早班','2025-03-16 01:38:11','2025-03-16 01:38:11','备注4'),(5,'2025-03-15 17:38:11','工号5','工作人员5','2025-03-16','早班','2025-03-16 01:38:11','2025-03-16 01:38:11','备注5'),(6,'2025-03-15 17:38:11','工号6','工作人员6','2025-03-16','早班','2025-03-16 01:38:11','2025-03-16 01:38:11','备注6'),(7,'2025-03-15 17:38:11','工号7','工作人员7','2025-03-16','早班','2025-03-16 01:38:11','2025-03-16 01:38:11','备注7'),(8,'2025-03-15 17:38:11','工号8','工作人员8','2025-03-16','早班','2025-03-16 01:38:11','2025-03-16 01:38:11','备注8'),(9,'2025-03-15 17:38:11','工号9','工作人员9','2025-03-16','早班','2025-03-16 01:38:11','2025-03-16 01:38:11','备注9'),(10,'2025-03-15 17:38:11','工号10','工作人员10','2025-03-16','早班','2025-03-16 01:38:11','2025-03-16 01:38:11','备注10');
/*!40000 ALTER TABLE `paibanxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peixunwancheng`
--

DROP TABLE IF EXISTS `peixunwancheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `peixunwancheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题',
  `peixunfangxiang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '培训方向',
  `peixunneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '培训内容',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `gonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工号',
  `gongzuorenyuan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作人员',
  `wanchengshijian` datetime DEFAULT NULL COMMENT '完成时间',
  `peixunxiaoguo` longtext COLLATE utf8mb4_unicode_ci COMMENT '培训效果',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='培训完成';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peixunwancheng`
--

LOCK TABLES `peixunwancheng` WRITE;
/*!40000 ALTER TABLE `peixunwancheng` DISABLE KEYS */;
INSERT INTO `peixunwancheng` VALUES (1,'2025-03-15 17:38:11','标题1','培训方向1','培训内容1','2025-03-16 01:38:11','工号1','工作人员1','2025-03-16 01:38:11','培训效果1'),(2,'2025-03-15 17:38:11','标题2','培训方向2','培训内容2','2025-03-16 01:38:11','工号2','工作人员2','2025-03-16 01:38:11','培训效果2'),(3,'2025-03-15 17:38:11','标题3','培训方向3','培训内容3','2025-03-16 01:38:11','工号3','工作人员3','2025-03-16 01:38:11','培训效果3'),(4,'2025-03-15 17:38:11','标题4','培训方向4','培训内容4','2025-03-16 01:38:11','工号4','工作人员4','2025-03-16 01:38:11','培训效果4'),(5,'2025-03-15 17:38:11','标题5','培训方向5','培训内容5','2025-03-16 01:38:11','工号5','工作人员5','2025-03-16 01:38:11','培训效果5'),(6,'2025-03-15 17:38:11','标题6','培训方向6','培训内容6','2025-03-16 01:38:11','工号6','工作人员6','2025-03-16 01:38:11','培训效果6'),(7,'2025-03-15 17:38:11','标题7','培训方向7','培训内容7','2025-03-16 01:38:11','工号7','工作人员7','2025-03-16 01:38:11','培训效果7'),(8,'2025-03-15 17:38:11','标题8','培训方向8','培训内容8','2025-03-16 01:38:11','工号8','工作人员8','2025-03-16 01:38:11','培训效果8'),(9,'2025-03-15 17:38:11','标题9','培训方向9','培训内容9','2025-03-16 01:38:11','工号9','工作人员9','2025-03-16 01:38:11','培训效果9'),(10,'2025-03-15 17:38:11','标题10','培训方向10','培训内容10','2025-03-16 01:38:11','工号10','工作人员10','2025-03-16 01:38:11','培训效果10');
/*!40000 ALTER TABLE `peixunwancheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `popup_remind`
--

DROP TABLE IF EXISTS `popup_remind`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `popup_remind` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '发布人用户ID',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '私人' COMMENT '类型',
  `brief` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `content` longtext COLLATE utf8mb4_unicode_ci COMMENT '内容',
  `remind_time` datetime DEFAULT NULL COMMENT '提醒时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='弹窗提醒';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `popup_remind`
--

LOCK TABLES `popup_remind` WRITE;
/*!40000 ALTER TABLE `popup_remind` DISABLE KEYS */;
INSERT INTO `popup_remind` VALUES (1,'2025-03-15 17:38:11',1,'标题1','私人','简介1','内容1','2025-03-16 01:38:11'),(2,'2025-03-15 17:38:11',2,'标题2','私人','简介2','内容2','2025-03-16 01:38:11'),(3,'2025-03-15 17:38:11',3,'标题3','私人','简介3','内容3','2025-03-16 01:38:11'),(4,'2025-03-15 17:38:12',4,'标题4','私人','简介4','内容4','2025-03-16 01:38:12'),(5,'2025-03-15 17:38:12',5,'标题5','私人','简介5','内容5','2025-03-16 01:38:12'),(6,'2025-03-15 17:38:12',6,'标题6','私人','简介6','内容6','2025-03-16 01:38:12'),(7,'2025-03-15 17:38:12',7,'标题7','私人','简介7','内容7','2025-03-16 01:38:12'),(8,'2025-03-15 17:38:12',8,'标题8','私人','简介8','内容8','2025-03-16 01:38:12'),(9,'2025-03-15 17:38:12',9,'标题9','私人','简介9','内容9','2025-03-16 01:38:12'),(10,'2025-03-15 17:38:12',10,'标题10','私人','简介10','内容10','2025-03-16 01:38:12');
/*!40000 ALTER TABLE `popup_remind` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shebeiweihu`
--

DROP TABLE IF EXISTS `shebeiweihu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shebeiweihu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shebeibianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备编号',
  `shebeimingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备名称',
  `shebeitupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '设备图片',
  `shebeixinghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备型号',
  `shebeiweizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备位置',
  `zhuyishixiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '注意事项',
  `shebeiyongtu` longtext COLLATE utf8mb4_unicode_ci COMMENT '设备用途',
  `shebeixiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '设备详情',
  `gonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工号',
  `gongzuorenyuan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作人员',
  `weihuzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维护状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `shebeibianhao` (`shebeibianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='设备维护';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shebeiweihu`
--

LOCK TABLES `shebeiweihu` WRITE;
/*!40000 ALTER TABLE `shebeiweihu` DISABLE KEYS */;
INSERT INTO `shebeiweihu` VALUES (1,'2025-03-15 17:38:11','1111111111','设备名称1','file/shebeiweihuShebeitupian1.jpg,file/shebeiweihuShebeitupian2.jpg,file/shebeiweihuShebeitupian3.jpg','设备型号1','设备位置1','注意事项1','设备用途1','设备详情1','工号1','工作人员1','已维护'),(2,'2025-03-15 17:38:11','2222222222','设备名称2','file/shebeiweihuShebeitupian2.jpg,file/shebeiweihuShebeitupian3.jpg,file/shebeiweihuShebeitupian4.jpg','设备型号2','设备位置2','注意事项2','设备用途2','设备详情2','工号2','工作人员2','已维护'),(3,'2025-03-15 17:38:11','3333333333','设备名称3','file/shebeiweihuShebeitupian3.jpg,file/shebeiweihuShebeitupian4.jpg,file/shebeiweihuShebeitupian5.jpg','设备型号3','设备位置3','注意事项3','设备用途3','设备详情3','工号3','工作人员3','已维护'),(4,'2025-03-15 17:38:11','4444444444','设备名称4','file/shebeiweihuShebeitupian4.jpg,file/shebeiweihuShebeitupian5.jpg,file/shebeiweihuShebeitupian6.jpg','设备型号4','设备位置4','注意事项4','设备用途4','设备详情4','工号4','工作人员4','已维护'),(5,'2025-03-15 17:38:11','5555555555','设备名称5','file/shebeiweihuShebeitupian5.jpg,file/shebeiweihuShebeitupian6.jpg,file/shebeiweihuShebeitupian7.jpg','设备型号5','设备位置5','注意事项5','设备用途5','设备详情5','工号5','工作人员5','已维护'),(6,'2025-03-15 17:38:11','6666666666','设备名称6','file/shebeiweihuShebeitupian6.jpg,file/shebeiweihuShebeitupian7.jpg,file/shebeiweihuShebeitupian8.jpg','设备型号6','设备位置6','注意事项6','设备用途6','设备详情6','工号6','工作人员6','已维护'),(7,'2025-03-15 17:38:11','7777777777','设备名称7','file/shebeiweihuShebeitupian7.jpg,file/shebeiweihuShebeitupian8.jpg,file/shebeiweihuShebeitupian9.jpg','设备型号7','设备位置7','注意事项7','设备用途7','设备详情7','工号7','工作人员7','已维护'),(8,'2025-03-15 17:38:11','8888888888','设备名称8','file/shebeiweihuShebeitupian8.jpg,file/shebeiweihuShebeitupian9.jpg,file/shebeiweihuShebeitupian10.jpg','设备型号8','设备位置8','注意事项8','设备用途8','设备详情8','工号8','工作人员8','已维护'),(9,'2025-03-15 17:38:11','9999999999','设备名称9','file/shebeiweihuShebeitupian9.jpg,file/shebeiweihuShebeitupian10.jpg,file/shebeiweihuShebeitupian11.jpg','设备型号9','设备位置9','注意事项9','设备用途9','设备详情9','工号9','工作人员9','已维护'),(10,'2025-03-15 17:38:11','11111111110','设备名称10','file/shebeiweihuShebeitupian10.jpg,file/shebeiweihuShebeitupian11.jpg,file/shebeiweihuShebeitupian12.jpg','设备型号10','设备位置10','注意事项10','设备用途10','设备详情10','工号10','工作人员10','已维护'),(11,'2025-03-15 17:42:52','1742060556530','213','file/1742060561316.jpeg','21312','123123','123123','123123','<p>123123213123</p>','3','王强','已维护');
/*!40000 ALTER TABLE `shebeiweihu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shebeixinxi`
--

DROP TABLE IF EXISTS `shebeixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shebeixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shebeibianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备编号',
  `shebeimingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备名称',
  `shebeitupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '设备图片',
  `shebeixinghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备型号',
  `shebeiweizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备位置',
  `zhuyishixiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '注意事项',
  `shebeiyongtu` longtext COLLATE utf8mb4_unicode_ci COMMENT '设备用途',
  `shebeixiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '设备详情',
  `shiyongzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '使用状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `shebeibianhao` (`shebeibianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='设备信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shebeixinxi`
--

LOCK TABLES `shebeixinxi` WRITE;
/*!40000 ALTER TABLE `shebeixinxi` DISABLE KEYS */;
INSERT INTO `shebeixinxi` VALUES (1,'2025-03-15 17:38:11','1111111111','设备名称1','file/shebeixinxiShebeitupian1.jpg,file/shebeixinxiShebeitupian2.jpg,file/shebeixinxiShebeitupian3.jpg','设备型号1','设备位置1','注意事项1','设备用途1','设备详情1','使用中'),(2,'2025-03-15 17:38:11','2222222222','设备名称2','file/shebeixinxiShebeitupian2.jpg,file/shebeixinxiShebeitupian3.jpg,file/shebeixinxiShebeitupian4.jpg','设备型号2','设备位置2','注意事项2','设备用途2','设备详情2','使用中'),(3,'2025-03-15 17:38:11','3333333333','设备名称3','file/shebeixinxiShebeitupian3.jpg,file/shebeixinxiShebeitupian4.jpg,file/shebeixinxiShebeitupian5.jpg','设备型号3','设备位置3','注意事项3','设备用途3','设备详情3','使用中'),(4,'2025-03-15 17:38:11','4444444444','设备名称4','file/shebeixinxiShebeitupian4.jpg,file/shebeixinxiShebeitupian5.jpg,file/shebeixinxiShebeitupian6.jpg','设备型号4','设备位置4','注意事项4','设备用途4','设备详情4','使用中'),(5,'2025-03-15 17:38:11','5555555555','设备名称5','file/shebeixinxiShebeitupian5.jpg,file/shebeixinxiShebeitupian6.jpg,file/shebeixinxiShebeitupian7.jpg','设备型号5','设备位置5','注意事项5','设备用途5','设备详情5','使用中'),(6,'2025-03-15 17:38:11','6666666666','设备名称6','file/shebeixinxiShebeitupian6.jpg,file/shebeixinxiShebeitupian7.jpg,file/shebeixinxiShebeitupian8.jpg','设备型号6','设备位置6','注意事项6','设备用途6','设备详情6','使用中'),(7,'2025-03-15 17:38:11','7777777777','设备名称7','file/shebeixinxiShebeitupian7.jpg,file/shebeixinxiShebeitupian8.jpg,file/shebeixinxiShebeitupian9.jpg','设备型号7','设备位置7','注意事项7','设备用途7','设备详情7','使用中'),(8,'2025-03-15 17:38:11','8888888888','设备名称8','file/shebeixinxiShebeitupian8.jpg,file/shebeixinxiShebeitupian9.jpg,file/shebeixinxiShebeitupian10.jpg','设备型号8','设备位置8','注意事项8','设备用途8','设备详情8','使用中'),(9,'2025-03-15 17:38:11','9999999999','设备名称9','file/shebeixinxiShebeitupian9.jpg,file/shebeixinxiShebeitupian10.jpg,file/shebeixinxiShebeitupian11.jpg','设备型号9','设备位置9','注意事项9','设备用途9','设备详情9','使用中'),(10,'2025-03-15 17:38:11','11111111110','设备名称10','file/shebeixinxiShebeitupian10.jpg,file/shebeixinxiShebeitupian11.jpg,file/shebeixinxiShebeitupian12.jpg','设备型号10','设备位置10','注意事项10','设备用途10','设备详情10','使用中'),(11,'2025-03-15 17:42:46','1742060556530','213','file/1742060561316.jpeg','21312','123123','123123','123123','<p>123123213123</p>','置闲');
/*!40000 ALTER TABLE `shebeixinxi` ENABLE KEYS */;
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
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `syslog`
--

DROP TABLE IF EXISTS `syslog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `syslog` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `operation` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户操作',
  `method` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '请求方法',
  `params` longtext COLLATE utf8mb4_unicode_ci COMMENT '请求参数',
  `time` bigint(20) DEFAULT NULL COMMENT '请求时长(毫秒)',
  `ip` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'ip地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='操作日志';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `syslog`
--

LOCK TABLES `syslog` WRITE;
/*!40000 ALTER TABLE `syslog` DISABLE KEYS */;
/*!40000 ALTER TABLE `syslog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `systemintro`
--

DROP TABLE IF EXISTS `systemintro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `systemintro` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `subtitle` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '副标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `picture1` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片1',
  `picture2` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片2',
  `picture3` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='网站介绍';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `systemintro`
--

LOCK TABLES `systemintro` WRITE;
/*!40000 ALTER TABLE `systemintro` DISABLE KEYS */;
INSERT INTO `systemintro` VALUES (1,'2025-03-15 17:38:10','网站介绍','WEBSITE INTRODUCTION','山川湖海，风雨雷电，花鸟虫鱼，这些都是大自然的奇妙造物，也是我们生命中最美好的遇见。在万籁俱寂的雪夜里，深邃>的星空映入眼帘，让我感受到生命的无限广阔与深沉；在烈日炎炎的夏日里，那炽热的阳光照射在身上，让我感受到生命的多彩与活力。','file/systemintroPicture1.jpg','file/systemintroPicture2.jpg','file/systemintroPicture3.jpg');
/*!40000 ALTER TABLE `systemintro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tanshianpai`
--

DROP TABLE IF EXISTS `tanshianpai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tanshianpai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `tanshishijian` date DEFAULT NULL COMMENT '探视时间',
  `liqushijian` date DEFAULT NULL COMMENT '离去时间',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `tanshididian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '探视地点',
  `tanshineirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '探视内容',
  `tanshianpai` longtext COLLATE utf8mb4_unicode_ci COMMENT '探视安排',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='探视安排';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tanshianpai`
--

LOCK TABLES `tanshianpai` WRITE;
/*!40000 ALTER TABLE `tanshianpai` DISABLE KEYS */;
INSERT INTO `tanshianpai` VALUES (1,'2025-03-15 17:38:11','用户1','姓名1','2025-03-16','2025-03-16','老人1','老人姓名1','探视地点1','探视内容1','探视安排1'),(2,'2025-03-15 17:38:11','用户2','姓名2','2025-03-16','2025-03-16','老人2','老人姓名2','探视地点2','探视内容2','探视安排2'),(3,'2025-03-15 17:38:11','用户3','姓名3','2025-03-16','2025-03-16','老人3','老人姓名3','探视地点3','探视内容3','探视安排3'),(4,'2025-03-15 17:38:11','用户4','姓名4','2025-03-16','2025-03-16','老人4','老人姓名4','探视地点4','探视内容4','探视安排4'),(5,'2025-03-15 17:38:11','用户5','姓名5','2025-03-16','2025-03-16','老人5','老人姓名5','探视地点5','探视内容5','探视安排5'),(6,'2025-03-15 17:38:11','用户6','姓名6','2025-03-16','2025-03-16','老人6','老人姓名6','探视地点6','探视内容6','探视安排6'),(7,'2025-03-15 17:38:11','用户7','姓名7','2025-03-16','2025-03-16','老人7','老人姓名7','探视地点7','探视内容7','探视安排7'),(8,'2025-03-15 17:38:11','用户8','姓名8','2025-03-16','2025-03-16','老人8','老人姓名8','探视地点8','探视内容8','探视安排8'),(9,'2025-03-15 17:38:11','用户9','姓名9','2025-03-16','2025-03-16','老人9','老人姓名9','探视地点9','探视内容9','探视安排9'),(10,'2025-03-15 17:38:11','用户10','姓名10','2025-03-16','2025-03-16','老人10','老人姓名10','探视地点10','探视内容10','探视安排10');
/*!40000 ALTER TABLE `tanshianpai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '管理员' COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2025-03-15 17:38:12','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weihuwancheng`
--

DROP TABLE IF EXISTS `weihuwancheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weihuwancheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shebeibianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备编号',
  `shebeimingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备名称',
  `shebeitupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '设备图片',
  `shebeixinghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备型号',
  `shebeiweizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备位置',
  `zhuyishixiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '注意事项',
  `shebeiyongtu` longtext COLLATE utf8mb4_unicode_ci COMMENT '设备用途',
  `shebeixiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '设备详情',
  `gonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工号',
  `gongzuorenyuan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作人员',
  `weihushijian` datetime DEFAULT NULL COMMENT '维护时间',
  `weihuneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '维护内容',
  `weihubaogao` longtext COLLATE utf8mb4_unicode_ci COMMENT '维护报告',
  PRIMARY KEY (`id`),
  UNIQUE KEY `shebeibianhao` (`shebeibianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='维护完成';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weihuwancheng`
--

LOCK TABLES `weihuwancheng` WRITE;
/*!40000 ALTER TABLE `weihuwancheng` DISABLE KEYS */;
INSERT INTO `weihuwancheng` VALUES (1,'2025-03-15 17:38:11','1111111111','设备名称1','file/weihuwanchengShebeitupian1.jpg,file/weihuwanchengShebeitupian2.jpg,file/weihuwanchengShebeitupian3.jpg','设备型号1','设备位置1','注意事项1','设备用途1','设备详情1','工号1','工作人员1','2025-03-16 01:38:11','维护内容1','维护报告1'),(2,'2025-03-15 17:38:11','2222222222','设备名称2','file/weihuwanchengShebeitupian2.jpg,file/weihuwanchengShebeitupian3.jpg,file/weihuwanchengShebeitupian4.jpg','设备型号2','设备位置2','注意事项2','设备用途2','设备详情2','工号2','工作人员2','2025-03-16 01:38:11','维护内容2','维护报告2'),(3,'2025-03-15 17:38:11','3333333333','设备名称3','file/weihuwanchengShebeitupian3.jpg,file/weihuwanchengShebeitupian4.jpg,file/weihuwanchengShebeitupian5.jpg','设备型号3','设备位置3','注意事项3','设备用途3','设备详情3','工号3','工作人员3','2025-03-16 01:38:11','维护内容3','维护报告3'),(4,'2025-03-15 17:38:11','4444444444','设备名称4','file/weihuwanchengShebeitupian4.jpg,file/weihuwanchengShebeitupian5.jpg,file/weihuwanchengShebeitupian6.jpg','设备型号4','设备位置4','注意事项4','设备用途4','设备详情4','工号4','工作人员4','2025-03-16 01:38:11','维护内容4','维护报告4'),(5,'2025-03-15 17:38:11','5555555555','设备名称5','file/weihuwanchengShebeitupian5.jpg,file/weihuwanchengShebeitupian6.jpg,file/weihuwanchengShebeitupian7.jpg','设备型号5','设备位置5','注意事项5','设备用途5','设备详情5','工号5','工作人员5','2025-03-16 01:38:11','维护内容5','维护报告5'),(6,'2025-03-15 17:38:11','6666666666','设备名称6','file/weihuwanchengShebeitupian6.jpg,file/weihuwanchengShebeitupian7.jpg,file/weihuwanchengShebeitupian8.jpg','设备型号6','设备位置6','注意事项6','设备用途6','设备详情6','工号6','工作人员6','2025-03-16 01:38:11','维护内容6','维护报告6'),(7,'2025-03-15 17:38:11','7777777777','设备名称7','file/weihuwanchengShebeitupian7.jpg,file/weihuwanchengShebeitupian8.jpg,file/weihuwanchengShebeitupian9.jpg','设备型号7','设备位置7','注意事项7','设备用途7','设备详情7','工号7','工作人员7','2025-03-16 01:38:11','维护内容7','维护报告7'),(8,'2025-03-15 17:38:11','8888888888','设备名称8','file/weihuwanchengShebeitupian8.jpg,file/weihuwanchengShebeitupian9.jpg,file/weihuwanchengShebeitupian10.jpg','设备型号8','设备位置8','注意事项8','设备用途8','设备详情8','工号8','工作人员8','2025-03-16 01:38:11','维护内容8','维护报告8'),(9,'2025-03-15 17:38:11','9999999999','设备名称9','file/weihuwanchengShebeitupian9.jpg,file/weihuwanchengShebeitupian10.jpg,file/weihuwanchengShebeitupian11.jpg','设备型号9','设备位置9','注意事项9','设备用途9','设备详情9','工号9','工作人员9','2025-03-16 01:38:11','维护内容9','维护报告9'),(10,'2025-03-15 17:38:11','11111111110','设备名称10','file/weihuwanchengShebeitupian10.jpg,file/weihuwanchengShebeitupian11.jpg,file/weihuwanchengShebeitupian12.jpg','设备型号10','设备位置10','注意事项10','设备用途10','设备详情10','工号10','工作人员10','2025-03-16 01:38:11','维护内容10','维护报告10'),(11,'2025-03-15 17:43:14','1742060556530','213','file/1742060561316.jpeg','21312','123123','123123','123123','<p>123123213123</p>','3','王强','2025-03-16 01:43:08','的撒发生大','阿是的撒发噶事大');
/*!40000 ALTER TABLE `weihuwancheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wenyuhuodong`
--

DROP TABLE IF EXISTS `wenyuhuodong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wenyuhuodong` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '活动名称',
  `huodongtupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '活动图片',
  `kaishishijian` datetime DEFAULT NULL COMMENT '开始时间',
  `jieshushijian` datetime DEFAULT NULL COMMENT '结束时间',
  `huodongdidian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动地点',
  `huodongneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '活动内容',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `storeup_number` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文娱活动';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wenyuhuodong`
--

LOCK TABLES `wenyuhuodong` WRITE;
/*!40000 ALTER TABLE `wenyuhuodong` DISABLE KEYS */;
INSERT INTO `wenyuhuodong` VALUES (1,'2025-03-15 17:38:11','活动名称1','file/wenyuhuodongHuodongtupian1.jpg,file/wenyuhuodongHuodongtupian2.jpg,file/wenyuhuodongHuodongtupian3.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点1','活动内容1','2025-03-16 01:38:11',1),(2,'2025-03-15 17:38:11','活动名称2','file/wenyuhuodongHuodongtupian2.jpg,file/wenyuhuodongHuodongtupian3.jpg,file/wenyuhuodongHuodongtupian4.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点2','活动内容2','2025-03-16 01:38:11',2),(3,'2025-03-15 17:38:11','活动名称3','file/wenyuhuodongHuodongtupian3.jpg,file/wenyuhuodongHuodongtupian4.jpg,file/wenyuhuodongHuodongtupian5.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点3','活动内容3','2025-03-16 01:38:11',3),(4,'2025-03-15 17:38:11','活动名称4','file/wenyuhuodongHuodongtupian4.jpg,file/wenyuhuodongHuodongtupian5.jpg,file/wenyuhuodongHuodongtupian6.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点4','活动内容4','2025-03-16 01:38:11',4),(5,'2025-03-15 17:38:11','活动名称5','file/wenyuhuodongHuodongtupian5.jpg,file/wenyuhuodongHuodongtupian6.jpg,file/wenyuhuodongHuodongtupian7.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点5','活动内容5','2025-03-16 01:38:11',5),(6,'2025-03-15 17:38:11','活动名称6','file/wenyuhuodongHuodongtupian6.jpg,file/wenyuhuodongHuodongtupian7.jpg,file/wenyuhuodongHuodongtupian8.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点6','活动内容6','2025-03-16 01:38:11',6),(7,'2025-03-15 17:38:11','活动名称7','file/wenyuhuodongHuodongtupian7.jpg,file/wenyuhuodongHuodongtupian8.jpg,file/wenyuhuodongHuodongtupian9.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点7','活动内容7','2025-03-16 01:38:11',7),(8,'2025-03-15 17:38:11','活动名称8','file/wenyuhuodongHuodongtupian8.jpg,file/wenyuhuodongHuodongtupian9.jpg,file/wenyuhuodongHuodongtupian10.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点8','活动内容8','2025-03-16 01:38:11',8),(9,'2025-03-15 17:38:11','活动名称9','file/wenyuhuodongHuodongtupian9.jpg,file/wenyuhuodongHuodongtupian10.jpg,file/wenyuhuodongHuodongtupian11.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点9','活动内容9','2025-03-16 01:38:11',9),(10,'2025-03-15 17:38:11','活动名称10','file/wenyuhuodongHuodongtupian10.jpg,file/wenyuhuodongHuodongtupian11.jpg,file/wenyuhuodongHuodongtupian12.jpg','2025-03-16 01:38:11','2025-03-16 01:38:11','活动地点10','活动内容10','2025-03-16 01:38:11',10);
/*!40000 ALTER TABLE `wenyuhuodong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yaopincaigou`
--

DROP TABLE IF EXISTS `yaopincaigou`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yaopincaigou` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yaopinbianhao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '药品编号',
  `yaopinmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '药品名称',
  `yaopintupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '药品图片',
  `yaopinjiage` double DEFAULT NULL COMMENT '药品价格',
  `yaopinkucun` int(11) DEFAULT NULL COMMENT '采购数量',
  `yaopinleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '药品类型',
  `caigoushijian` date DEFAULT NULL COMMENT '采购时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='药品采购';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yaopincaigou`
--

LOCK TABLES `yaopincaigou` WRITE;
/*!40000 ALTER TABLE `yaopincaigou` DISABLE KEYS */;
INSERT INTO `yaopincaigou` VALUES (1,'2025-03-15 17:38:12','药品编号1','药品名称1','file/yaopincaigouYaopintupian1.jpg,file/yaopincaigouYaopintupian2.jpg,file/yaopincaigouYaopintupian3.jpg',1,1,'药品类型1','2025-03-16'),(2,'2025-03-15 17:38:12','药品编号2','药品名称2','file/yaopincaigouYaopintupian2.jpg,file/yaopincaigouYaopintupian3.jpg,file/yaopincaigouYaopintupian4.jpg',2,2,'药品类型2','2025-03-16'),(3,'2025-03-15 17:38:12','药品编号3','药品名称3','file/yaopincaigouYaopintupian3.jpg,file/yaopincaigouYaopintupian4.jpg,file/yaopincaigouYaopintupian5.jpg',3,3,'药品类型3','2025-03-16'),(4,'2025-03-15 17:38:12','药品编号4','药品名称4','file/yaopincaigouYaopintupian4.jpg,file/yaopincaigouYaopintupian5.jpg,file/yaopincaigouYaopintupian6.jpg',4,4,'药品类型4','2025-03-16'),(5,'2025-03-15 17:38:12','药品编号5','药品名称5','file/yaopincaigouYaopintupian5.jpg,file/yaopincaigouYaopintupian6.jpg,file/yaopincaigouYaopintupian7.jpg',5,5,'药品类型5','2025-03-16'),(6,'2025-03-15 17:38:12','药品编号6','药品名称6','file/yaopincaigouYaopintupian6.jpg,file/yaopincaigouYaopintupian7.jpg,file/yaopincaigouYaopintupian8.jpg',6,6,'药品类型6','2025-03-16'),(7,'2025-03-15 17:38:12','药品编号7','药品名称7','file/yaopincaigouYaopintupian7.jpg,file/yaopincaigouYaopintupian8.jpg,file/yaopincaigouYaopintupian9.jpg',7,7,'药品类型7','2025-03-16'),(8,'2025-03-15 17:38:12','药品编号8','药品名称8','file/yaopincaigouYaopintupian8.jpg,file/yaopincaigouYaopintupian9.jpg,file/yaopincaigouYaopintupian10.jpg',8,8,'药品类型8','2025-03-16'),(9,'2025-03-15 17:38:12','药品编号9','药品名称9','file/yaopincaigouYaopintupian9.jpg,file/yaopincaigouYaopintupian10.jpg,file/yaopincaigouYaopintupian11.jpg',9,9,'药品类型9','2025-03-16'),(10,'2025-03-15 17:38:12','药品编号10','药品名称10','file/yaopincaigouYaopintupian10.jpg,file/yaopincaigouYaopintupian11.jpg,file/yaopincaigouYaopintupian12.jpg',10,10,'药品类型10','2025-03-16');
/*!40000 ALTER TABLE `yaopincaigou` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yaopinleixing`
--

DROP TABLE IF EXISTS `yaopinleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yaopinleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yaopinleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '药品类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='药品类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yaopinleixing`
--

LOCK TABLES `yaopinleixing` WRITE;
/*!40000 ALTER TABLE `yaopinleixing` DISABLE KEYS */;
INSERT INTO `yaopinleixing` VALUES (1,'2025-03-15 17:38:12','药品类型1'),(2,'2025-03-15 17:38:12','药品类型2'),(3,'2025-03-15 17:38:12','药品类型3'),(4,'2025-03-15 17:38:12','药品类型4'),(5,'2025-03-15 17:38:12','药品类型5'),(6,'2025-03-15 17:38:12','药品类型6'),(7,'2025-03-15 17:38:12','药品类型7'),(8,'2025-03-15 17:38:12','药品类型8'),(9,'2025-03-15 17:38:12','药品类型9'),(10,'2025-03-15 17:38:12','药品类型10');
/*!40000 ALTER TABLE `yaopinleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yaopinxinxi`
--

DROP TABLE IF EXISTS `yaopinxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yaopinxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yaopinbianhao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '药品编号',
  `yaopinmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '药品名称',
  `yaopintupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '药品图片',
  `yaopinjiage` double DEFAULT NULL COMMENT '药品价格',
  `yaopinkucun` int(11) DEFAULT NULL COMMENT '药品库存',
  `yaopinleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '药品类型',
  `youxiaoqi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '有效期',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yaopinbianhao` (`yaopinbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='药品信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yaopinxinxi`
--

LOCK TABLES `yaopinxinxi` WRITE;
/*!40000 ALTER TABLE `yaopinxinxi` DISABLE KEYS */;
INSERT INTO `yaopinxinxi` VALUES (1,'2025-03-15 17:38:12','1111111111','药品名称1','file/yaopinxinxiYaopintupian1.jpg,file/yaopinxinxiYaopintupian2.jpg,file/yaopinxinxiYaopintupian3.jpg',1,1,'药品类型1','有效期1'),(2,'2025-03-15 17:38:12','2222222222','药品名称2','file/yaopinxinxiYaopintupian2.jpg,file/yaopinxinxiYaopintupian3.jpg,file/yaopinxinxiYaopintupian4.jpg',2,2,'药品类型2','有效期2'),(3,'2025-03-15 17:38:12','3333333333','药品名称3','file/yaopinxinxiYaopintupian3.jpg,file/yaopinxinxiYaopintupian4.jpg,file/yaopinxinxiYaopintupian5.jpg',3,3,'药品类型3','有效期3'),(4,'2025-03-15 17:38:12','4444444444','药品名称4','file/yaopinxinxiYaopintupian4.jpg,file/yaopinxinxiYaopintupian5.jpg,file/yaopinxinxiYaopintupian6.jpg',4,4,'药品类型4','有效期4'),(5,'2025-03-15 17:38:12','5555555555','药品名称5','file/yaopinxinxiYaopintupian5.jpg,file/yaopinxinxiYaopintupian6.jpg,file/yaopinxinxiYaopintupian7.jpg',5,5,'药品类型5','有效期5'),(6,'2025-03-15 17:38:12','6666666666','药品名称6','file/yaopinxinxiYaopintupian6.jpg,file/yaopinxinxiYaopintupian7.jpg,file/yaopinxinxiYaopintupian8.jpg',6,6,'药品类型6','有效期6'),(7,'2025-03-15 17:38:12','7777777777','药品名称7','file/yaopinxinxiYaopintupian7.jpg,file/yaopinxinxiYaopintupian8.jpg,file/yaopinxinxiYaopintupian9.jpg',7,7,'药品类型7','有效期7'),(8,'2025-03-15 17:38:12','8888888888','药品名称8','file/yaopinxinxiYaopintupian8.jpg,file/yaopinxinxiYaopintupian9.jpg,file/yaopinxinxiYaopintupian10.jpg',8,8,'药品类型8','有效期8'),(9,'2025-03-15 17:38:12','9999999999','药品名称9','file/yaopinxinxiYaopintupian9.jpg,file/yaopinxinxiYaopintupian10.jpg,file/yaopinxinxiYaopintupian11.jpg',9,9,'药品类型9','有效期9'),(10,'2025-03-15 17:38:12','11111111110','药品名称10','file/yaopinxinxiYaopintupian10.jpg,file/yaopinxinxiYaopintupian11.jpg,file/yaopinxinxiYaopintupian12.jpg',10,10,'药品类型10','有效期10');
/*!40000 ALTER TABLE `yaopinxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yingyangpeican`
--

DROP TABLE IF EXISTS `yingyangpeican`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yingyangpeican` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '家属',
  `riqi` date DEFAULT NULL COMMENT '日期',
  `canci` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '餐次',
  `caipinmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '菜品名称',
  `shicaiqingdan` longtext COLLATE utf8mb4_unicode_ci COMMENT '食材清单',
  `yingyangchengfen` longtext COLLATE utf8mb4_unicode_ci COMMENT '营养成分',
  `yinshijianyi` longtext COLLATE utf8mb4_unicode_ci COMMENT '饮食建议',
  `guominxinxi` longtext COLLATE utf8mb4_unicode_ci COMMENT '过敏信息',
  `discuss_number` int(11) DEFAULT '0' COMMENT '评论数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='营养配餐';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yingyangpeican`
--

LOCK TABLES `yingyangpeican` WRITE;
/*!40000 ALTER TABLE `yingyangpeican` DISABLE KEYS */;
INSERT INTO `yingyangpeican` VALUES (1,'2025-03-15 17:38:11','老人1','老人姓名1','家属1','2025-03-16','早餐','菜品名称1','食材清单1','营养成分1','饮食建议1','过敏信息1',1),(2,'2025-03-15 17:38:11','老人2','老人姓名2','家属2','2025-03-16','早餐','菜品名称2','食材清单2','营养成分2','饮食建议2','过敏信息2',2),(3,'2025-03-15 17:38:11','老人3','老人姓名3','家属3','2025-03-16','早餐','菜品名称3','食材清单3','营养成分3','饮食建议3','过敏信息3',3),(4,'2025-03-15 17:38:11','老人4','老人姓名4','家属4','2025-03-16','早餐','菜品名称4','食材清单4','营养成分4','饮食建议4','过敏信息4',4),(5,'2025-03-15 17:38:11','老人5','老人姓名5','家属5','2025-03-16','早餐','菜品名称5','食材清单5','营养成分5','饮食建议5','过敏信息5',5),(6,'2025-03-15 17:38:11','老人6','老人姓名6','家属6','2025-03-16','早餐','菜品名称6','食材清单6','营养成分6','饮食建议6','过敏信息6',6),(7,'2025-03-15 17:38:11','老人7','老人姓名7','家属7','2025-03-16','早餐','菜品名称7','食材清单7','营养成分7','饮食建议7','过敏信息7',7),(8,'2025-03-15 17:38:11','老人8','老人姓名8','家属8','2025-03-16','早餐','菜品名称8','食材清单8','营养成分8','饮食建议8','过敏信息8',8),(9,'2025-03-15 17:38:11','老人9','老人姓名9','家属9','2025-03-16','早餐','菜品名称9','食材清单9','营养成分9','饮食建议9','过敏信息9',9),(10,'2025-03-15 17:38:11','老人10','老人姓名10','家属10','2025-03-16','早餐','菜品名称10','食材清单10','营养成分10','饮食建议10','过敏信息10',10);
/*!40000 ALTER TABLE `yingyangpeican` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yuangongpeixun`
--

DROP TABLE IF EXISTS `yuangongpeixun`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yuangongpeixun` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题',
  `peixunfangxiang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '培训方向',
  `peixunneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '培训内容',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='员工培训';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yuangongpeixun`
--

LOCK TABLES `yuangongpeixun` WRITE;
/*!40000 ALTER TABLE `yuangongpeixun` DISABLE KEYS */;
INSERT INTO `yuangongpeixun` VALUES (1,'2025-03-15 17:38:11','标题1','培训方向1','培训内容1','2025-03-16 01:38:11'),(2,'2025-03-15 17:38:11','标题2','培训方向2','培训内容2','2025-03-16 01:38:11'),(3,'2025-03-15 17:38:11','标题3','培训方向3','培训内容3','2025-03-16 01:38:11'),(4,'2025-03-15 17:38:11','标题4','培训方向4','培训内容4','2025-03-16 01:38:11'),(5,'2025-03-15 17:38:11','标题5','培训方向5','培训内容5','2025-03-16 01:38:11'),(6,'2025-03-15 17:38:11','标题6','培训方向6','培训内容6','2025-03-16 01:38:11'),(7,'2025-03-15 17:38:11','标题7','培训方向7','培训内容7','2025-03-16 01:38:11'),(8,'2025-03-15 17:38:11','标题8','培训方向8','培训内容8','2025-03-16 01:38:11'),(9,'2025-03-15 17:38:11','标题9','培训方向9','培训内容9','2025-03-16 01:38:11'),(10,'2025-03-15 17:38:11','标题10','培训方向10','培训内容10','2025-03-16 01:38:11');
/*!40000 ALTER TABLE `yuangongpeixun` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yuyuetanshi`
--

DROP TABLE IF EXISTS `yuyuetanshi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yuyuetanshi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `laoren` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人',
  `laorenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人姓名',
  `tanshineirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '探视内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='预约探视';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yuyuetanshi`
--

LOCK TABLES `yuyuetanshi` WRITE;
/*!40000 ALTER TABLE `yuyuetanshi` DISABLE KEYS */;
INSERT INTO `yuyuetanshi` VALUES (1,'2025-03-15 17:38:11','用户1','姓名1','老人1','老人姓名1','探视内容1'),(2,'2025-03-15 17:38:11','用户2','姓名2','老人2','老人姓名2','探视内容2'),(3,'2025-03-15 17:38:11','用户3','姓名3','老人3','老人姓名3','探视内容3'),(4,'2025-03-15 17:38:11','用户4','姓名4','老人4','老人姓名4','探视内容4'),(5,'2025-03-15 17:38:11','用户5','姓名5','老人5','老人姓名5','探视内容5'),(6,'2025-03-15 17:38:11','用户6','姓名6','老人6','老人姓名6','探视内容6'),(7,'2025-03-15 17:38:11','用户7','姓名7','老人7','老人姓名7','探视内容7'),(8,'2025-03-15 17:38:11','用户8','姓名8','老人8','老人姓名8','探视内容8'),(9,'2025-03-15 17:38:11','用户9','姓名9','老人9','老人姓名9','探视内容9'),(10,'2025-03-15 17:38:11','用户10','姓名10','老人10','老人姓名10','探视内容10');
/*!40000 ALTER TABLE `yuyuetanshi` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-04-19  0:43:16
