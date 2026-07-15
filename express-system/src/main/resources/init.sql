CREATE DATABASE IF NOT EXISTS express_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE express_db;

CREATE TABLE IF NOT EXISTS tb_express (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    phone VARCHAR(20) NOT NULL COMMENT '用户手机号',
    take_code VARCHAR(20) NOT NULL COMMENT '取件码',
    express_no VARCHAR(50) NOT NULL COMMENT '快递单号',
    status TINYINT DEFAULT 1 COMMENT '状态：1-在库，2-已出库',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '入库时间',
    out_time DATETIME COMMENT '出库时间',
    INDEX idx_phone (phone),
    INDEX idx_take_code (take_code),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='快递表';
