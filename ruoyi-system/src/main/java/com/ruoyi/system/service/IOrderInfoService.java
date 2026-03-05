package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.OrderInfo;

/**
 * 订单明细Service接口
 * 
 * @author ruoyi
 * @date 2026-03-05
 */
public interface IOrderInfoService 
{
    /**
     * 查询订单明细
     * 
     * @param id 订单明细主键
     * @return 订单明细
     */
    public OrderInfo selectOrderInfoById(Long id);

    /**
     * 查询订单明细列表
     * 
     * @param orderInfo 订单明细
     * @return 订单明细集合
     */
    public List<OrderInfo> selectOrderInfoList(OrderInfo orderInfo);

    /**
     * 新增订单明细
     * 
     * @param orderInfo 订单明细
     * @return 结果
     */
    public int insertOrderInfo(OrderInfo orderInfo);

    /**
     * 修改订单明细
     * 
     * @param orderInfo 订单明细
     * @return 结果
     */
    public int updateOrderInfo(OrderInfo orderInfo);

    /**
     * 批量删除订单明细
     * 
     * @param ids 需要删除的订单明细主键集合
     * @return 结果
     */
    public int deleteOrderInfoByIds(Long[] ids);

    /**
     * 删除订单明细信息
     * 
     * @param id 订单明细主键
     * @return 结果
     */
    public int deleteOrderInfoById(Long id);
}
