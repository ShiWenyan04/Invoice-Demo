package com.ruoyi.system.domain;

import java.math.BigDecimal;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 订单明细对象 order_info
 * 
 * @author ruoyi
 * @date 2026-03-05
 */
public class OrderInfo extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键ID */
    private Long id;

    /** 订单号 */
    @Excel(name = "订单号")
    private String orderNo;

    /** 商品名称 */
    @Excel(name = "商品名称")
    private String productName;

    /** 单价 */
    @Excel(name = "单价")
    private BigDecimal unitPrice;

    /** 数量 */
    @Excel(name = "数量")
    private Long quantity;

    /** 税率 */
    @Excel(name = "税率")
    private BigDecimal taxRate;

    /** 税前金额 */
    @Excel(name = "税前金额")
    private BigDecimal preTaxAmount;

    /** 税后金额 */
    @Excel(name = "税后金额")
    private BigDecimal afterTaxAmount;

    // 新增税额字段
    private BigDecimal taxAmount; // 税额

    /** 税收分类编码 */
    @Excel(name = "税收分类编码")
    private String taxClassCode;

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

    /** 状态 */
    @Excel(name = "状态")
    private Long status;

    // 生成get/set方法（必须）
    public BigDecimal getTaxAmount() {
        return taxAmount;
    }

    public void setTaxAmount(BigDecimal taxAmount) {
        this.taxAmount = taxAmount;
    }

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
    public void setProductName(String productName) 
    {
        this.productName = productName;
    }

    public String getProductName() 
    {
        return productName;
    }
    public void setUnitPrice(BigDecimal unitPrice) 
    {
        this.unitPrice = unitPrice;
    }

    public BigDecimal getUnitPrice() 
    {
        return unitPrice;
    }
    public void setQuantity(Long quantity) 
    {
        this.quantity = quantity;
    }

    public Long getQuantity() 
    {
        return quantity;
    }
    public void setTaxRate(BigDecimal taxRate) 
    {
        this.taxRate = taxRate;
    }

    public BigDecimal getTaxRate() 
    {
        return taxRate;
    }
    public void setPreTaxAmount(BigDecimal preTaxAmount) 
    {
        this.preTaxAmount = preTaxAmount;
    }

    public BigDecimal getPreTaxAmount() 
    {
        return preTaxAmount;
    }
    public void setAfterTaxAmount(BigDecimal afterTaxAmount) 
    {
        this.afterTaxAmount = afterTaxAmount;
    }

    public BigDecimal getAfterTaxAmount() 
    {
        return afterTaxAmount;
    }
    public void setTaxClassCode(String taxClassCode) 
    {
        this.taxClassCode = taxClassCode;
    }

    public String getTaxClassCode() 
    {
        return taxClassCode;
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

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("orderNo", getOrderNo())
            .append("productName", getProductName())
            .append("unitPrice", getUnitPrice())
            .append("quantity", getQuantity())
            .append("taxRate", getTaxRate())
            .append("preTaxAmount", getPreTaxAmount())
            .append("afterTaxAmount", getAfterTaxAmount())
            .append("taxClassCode", getTaxClassCode())
            .append("preInvoiceNo", getPreInvoiceNo())
            .append("sellerName", getSellerName())
            .append("sellerTaxNo", getSellerTaxNo())
            .append("sellerAddress", getSellerAddress())
            .append("buyerName", getBuyerName())
            .append("buyerTaxNo", getBuyerTaxNo())
            .append("buyerAddress", getBuyerAddress())
            .append("status", getStatus())
            .toString();
    }
}
