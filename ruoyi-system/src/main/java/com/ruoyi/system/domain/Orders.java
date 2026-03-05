package com.ruoyi.system.domain;

import java.util.List;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 订单对象 orders
 * 
 * @author ruoyi
 * @date 2026-03-05
 */
public class Orders extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键ID */
    private Long id;

    /** 订单号 */
    @Excel(name = "订单号")
    private String orderNo;

    /** 预制发票号码 */
    @Excel(name = "预制发票号码")
    private String preInvoiceNo;

    /** 销售方名称 */
    @Excel(name = "销售方名称")
    private String sellerName;

    /** 销售方税号 */
    @Excel(name = "销售方税号")
    private String sellerTaxNo;

    /** 销售方地址 */
    @Excel(name = "销售方地址")
    private String sellerAddress;

    /** 购买方名称 */
    @Excel(name = "购买方名称")
    private String buyerName;

    /** 购买方税号 */
    @Excel(name = "购买方税号")
    private String buyerTaxNo;

    /** 购买方地址 */
    @Excel(name = "购买方地址")
    private String buyerAddress;

    /** 状态（0：未开票，1：已预制，2：已开票，3:删除） */
    @Excel(name = "状态", readConverterExp = "0=：未开票，1：已预制，2：已开票，3:删除")
    private Long status;

    /** 订单明细信息 */
    private List<OrderInfo> orderInfoList;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }

    public void setOrderNo(String orderNo) 
    {
        this.orderNo = orderNo;
    }

    public String getOrderNo() 
    {
        return orderNo;
    }

    public void setPreInvoiceNo(String preInvoiceNo) 
    {
        this.preInvoiceNo = preInvoiceNo;
    }

    public String getPreInvoiceNo() 
    {
        return preInvoiceNo;
    }

    public void setSellerName(String sellerName) 
    {
        this.sellerName = sellerName;
    }

    public String getSellerName() 
    {
        return sellerName;
    }

    public void setSellerTaxNo(String sellerTaxNo) 
    {
        this.sellerTaxNo = sellerTaxNo;
    }

    public String getSellerTaxNo() 
    {
        return sellerTaxNo;
    }

    public void setSellerAddress(String sellerAddress) 
    {
        this.sellerAddress = sellerAddress;
    }

    public String getSellerAddress() 
    {
        return sellerAddress;
    }

    public void setBuyerName(String buyerName) 
    {
        this.buyerName = buyerName;
    }

    public String getBuyerName() 
    {
        return buyerName;
    }

    public void setBuyerTaxNo(String buyerTaxNo) 
    {
        this.buyerTaxNo = buyerTaxNo;
    }

    public String getBuyerTaxNo() 
    {
        return buyerTaxNo;
    }

    public void setBuyerAddress(String buyerAddress) 
    {
        this.buyerAddress = buyerAddress;
    }

    public String getBuyerAddress() 
    {
        return buyerAddress;
    }

    public void setStatus(Long status) 
    {
        this.status = status;
    }

    public Long getStatus() 
    {
        return status;
    }

    public List<OrderInfo> getOrderInfoList()
    {
        return orderInfoList;
    }

    public void setOrderInfoList(List<OrderInfo> orderInfoList)
    {
        this.orderInfoList = orderInfoList;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("orderNo", getOrderNo())
            .append("preInvoiceNo", getPreInvoiceNo())
            .append("sellerName", getSellerName())
            .append("sellerTaxNo", getSellerTaxNo())
            .append("sellerAddress", getSellerAddress())
            .append("buyerName", getBuyerName())
            .append("buyerTaxNo", getBuyerTaxNo())
            .append("buyerAddress", getBuyerAddress())
            .append("status", getStatus())
            .append("orderInfoList", getOrderInfoList())
            .toString();
    }
}
