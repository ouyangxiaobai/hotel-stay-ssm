CREATE TABLE `attribute`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '属性ID',
  `attributeName` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '属性名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `attributedetails`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '属性明细ID',
  `attributeID` int(11) NULL DEFAULT NULL COMMENT '属性ID',
  `attributeDetailsName` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '属性明细名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 72 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `commodity`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '商品ID',
  `commodityTypeID` int(11) NULL DEFAULT NULL COMMENT '商品类别ID',
  `uOMID` int(11) NULL DEFAULT NULL COMMENT '计量单位ID',
  `commodityName` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `salePrice` decimal(8, 2) NULL DEFAULT NULL COMMENT '销售价格',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `consumptiondetails`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '消费明细ID',
  `stayRegisterID` int(11) NULL DEFAULT NULL COMMENT '住宿登记ID',
  `commodityID` int(11) NULL DEFAULT NULL COMMENT '商品ID',
  `consumptionNumber` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '消费数量',
  `consumptionMoney` decimal(8, 2) NULL DEFAULT NULL COMMENT '消费金额',
  `consumptionTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '消费时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 38 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `depoit`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `stayRegisterID` int(11) NULL DEFAULT NULL COMMENT '住宿登记ID',
  `payWayID` int(11) NULL DEFAULT NULL COMMENT '支付方式ID',
  `registerTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '登记时间',
  `deposit` decimal(8, 2) NULL DEFAULT NULL COMMENT '押金',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 86 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `passenger`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '旅客ID',
  `papersID` int(11) NULL DEFAULT NULL COMMENT '证件ID',
  `educationDegreeID` int(11) NULL DEFAULT NULL COMMENT '文化程度ID',
  `genderID` int(11) NULL DEFAULT NULL COMMENT '性别ID',
  `passengerLevelID` int(11) NULL DEFAULT NULL COMMENT '旅客级别ID',
  `nationID` int(11) NULL DEFAULT NULL COMMENT '民族ID',
  `thingReasonID` int(11) NULL DEFAULT NULL COMMENT '事由',
  `name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `papersNumber` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '证件号码',
  `birthDate` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '出生日期',
  `licenceIssuingAuthorty` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '发证机关',
  `unitsOrAddress` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '单位或住址',
  `papersValidity` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '证件有效期',
  `profession` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '职业',
  `whereAreFrom` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '从何处来',
  `whereToGo` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '到哪里去',
  `contactPhoneNumber` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `remarks` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `predetermine`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '预定ID',
  `roomID` int(11) NULL DEFAULT NULL COMMENT '房间ID',
  `predetermineTargetID` int(11) NULL DEFAULT NULL COMMENT '预定对象ID',
  `passengerID` int(11) NULL DEFAULT NULL COMMENT '旅客ID',
  `payWayID` int(11) NULL DEFAULT NULL COMMENT '支付方式 ID',
  `predetermineStateID` int(11) NULL DEFAULT NULL COMMENT '预定状态ID',
  `arriveTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '抵达时间',
  `deposit` decimal(8, 2) NULL DEFAULT NULL COMMENT '押金',
  `predetermineDay` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '预定天数',
  `remind` int(11) NULL DEFAULT 0 COMMENT '到时提示',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 38 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `receivetarget`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '接待对象ID',
  `targetTypeID` int(11) NULL DEFAULT NULL COMMENT '对象类别ID',
  `principal` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `teamName` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '团队名称',
  `teamCode` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '团队编号',
  `registerTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '登记时间',
  `contactPhoneNUmber` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `room`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '房间id',
  `guestRoomLevelID` int(11) NULL DEFAULT NULL COMMENT '客房等级ID',
  `roomStateID` int(11) NULL DEFAULT NULL COMMENT '房态ID',
  `roomNumber` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房间号',
  `roomAmount` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '床位数',
  `standardPriceDay` decimal(8, 2) NULL DEFAULT NULL COMMENT '标准房价/天',
  `standardPrice` decimal(8, 2) NULL DEFAULT NULL COMMENT '标准房价/小时',
  `maxDuration` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '时长限制（小时）',
  `firstDuration` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '首段时长（小时）',
  `firstPrice` decimal(8, 2) NULL DEFAULT NULL COMMENT '首段价格',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `stayregister`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '住宿登记ID',
  `predetermineID` int(11) NULL DEFAULT NULL COMMENT '预定ID',
  `rentOutTypeID` int(11) NULL DEFAULT NULL COMMENT '出租方式ID',
  `roomID` int(11) NULL DEFAULT NULL COMMENT '房间ID',
  `payWayID` int(11) NULL DEFAULT NULL COMMENT '结账方式ID',
  `billUnitID` int(11) NULL DEFAULT NULL COMMENT '结账单位ID',
  `passengerTypeID` int(11) NULL DEFAULT NULL COMMENT '旅客类别ID',
  `receiveTargetID` int(11) NULL DEFAULT NULL COMMENT '接待对象ID',
  `deputyID` int(11) NULL DEFAULT NULL COMMENT '副ID',
  `isBillID` int(11) NULL DEFAULT NULL COMMENT '结账否',
  `registerTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '登记时间',
  `stayNumber` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '住店天数/小时',
  `sumConst` decimal(8, 2) NULL DEFAULT NULL COMMENT '总费用',
  `ChangingRoomNumber` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '换房次数',
  `changRoomMoney` decimal(8, 2) NULL DEFAULT NULL COMMENT '换房费',
  `remarks` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `payTime` timestamp NULL DEFAULT NULL COMMENT '结账时间',
  `changRoomTime` timestamp NULL DEFAULT NULL COMMENT '换房时间',
  `remind` int(11) NULL DEFAULT 0 COMMENT '提醒结账',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `stayregisterdetails`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '住宿登记明细id',
  `stayRegisterID` int(11) NULL DEFAULT NULL COMMENT '住宿登记id',
  `passengerID` int(11) NULL DEFAULT NULL COMMENT '旅客id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `users`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userName` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `password` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;