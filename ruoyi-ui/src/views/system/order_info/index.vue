<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="订单号" prop="orderNo">
        <el-input
          v-model="queryParams.orderNo"
          placeholder="请输入订单号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="预制发票号码" prop="preInvoiceNo">
        <el-input
          v-model="queryParams.preInvoiceNo"
          placeholder="请输入预制发票号码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="销售方名称" prop="sellerName">
        <el-input
          v-model="queryParams.sellerName"
          placeholder="请输入销售方名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="购买方名称" prop="buyerName">
        <el-input
          v-model="queryParams.buyerName"
          placeholder="请输入购买方名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['system:order_info:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['system:order_info:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['system:order_info:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['system:order_info:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="order_infoList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="主键ID" align="center" prop="id" />
      <el-table-column label="订单号" align="center" prop="orderNo" />
      <el-table-column label="商品名称" align="center" prop="productName" />
      <el-table-column label="单价" align="center" prop="unitPrice" />
      <el-table-column label="数量" align="center" prop="quantity" />
      <el-table-column label="税率" align="center" prop="taxRate" />
      <el-table-column label="税前金额" align="center" prop="preTaxAmount" />
      <el-table-column label="税后金额" align="center" prop="afterTaxAmount" />
      <el-table-column label="税收分类编码" align="center" prop="taxClassCode" />
      <el-table-column label="预制发票号码" align="center" prop="preInvoiceNo" />
      <el-table-column label="销售方名称" align="center" prop="sellerName" />
      <el-table-column label="销售方税号" align="center" prop="sellerTaxNo" />
      <el-table-column label="销售方地址" align="center" prop="sellerAddress" />
      <el-table-column label="购买方名称" align="center" prop="buyerName" />
      <el-table-column label="购买方税号" align="center" prop="buyerTaxNo" />
      <el-table-column label="购买方地址" align="center" prop="buyerAddress" />
      <el-table-column label="状态" align="center" prop="status">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.dd" :value="scope.row.status"/>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['system:order_info:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['system:order_info:remove']"
          >删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    
    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改订单明细对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="订单号" prop="orderNo">
          <el-input v-model="form.orderNo" placeholder="请输入订单号" />
        </el-form-item>
        <el-form-item label="商品名称" prop="productName">
          <el-input v-model="form.productName" placeholder="请输入商品名称" />
        </el-form-item>
        <el-form-item label="单价" prop="unitPrice">
          <el-input v-model="form.unitPrice" placeholder="请输入单价" />
        </el-form-item>
        <el-form-item label="数量" prop="quantity">
          <el-input v-model="form.quantity" placeholder="请输入数量" />
        </el-form-item>
        <el-form-item label="税率" prop="taxRate">
          <el-input v-model="form.taxRate" placeholder="请输入税率" />
        </el-form-item>
        <el-form-item label="税前金额" prop="preTaxAmount">
          <el-input v-model="form.preTaxAmount" placeholder="请输入税前金额" />
        </el-form-item>
        <el-form-item label="税后金额" prop="afterTaxAmount">
          <el-input v-model="form.afterTaxAmount" placeholder="请输入税后金额" />
        </el-form-item>
        <el-form-item label="税收分类编码" prop="taxClassCode">
          <el-input v-model="form.taxClassCode" placeholder="请输入税收分类编码" />
        </el-form-item>
        <el-form-item label="预制发票号码" prop="preInvoiceNo">
          <el-input v-model="form.preInvoiceNo" placeholder="请输入预制发票号码" />
        </el-form-item>
        <el-form-item label="销售方名称" prop="sellerName">
          <el-input v-model="form.sellerName" placeholder="请输入销售方名称" />
        </el-form-item>
        <el-form-item label="销售方税号" prop="sellerTaxNo">
          <el-input v-model="form.sellerTaxNo" placeholder="请输入销售方税号" />
        </el-form-item>
        <el-form-item label="销售方地址" prop="sellerAddress">
          <el-input v-model="form.sellerAddress" placeholder="请输入销售方地址" />
        </el-form-item>
        <el-form-item label="购买方名称" prop="buyerName">
          <el-input v-model="form.buyerName" placeholder="请输入购买方名称" />
        </el-form-item>
        <el-form-item label="购买方税号" prop="buyerTaxNo">
          <el-input v-model="form.buyerTaxNo" placeholder="请输入购买方税号" />
        </el-form-item>
        <el-form-item label="购买方地址" prop="buyerAddress">
          <el-input v-model="form.buyerAddress" placeholder="请输入购买方地址" />
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-select v-model="form.status" placeholder="请选择状态">
            <el-option
              v-for="dict in dict.type.dd"
              :key="dict.value"
              :label="dict.label"
              :value="parseInt(dict.value)"
            ></el-option>
          </el-select>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listOrder_info, getOrder_info, delOrder_info, addOrder_info, updateOrder_info } from "@/api/system/order_info"

export default {
  name: "Order_info",
  dicts: ['dd'],
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 订单明细表格数据
      order_infoList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        orderNo: null,
        preInvoiceNo: null,
        sellerName: null,
        buyerName: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        orderNo: [
          { required: true, message: "订单号不能为空", trigger: "blur" }
        ],
        productName: [
          { required: true, message: "商品名称不能为空", trigger: "blur" }
        ],
        unitPrice: [
          { required: true, message: "单价不能为空", trigger: "blur" }
        ],
        quantity: [
          { required: true, message: "数量不能为空", trigger: "blur" }
        ],
        taxRate: [
          { required: true, message: "税率不能为空", trigger: "blur" }
        ],
        preTaxAmount: [
          { required: true, message: "税前金额不能为空", trigger: "blur" }
        ],
        afterTaxAmount: [
          { required: true, message: "税后金额不能为空", trigger: "blur" }
        ],
        taxClassCode: [
          { required: true, message: "税收分类编码不能为空", trigger: "blur" }
        ],
        preInvoiceNo: [
          { required: true, message: "预制发票号码不能为空", trigger: "blur" }
        ],
        sellerName: [
          { required: true, message: "销售方名称不能为空", trigger: "blur" }
        ],
        sellerTaxNo: [
          { required: true, message: "销售方税号不能为空", trigger: "blur" }
        ],
        sellerAddress: [
          { required: true, message: "销售方地址不能为空", trigger: "blur" }
        ],
        buyerName: [
          { required: true, message: "购买方名称不能为空", trigger: "blur" }
        ],
        status: [
          { required: true, message: "状态不能为空", trigger: "change" }
        ]
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询订单明细列表 */
    getList() {
      this.loading = true
      listOrder_info(this.queryParams).then(response => {
        this.order_infoList = response.rows
        this.total = response.total
        this.loading = false
      })
    },
    // 取消按钮
    cancel() {
      this.open = false
      this.reset()
    },
    // 表单重置
    reset() {
      this.form = {
        id: null,
        orderNo: null,
        productName: null,
        unitPrice: null,
        quantity: null,
        taxRate: null,
        preTaxAmount: null,
        afterTaxAmount: null,
        taxClassCode: null,
        preInvoiceNo: null,
        sellerName: null,
        sellerTaxNo: null,
        sellerAddress: null,
        buyerName: null,
        buyerTaxNo: null,
        buyerAddress: null,
        status: null
      }
      this.resetForm("form")
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm")
      this.handleQuery()
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.id)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset()
      this.open = true
      this.title = "添加订单明细"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const id = row.id || this.ids
      getOrder_info(id).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改订单明细"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateOrder_info(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addOrder_info(this.form).then(response => {
              this.$modal.msgSuccess("新增成功")
              this.open = false
              this.getList()
            })
          }
        }
      })
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids
      this.$modal.confirm('是否确认删除订单明细编号为"' + ids + '"的数据项？').then(function() {
        return delOrder_info(ids)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {})
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('system/order_info/export', {
        ...this.queryParams
      }, `order_info_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
