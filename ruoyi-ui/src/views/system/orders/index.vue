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
          v-hasPermi="['system:orders:add']"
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
          v-hasPermi="['system:orders:edit']"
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
          v-hasPermi="['system:orders:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['system:orders:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="ordersList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="主键ID" align="center" prop="id" />
      <el-table-column label="订单号" align="center" prop="orderNo" />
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
            icon="el-icon-view"
            @click="handleView(scope.row)"
            v-hasPermi="['system:orders:view']"
          >查看</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['system:orders:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['system:orders:remove']"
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

    <!-- 添加或修改订单对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="1200px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <!-- 第一行：订单号、预制发票号码、销售方名称 -->
        <el-row :gutter="20">
          <el-col :span="8">
            <el-form-item label="订单号" prop="orderNo">
              <el-input v-model="form.orderNo" placeholder="请输入订单号" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="预制发票号码" prop="preInvoiceNo">
              <el-input v-model="form.preInvoiceNo" placeholder="请输入预制发票号码" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="销售方名称" prop="sellerName">
              <el-input v-model="form.sellerName" placeholder="请输入销售方名称" />
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 第二行：销售方税号、销售方地址、购买方名称 -->
        <el-row :gutter="20">
          <el-col :span="8">
            <el-form-item label="销售方税号" prop="sellerTaxNo">
              <el-input v-model="form.sellerTaxNo" placeholder="请输入销售方税号" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="销售方地址" prop="sellerAddress">
              <el-input v-model="form.sellerAddress" placeholder="请输入销售方地址" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="购买方名称" prop="buyerName">
              <el-input v-model="form.buyerName" placeholder="请输入购买方名称" />
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 第三行：购买方税号、购买方地址、状态 -->
        <el-row :gutter="20">
          <el-col :span="8">
            <el-form-item label="购买方税号" prop="buyerTaxNo">
              <el-input v-model="form.buyerTaxNo" placeholder="请输入购买方税号" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="购买方地址" prop="buyerAddress">
              <el-input v-model="form.buyerAddress" placeholder="请输入购买方地址" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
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
          </el-col>
        </el-row>

        <el-divider content-position="center">订单明细信息</el-divider>
        <el-row :gutter="10" class="mb8">
          <el-col :span="1.5">
            <el-button type="primary" icon="el-icon-plus" size="mini" @click="handleAddOrderInfo">添加</el-button>
          </el-col>
          <el-col :span="1.5">
            <el-button type="danger" icon="el-icon-delete" size="mini" @click="handleDeleteOrderInfo">删除</el-button>
          </el-col>
        </el-row>
        <el-table :data="orderInfoList" :row-class-name="rowOrderInfoIndex" @selection-change="handleOrderInfoSelectionChange" ref="orderInfo">
          <el-table-column type="selection" width="50" align="center" />
          <el-table-column label="序号" align="center" prop="index" width="50"/>
          <el-table-column label="商品名称" prop="productName" width="130">
            <template slot-scope="scope">
              <el-input v-model="scope.row.productName" placeholder="请输入商品名称" />
            </template>
          </el-table-column>
          <el-table-column label="单价" prop="unitPrice" width="130">
            <template slot-scope="scope">
              <!-- 【修改】添加blur事件触发计算 -->
              <el-input
                v-model="scope.row.unitPrice"
                placeholder="请输入单价"
                @blur="calculateAmount(scope.row)"
                type="number"
              />
            </template>
          </el-table-column>
          <el-table-column label="数量" prop="quantity" width="130">
            <template slot-scope="scope">
              <!-- 【修改】添加blur事件触发计算 -->
              <el-input
                v-model="scope.row.quantity"
                placeholder="请输入数量"
                @blur="calculateAmount(scope.row)"
                type="number"
              />
            </template>
          </el-table-column>
          <el-table-column label="税率" prop="taxRate" width="130">
            <template slot-scope="scope">
              <!-- 【修改】添加blur事件触发计算，提示输入百分比（如13） -->
              <el-input
                v-model="scope.row.taxRate"
                placeholder="请输入税率（如13）"
                @blur="calculateAmount(scope.row)"
                type="number"
              />
            </template>
          </el-table-column>
          <el-table-column label="税前金额" prop="preTaxAmount" width="130">
            <template slot-scope="scope">
              <!-- 【修改】设为只读，避免手动修改 -->
              <el-input
                v-model="scope.row.preTaxAmount"
                placeholder="自动计算"
                disabled
              />
            </template>
          </el-table-column>
          <!-- 【新增】税额列 -->
          <el-table-column label="税额" prop="taxAmount" width="130">
            <template slot-scope="scope">
              <el-input
                v-model="scope.row.taxAmount"
                placeholder="自动计算"
                disabled
              />
            </template>
          </el-table-column>
          <el-table-column label="税后金额" prop="afterTaxAmount" width="130">
            <template slot-scope="scope">
              <!-- 【修改】设为只读，避免手动修改 -->
              <el-input
                v-model="scope.row.afterTaxAmount"
                placeholder="自动计算"
                disabled
              />
            </template>
          </el-table-column>
          <el-table-column label="税收分类编码" prop="taxClassCode" width="130">
            <template slot-scope="scope">
              <el-input v-model="scope.row.taxClassCode" placeholder="请输入税收分类编码" />
            </template>
          </el-table-column>
          <el-table-column label="状态" prop="status" width="130">
            <template slot-scope="scope">
              <el-select v-model="scope.row.status" placeholder="请选择状态">
                <el-option
                  v-for="dict in dict.type.dd"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                ></el-option>
              </el-select>
            </template>
          </el-table-column>
        </el-table>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 查看订单明细对话框 -->
    <el-dialog :title="viewTitle" :visible.sync="viewOpen" width="1200px" append-to-body>
      <el-form ref="viewForm" :model="viewForm" label-width="100px" disabled>
        <!-- 第一行：订单号、预制发票号码、销售方名称 -->
        <el-row :gutter="20">
          <el-col :span="8">
            <el-form-item label="订单号" prop="orderNo">
              <el-input v-model="viewForm.orderNo" placeholder="无" disabled />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="预制发票号码" prop="preInvoiceNo">
              <el-input v-model="viewForm.preInvoiceNo" placeholder="无" disabled />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="销售方名称" prop="sellerName">
              <el-input v-model="viewForm.sellerName" placeholder="无" disabled />
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 第二行：销售方税号、销售方地址、购买方名称 -->
        <el-row :gutter="20">
          <el-col :span="8">
            <el-form-item label="销售方税号" prop="sellerTaxNo">
              <el-input v-model="viewForm.sellerTaxNo" placeholder="无" disabled />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="销售方地址" prop="sellerAddress">
              <el-input v-model="viewForm.sellerAddress" placeholder="无" disabled />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="购买方名称" prop="buyerName">
              <el-input v-model="viewForm.buyerName" placeholder="无" disabled />
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 第三行：购买方税号、购买方地址、状态 -->
        <el-row :gutter="20">
          <el-col :span="8">
            <el-form-item label="购买方税号" prop="buyerTaxNo">
              <el-input v-model="viewForm.buyerTaxNo" placeholder="无" disabled />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="购买方地址" prop="buyerAddress">
              <el-input v-model="viewForm.buyerAddress" placeholder="无" disabled />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="状态" prop="status">
              <el-select v-model="viewForm.status" placeholder="无" disabled>
                <el-option
                  v-for="dict in dict.type.dd"
                  :key="dict.value"
                  :label="dict.label"
                  :value="parseInt(dict.value)"
                ></el-option>
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <el-divider content-position="center">订单明细信息</el-divider>
        <el-table :data="viewOrderInfoList" border style="width: 100%">
          <el-table-column label="序号" align="center" prop="index" width="50"/>
          <el-table-column label="商品名称" prop="productName" width="130"/>
          <el-table-column label="单价" prop="unitPrice" width="130"/>
          <el-table-column label="数量" prop="quantity" width="130"/>
          <el-table-column label="税率" prop="taxRate" width="130"/>
          <el-table-column label="税前金额" prop="preTaxAmount" width="130"/>
          <!-- 【新增】查看弹窗显示税额 -->
          <el-table-column label="税额" prop="taxAmount" width="130"/>
          <el-table-column label="税后金额" prop="afterTaxAmount" width="130"/>
          <el-table-column label="税收分类编码" prop="taxClassCode" width="130"/>
          <el-table-column label="状态" prop="status" width="130">
            <template slot-scope="scope">
              <dict-tag :options="dict.type.dd" :value="scope.row.status"/>
            </template>
          </el-table-column>
        </el-table>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="cancelView">关 闭</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listOrders, getOrders, delOrders, addOrders, updateOrders } from "@/api/system/orders"

export default {
  name: "Orders",
  dicts: ['dd'],
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 子表选中数据
      checkedOrderInfo: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 订单表格数据
      ordersList: [],
      // 订单明细表格数据
      orderInfoList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层（新增/修改）
      open: false,
      // 查看弹窗相关
      viewTitle: "",
      viewOpen: false,
      viewForm: {},
      viewOrderInfoList: [],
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
      // 子表默认值
      subDefault: {
        preInvoiceNo: "",
        sellerName: "",
        sellerTaxNo: "",
        sellerAddress: "",
        buyerName: "",
        buyerTaxNo: "",
        buyerAddress: "",
        status: ""
      },
      // 表单校验
      rules: {
        orderNo: [
          { required: true, message: "订单号不能为空", trigger: "blur" }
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
  watch: {
    form: {
      deep: true,
      handler(newVal) {
        this.subDefault = {
          preInvoiceNo: newVal.preInvoiceNo || "",
          sellerName: newVal.sellerName || "",
          sellerTaxNo: newVal.sellerTaxNo || "",
          sellerAddress: newVal.sellerAddress || "",
          buyerName: newVal.buyerName || "",
          buyerTaxNo: newVal.buyerTaxNo || "",
          buyerAddress: newVal.buyerAddress || "",
          status: newVal.status || ""
        };

        this.orderInfoList.forEach(row => {
          row.preInvoiceNo = newVal.preInvoiceNo || row.preInvoiceNo;
          row.sellerName = newVal.sellerName || row.sellerName;
          row.sellerTaxNo = newVal.sellerTaxNo || row.sellerTaxNo;
          row.sellerAddress = newVal.sellerAddress || row.sellerAddress;
          row.buyerName = newVal.buyerName || row.buyerName;
          row.buyerTaxNo = newVal.buyerTaxNo || row.buyerTaxNo;
          row.buyerAddress = newVal.buyerAddress || row.buyerAddress;
          row.status = newVal.status || row.status;
        });
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询订单列表 */
    getList() {
      this.loading = true
      listOrders(this.queryParams).then(response => {
        this.ordersList = response.rows
        this.total = response.total
        this.loading = false
      })
    },
    // 取消按钮（新增/修改）
    cancel() {
      this.open = false
      this.reset()
    },
    // 取消查看按钮
    cancelView() {
      this.viewOpen = false
      this.viewForm = {}
      this.viewOrderInfoList = []
    },
    // 表单重置（新增/修改）
    reset() {
      this.form = {
        id: null,
        orderNo: null,
        preInvoiceNo: null,
        sellerName: null,
        sellerTaxNo: null,
        sellerAddress: null,
        buyerName: null,
        buyerTaxNo: null,
        buyerAddress: null,
        status: null
      }
      this.orderInfoList = []
      this.subDefault = {
        preInvoiceNo: "",
        sellerName: "",
        sellerTaxNo: "",
        sellerAddress: "",
        buyerName: "",
        buyerTaxNo: "",
        buyerAddress: "",
        status: ""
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
      this.title = "添加订单"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const id = row.id || this.ids
      getOrders(id).then(response => {
        this.form = response.data
        this.orderInfoList = response.data.orderInfoList
        this.open = true
        this.title = "修改订单"
      })
    },
    /** 查看按钮操作 */
    handleView(row) {
      this.viewForm = {}
      this.viewOrderInfoList = []
      const id = row.id || this.ids
      getOrders(id).then(response => {
        this.viewForm = response.data
        this.viewOrderInfoList = response.data.orderInfoList || []
        this.viewOrderInfoList.forEach((item, index) => {
          item.index = index + 1
          this.calculateAmount(item)// 【新增】查看时重新计算税额、税前、税后金额，兜底后端数据缺失
        })
        this.viewOpen = true
        this.viewTitle = "查看订单"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.form.orderInfoList = this.orderInfoList
          if (this.form.id != null) {
            updateOrders(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addOrders(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除订单编号为"' + ids + '"的数据项？').then(function() {
        return delOrders(ids)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {})
    },
    /** 订单明细序号 */
    rowOrderInfoIndex({ row, rowIndex }) {
      row.index = rowIndex + 1
    },
    /** 订单明细添加按钮操作 */
    handleAddOrderInfo() {
      let obj = {}
      obj.productName = ""
      obj.unitPrice = ""
      obj.quantity = ""
      obj.taxRate = ""
      obj.preTaxAmount = "" // 初始化空值
      obj.taxAmount = ""    // 【新增】初始化税额字段
      obj.afterTaxAmount = "" // 初始化空值
      obj.taxClassCode = ""
      obj.preInvoiceNo = this.subDefault.preInvoiceNo || ""
      obj.sellerName = this.subDefault.sellerName || ""
      obj.sellerTaxNo = this.subDefault.sellerTaxNo || ""
      obj.sellerAddress = this.subDefault.sellerAddress || ""
      obj.buyerName = this.subDefault.buyerName || ""
      obj.buyerTaxNo = this.subDefault.buyerTaxNo || ""
      obj.buyerAddress = this.subDefault.buyerAddress || ""
      obj.status = this.subDefault.status || ""
      this.orderInfoList.push(obj)
    },
    /** 订单明细删除按钮操作 */
    handleDeleteOrderInfo() {
      if (this.checkedOrderInfo.length == 0) {
        this.$modal.msgError("请先选择要删除的订单明细数据")
      } else {
        const orderInfoList = this.orderInfoList
        const checkedOrderInfo = this.checkedOrderInfo
        this.orderInfoList = orderInfoList.filter(function(item) {
          return checkedOrderInfo.indexOf(item.index) == -1
        })
      }
    },
    /** 复选框选中数据 */
    handleOrderInfoSelectionChange(selection) {
      this.checkedOrderInfo = selection.map(item => item.index)
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('system/orders/export', {
        ...this.queryParams
      }, `orders_${new Date().getTime()}.xlsx`)
    },
    /** 【修改】计算税前金额、税额、税后金额 */
    calculateAmount(row) {
      // 1. 转换为数字，空值/非数字按0处理
      const unitPrice = Number(row.unitPrice) || 0
      const quantity = Number(row.quantity) || 0
      const taxRate = Number(row.taxRate) || 0

      // 2. 计算税前金额 = 单价 × 数量
      const preTaxAmount = unitPrice * quantity
      // 保留2位小数，避免多位小数问题
      row.preTaxAmount = preTaxAmount.toFixed(2)

      // 3. 计算税额 = 税前金额 × 税率 ÷ 100
      const taxAmount = preTaxAmount * taxRate / 100
      row.taxAmount = taxAmount.toFixed(2)

      // 4. 计算税后金额 = 税前金额 + 税额（更精准，避免税率计算误差）
      if (preTaxAmount > 0 && taxRate > 0) {
        const afterTaxAmount = preTaxAmount + taxAmount
        row.afterTaxAmount = afterTaxAmount.toFixed(2)
      } else {
        row.afterTaxAmount = "" // 无数据时清空
        row.taxAmount = ""      // 无数据时清空税额
      }

      // 5. 去除末尾的.00（可选，优化显示）
      if (row.preTaxAmount.endsWith(".00")) {
        row.preTaxAmount = row.preTaxAmount.replace(".00", "")
      }
      if (row.taxAmount && row.taxAmount.endsWith(".00")) {
        row.taxAmount = row.taxAmount.replace(".00", "")
      }
      if (row.afterTaxAmount && row.afterTaxAmount.endsWith(".00")) {
        row.afterTaxAmount = row.afterTaxAmount.replace(".00", "")
      }
    }
  }
}
</script>
