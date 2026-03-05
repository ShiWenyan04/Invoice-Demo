# 订单表
    CREATE TABLE `orders`(
                            `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                            `order_no` VARCHAR(64) NOT NULL COMMENT '订单号',

                            `pre_invoice_no` VARCHAR(64) NOT NULL COMMENT '预制发票号码',
                            `seller_name` VARCHAR(255) NOT NULL COMMENT '销售方名称',
                            `seller_tax_no` VARCHAR(32) NOT NULL COMMENT '销售方税号',
                            `seller_address` VARCHAR(512) NOT NULL COMMENT '销售方地址',
                            `buyer_name` VARCHAR(255) NOT NULL COMMENT '购买方名称',
                            `buyer_tax_no` VARCHAR(32) DEFAULT NULL COMMENT '购买方税号',
                            `buyer_address` VARCHAR(512) DEFAULT NULL COMMENT '购买方地址',
                            `status` TINYINT NOT NULL COMMENT '状态（0：未开票，1：已预制，2：已开票，3:删除）',
                            PRIMARY KEY (`id`),
                            UNIQUE KEY `idx_order_no` (`order_no`), -- 普通索引：允许重复，加速关联查询
                            UNIQUE KEY `idx_pre_invoice_no` (`pre_invoice_no`) -- 关联预制发票表的索引

    )ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- 订单明细表
CREATE TABLE `order_info` (
                              `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                              `order_no` VARCHAR(64) NOT NULL COMMENT '订单号',
                              `product_name` VARCHAR(255) NOT NULL COMMENT '商品名称',
                              `unit_price` DECIMAL(10,2) NOT NULL COMMENT '单价',
                              `quantity` INT NOT NULL COMMENT '数量',
                              `tax_rate` DECIMAL(5,2) NOT NULL COMMENT '税率（如13.00表示13%）',
                              `pre_tax_amount` DECIMAL(12,2) NOT NULL COMMENT '税前金额',
                              `after_tax_amount` DECIMAL(12,2) NOT NULL COMMENT '税后金额',
                              `tax_class_code` VARCHAR(32) NOT NULL COMMENT '税收分类编码',

                              `pre_invoice_no` VARCHAR(64) NOT NULL COMMENT '预制发票号码',
                              `seller_name` VARCHAR(255) NOT NULL COMMENT '销售方名称',
                              `seller_tax_no` VARCHAR(32) NOT NULL COMMENT '销售方税号',
                              `seller_address` VARCHAR(512) NOT NULL COMMENT '销售方地址',
                              `buyer_name` VARCHAR(255) NOT NULL COMMENT '购买方名称',
                              `buyer_tax_no` VARCHAR(32) DEFAULT NULL COMMENT '购买方税号',
                              `buyer_address` VARCHAR(512) DEFAULT NULL COMMENT '购买方地址',
                              `status` TINYINT NOT NULL COMMENT '状态（0：未开票，1：已预制，2：已开票，3:删除）',
                              PRIMARY KEY (`id`),
                              KEY `idx_order_no` (`order_no`), -- 普通索引：允许重复，加速关联查询
                              KEY `idx_pre_invoice_no` (`pre_invoice_no`) -- 关联预制发票表的索引
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单明细表';

-- 预制发票表
CREATE TABLE `pre_invoice` (
                               `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                               `pre_invoice_no` VARCHAR(64) NOT NULL COMMENT '预制发票号码',
                               `order_no` VARCHAR(64) NOT NULL COMMENT '订单号',
                               `invoice_type` VARCHAR(32) NOT NULL COMMENT '发票类型（如：增值税专用发票、普通发票）',
                               `invoice_no` VARCHAR(64) NOT NULL COMMENT '发票号码（预制阶段可暂存空或占位符）',
                               `seller_name` VARCHAR(255) NOT NULL COMMENT '销售方名称',
                               `seller_tax_no` VARCHAR(32) NOT NULL COMMENT '销售方税号',
                               `seller_address` VARCHAR(512) NOT NULL COMMENT '销售方地址',
                               `buyer_name` VARCHAR(255) NOT NULL COMMENT '购买方名称',
                               `buyer_tax_no` VARCHAR(32) DEFAULT NULL COMMENT '购买方税号',
                               `buyer_address` VARCHAR(512) DEFAULT NULL COMMENT '购买方地址',
                               `status` TINYINT NOT NULL COMMENT '状态（0：未开票，2：已开票，3:删除）',
                               PRIMARY KEY (`id`),
                               UNIQUE KEY `uk_pre_invoice_no` (`pre_invoice_no`), -- 唯一：预制发票号不重复
                               UNIQUE KEY `uk_invoice_no` (`invoice_no`), -- 唯一：发票号不重复
                               UNIQUE KEY `idx_order_no` (`order_no`) -- 普通索引：关联订单表
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='预制发票表';

-- 预制发票明细表
CREATE TABLE `pre_invoice_detail` (
                                      `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                      `pre_invoice_no` VARCHAR(64) NOT NULL COMMENT '预制发票号码',
                                      `order_no` VARCHAR(64) NOT NULL COMMENT '订单号',
                                      `invoice_type` VARCHAR(32) NOT NULL COMMENT '发票类型',
                                      `invoice_no` VARCHAR(64) NOT NULL COMMENT '发票号码',
                                      `product_name` VARCHAR(255) NOT NULL COMMENT '商品名称',
                                      `unit_price` DECIMAL(10,2) NOT NULL COMMENT '单价',
                                      `quantity` INT NOT NULL COMMENT '数量',
                                      `tax_rate` DECIMAL(5,2) NOT NULL COMMENT '税率',
                                      `pre_tax_amount` DECIMAL(12,2) NOT NULL COMMENT '税前金额',
                                      `after_tax_amount` DECIMAL(12,2) NOT NULL COMMENT '税后金额',
                                      `tax_class_code` VARCHAR(32) NOT NULL COMMENT '税收分类编码',

                                      `seller_name` VARCHAR(255) NOT NULL COMMENT '销售方名称',
                                      `seller_tax_no` VARCHAR(32) NOT NULL COMMENT '销售方税号',
                                      `seller_address` VARCHAR(512) NOT NULL COMMENT '销售方地址',
                                      `buyer_name` VARCHAR(255) NOT NULL COMMENT '购买方名称',
                                      `buyer_tax_no` VARCHAR(32) DEFAULT NULL COMMENT '购买方税号',
                                      `buyer_address` VARCHAR(512) DEFAULT NULL COMMENT '购买方地址',
                                      `status` TINYINT NOT NULL COMMENT '状态（0：未开票，1：已开票，2:删除）',
                                      PRIMARY KEY (`id`),
                                      KEY `idx_pre_invoice_no` (`pre_invoice_no`), -- 关联预制发票表
                                      KEY `idx_order_no` (`order_no`), -- 关联订单表
                                      KEY `idx_invoice_no` (`invoice_no`) -- 关联发票表
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='预制发票明细表';

-- 发票表
CREATE TABLE `invoice` (
                           `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                           `pre_invoice_no` VARCHAR(64) NOT NULL COMMENT '预制发票号码',
                           `order_no` VARCHAR(64) NOT NULL COMMENT '订单号',
                           `invoice_type` VARCHAR(32) NOT NULL COMMENT '发票类型',
                           `invoice_no` VARCHAR(64) NOT NULL COMMENT '发票号码（正式）',
                           `seller_name` VARCHAR(255) NOT NULL COMMENT '销售方名称',
                           `seller_tax_no` VARCHAR(32) NOT NULL COMMENT '销售方税号',
                           `seller_address` VARCHAR(512) NOT NULL COMMENT '销售方地址',
                           `buyer_name` VARCHAR(255) NOT NULL COMMENT '购买方名称',
                           `buyer_tax_no` VARCHAR(32) DEFAULT NULL COMMENT '购买方税号',
                           `buyer_address` VARCHAR(512) DEFAULT NULL COMMENT '购买方地址',
                           `status` TINYINT NOT NULL COMMENT '状态（0：未开具，1：已开具，2：已作废，3：已红冲）',
                           PRIMARY KEY (`id`),
                           UNIQUE KEY `uk_invoice_no` (`invoice_no`), -- 唯一：正式发票号不重复
                           UNIQUE KEY `uk_pre_invoice_no` (`pre_invoice_no`), -- 唯一：关联预制发票号
                           UNIQUE KEY `idx_order_no` (`order_no`) -- 普通索引：关联订单表
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='发票表';

-- 发票明细表
CREATE TABLE `invoice_detail` (
                                  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                  `pre_invoice_no` VARCHAR(64) NOT NULL COMMENT '预制发票号码',
                                  `order_no` VARCHAR(64) NOT NULL COMMENT '订单号',
                                  `invoice_type` VARCHAR(32) NOT NULL COMMENT '发票类型',
                                  `invoice_no` VARCHAR(64) NOT NULL COMMENT '正式发票号码',
                                  `product_name` VARCHAR(255) NOT NULL COMMENT '商品名称',
                                  `unit_price` DECIMAL(10,2) NOT NULL COMMENT '单价',
                                  `quantity` INT NOT NULL COMMENT '数量',
                                  `tax_rate` DECIMAL(5,2) NOT NULL COMMENT '税率',
                                  `pre_tax_amount` DECIMAL(12,2) NOT NULL COMMENT '税前金额',
                                  `after_tax_amount` DECIMAL(12,2) NOT NULL COMMENT '税后金额',
                                  `tax_class_code` VARCHAR(32) NOT NULL COMMENT '税收分类编码',

                                  `seller_name` VARCHAR(255) NOT NULL COMMENT '销售方名称',
                                  `seller_tax_no` VARCHAR(32) NOT NULL COMMENT '销售方税号',
                                  `seller_address` VARCHAR(512) NOT NULL COMMENT '销售方地址',
                                  `buyer_name` VARCHAR(255) NOT NULL COMMENT '购买方名称',
                                  `buyer_tax_no` VARCHAR(32) DEFAULT NULL COMMENT '购买方税号',
                                  `buyer_address` VARCHAR(512) DEFAULT NULL COMMENT '购买方地址',
                                  `status` TINYINT NOT NULL COMMENT '状态（0：未开具，1：已开具，2：已作废，3：已红冲）',
                                  PRIMARY KEY (`id`),
                                  KEY `idx_invoice_no` (`invoice_no`), -- 关联发票表
                                  KEY `idx_pre_invoice_no` (`pre_invoice_no`), -- 关联预制发票表
                                  KEY `idx_order_no` (`order_no`) -- 关联订单表
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='发票明细表';

-- 给发票表新增蓝字发票号码、红字发票号码字段，且添加唯一索引
ALTER TABLE `invoice`
    ADD COLUMN `blue_invoice_no` VARCHAR(64) DEFAULT NULL COMMENT '蓝字发票号码',
    ADD COLUMN `red_invoice_no` VARCHAR(64) DEFAULT NULL COMMENT '红字发票号码',
    ADD UNIQUE KEY `uk_blue_invoice_no` (`blue_invoice_no`),
    ADD UNIQUE KEY `uk_red_invoice_no` (`red_invoice_no`);

-- 给发票明细表新增蓝字发票号码、红字发票号码字段，且添加唯一索引
ALTER TABLE `invoice_detail`
    ADD COLUMN `blue_invoice_no` VARCHAR(64) DEFAULT NULL COMMENT '蓝字发票号码',
    ADD COLUMN `red_invoice_no` VARCHAR(64) DEFAULT NULL COMMENT '红字发票号码';

-- 修改订单主表的预制发票号码字段，允许为空
ALTER TABLE `order_info`
    MODIFY COLUMN `pre_invoice_no` VARCHAR(64) DEFAULT NULL COMMENT '预制发票号码';

-- 若订单明细表也有该字段，同步修改（可选）
ALTER TABLE `orders` -- 替换为你的明细表实际表名
    MODIFY COLUMN `pre_invoice_no` VARCHAR(64) DEFAULT NULL COMMENT '预制发票号码';

-- 加上税额字段
ALTER TABLE `order_info`
    ADD COLUMN `tax_amount` DECIMAL(10,2) NULL COMMENT '税额' AFTER `pre_tax_amount`;

ALTER TABLE `pre_invoice_detail`
    ADD COLUMN `tax_amount` DECIMAL(10,2) NULL COMMENT '税额' AFTER `pre_tax_amount`;

ALTER TABLE `invoice_detail`
    ADD COLUMN `tax_amount` DECIMAL(10,2) NULL COMMENT '税额' AFTER `pre_tax_amount`;














-- 菜单 SQL
insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('订单', '2001', '1', 'orders', 'system/orders/index', 1, 0, 'C', '0', '0', 'system:orders:list', '#', 'admin', sysdate(), '', null, '订单菜单');

-- 按钮父菜单ID
SELECT @parentId := LAST_INSERT_ID();

-- 按钮 SQL
insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('订单查询', @parentId, '1',  '#', '', 1, 0, 'F', '0', '0', 'system:orders:query',        '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('订单新增', @parentId, '2',  '#', '', 1, 0, 'F', '0', '0', 'system:orders:add',          '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('订单修改', @parentId, '3',  '#', '', 1, 0, 'F', '0', '0', 'system:orders:edit',         '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('订单删除', @parentId, '4',  '#', '', 1, 0, 'F', '0', '0', 'system:orders:remove',       '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('订单导出', @parentId, '5',  '#', '', 1, 0, 'F', '0', '0', 'system:orders:export',       '#', 'admin', sysdate(), '', null, '');

-- 菜单 SQL
insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('订单明细', '2001', '1', 'order_info', 'system/order_info/index', 1, 0, 'C', '0', '0', 'system:order_info:list', '#', 'admin', sysdate(), '', null, '订单明细菜单');

-- 按钮父菜单ID
SELECT @parentId := LAST_INSERT_ID();

-- 按钮 SQL
insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('订单明细查询', @parentId, '1',  '#', '', 1, 0, 'F', '0', '0', 'system:order_info:query',        '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('订单明细新增', @parentId, '2',  '#', '', 1, 0, 'F', '0', '0', 'system:order_info:add',          '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('订单明细修改', @parentId, '3',  '#', '', 1, 0, 'F', '0', '0', 'system:order_info:edit',         '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('订单明细删除', @parentId, '4',  '#', '', 1, 0, 'F', '0', '0', 'system:order_info:remove',       '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('订单明细导出', @parentId, '5',  '#', '', 1, 0, 'F', '0', '0', 'system:order_info:export',       '#', 'admin', sysdate(), '', null, '');


