import request from '@/utils/request'

// 查询订单明细列表
export function listOrder_info(query) {
  return request({
    url: '/system/order_info/list',
    method: 'get',
    params: query
  })
}

// 查询订单明细详细
export function getOrder_info(id) {
  return request({
    url: '/system/order_info/' + id,
    method: 'get'
  })
}

// 新增订单明细
export function addOrder_info(data) {
  return request({
    url: '/system/order_info',
    method: 'post',
    data: data
  })
}

// 修改订单明细
export function updateOrder_info(data) {
  return request({
    url: '/system/order_info',
    method: 'put',
    data: data
  })
}

// 删除订单明细
export function delOrder_info(id) {
  return request({
    url: '/system/order_info/' + id,
    method: 'delete'
  })
}
