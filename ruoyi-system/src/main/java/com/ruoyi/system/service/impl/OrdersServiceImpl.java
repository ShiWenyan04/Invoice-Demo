package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.ArrayList;
import com.ruoyi.common.utils.StringUtils;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.system.domain.OrderInfo;
import com.ruoyi.system.mapper.OrdersMapper;
import com.ruoyi.system.domain.Orders;
import com.ruoyi.system.service.IOrdersService;

/**
 * 订单Service业务层处理
 * 
 * @author ruoyi
 * @date 2026-03-05
 */
@Service
public class OrdersServiceImpl implements IOrdersService 
{
    @Autowired
    private OrdersMapper ordersMapper;

    /**
     * 查询订单
     * 
     * @param id 订单主键
     * @return 订单
     */
    @Override
    public Orders selectOrdersById(Long id)
    {
        return ordersMapper.selectOrdersById(id);
    }

    /**
     * 查询订单列表
     * 
     * @param orders 订单
     * @return 订单
     */
    @Override
    public List<Orders> selectOrdersList(Orders orders)
    {
        return ordersMapper.selectOrdersList(orders);
    }

    /**
     * 新增订单
     * 
     * @param orders 订单
     * @return 结果
     */
    @Transactional
    @Override
    public int insertOrders(Orders orders)
    {
        int rows = ordersMapper.insertOrders(orders);
        insertOrderInfo(orders);
        return rows;
    }

    /**
     * 修改订单
     * 
     * @param orders 订单
     * @return 结果
     */
    @Transactional
    @Override
    public int updateOrders(Orders orders)
    {
        ordersMapper.deleteOrderInfoByOrderNo(orders.getId());
        insertOrderInfo(orders);
        return ordersMapper.updateOrders(orders);
    }

    /**
     * 批量删除订单
     * 
     * @param ids 需要删除的订单主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteOrdersByIds(Long[] ids)
    {
        ordersMapper.deleteOrderInfoByOrderNos(ids);
        return ordersMapper.deleteOrdersByIds(ids);
    }

    /**
     * 删除订单信息
     * 
     * @param id 订单主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteOrdersById(Long id)
    {
        ordersMapper.deleteOrderInfoByOrderNo(id);
        return ordersMapper.deleteOrdersById(id);
    }

    /**
     * 新增订单明细信息
     * 
     * @param orders 订单对象
     */
    public void insertOrderInfo(Orders orders)
    {
        List<OrderInfo> orderInfoList = orders.getOrderInfoList();
        Long id = orders.getId();
        if (StringUtils.isNotNull(orderInfoList))
        {
            List<OrderInfo> list = new ArrayList<OrderInfo>();
            for (OrderInfo orderInfo : orderInfoList)
            {
                orderInfo.setOrderNo(String.valueOf(id));
                list.add(orderInfo);
            }
            if (list.size() > 0)
            {
                ordersMapper.batchOrderInfo(list);
            }
        }
    }
}
