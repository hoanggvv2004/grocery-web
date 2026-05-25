<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>H Market</title>
    <style>
        * {
            box-sizing: border-box;
            font-family: Arial, sans-serif;
            margin: 0px;
            padding: 0px;
        }
        
        .header {
            width:100%;
            height: 100px;
            position: fixed;
            top: 0;
            left: 0;
            background-color: #ec211f;
            padding: 0px 10px;
            color: white;
            display: flex;
            z-index: 1000; 
        }

        body {
            background-color: #f7f7f7;
            margin: 0; 
            padding: 0;
        }

        .container {
            max-width: 1300px; 
            margin: 0 auto; 
            width: 100%; 
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .auth-links a {
            color: white;
            margin: 20px;
        }

        .home {
            background-color: #f7f7f7;
            max-width: 1300px; 
            margin: 0 auto; 
            margin-top: 130px;
        }

        .home-container {
            display: flex;
            width: 100%;
        }

        .sidebar {
            width: 250px;
            background: white;
            padding: 20px;
            height: 100vh;
            position: fixed;
        }

        .sidebar nav a {
            display: block;
            padding: 10px;
            text-decoration: none;
            color: black;
            border-bottom: 1px solid #ddd;
        }

        .sidebar nav a:hover {
            background: #ddd;
            border: 1px solid #ec211f;
        }

        .content {
            position:fixed;
            margin-left: 250px;
            flex-grow: 1;
            padding: 20px;
            box-sizing: border-box;
          
        }

        .content-container {
            background: white;
            padding: 20px 40px 20px 40px ;
            margin-bottom: 20px;
            box-shadow: 0px 0px 5px rgba(0, 0, 0, 0.1);
            max-height: 1100px;
            min-height: 1100px; 
        }

        h2{
            margin-bottom:20px;
        }

        .table-container {
            overflow-x: auto;
            margin-top: 10px;
            max-height: 700px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f4f4f4;
        }
        .pending { color: orange; }
        .shipped { color: blue; }
        .delivered { color: green; }
        .canceled { color: red; }

        .more {
            cursor: pointer;
            padding: 5px 5px;
            color: #ec211f;
            border-radius: 3px;
            background-color: white;
            border: 1px solid #ec211f;
        }
        .more:hover {
            background-color: #ec211f;
            color: white;
        }

        .search-container {
            display: flex;
            flex-direction: column;
            gap: 15px;
            padding: 10px;
            margin-bottom: 10px; 
            background: #f4f4f4;
        }

        .search-fields {
            display: flex;
            gap: 15px;
            flex-wrap: wrap; 
        }

        .search-fields div {
            display: flex;
            flex-direction: column;
        }

        .search-fields label {
            font-weight: bold;
            margin-bottom: 5px;
        }

        .search-fields input, 
        .search-fields select {
            padding: 8px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 5px;
            min-width: 150px;
        }

        .sreach-button {
            background: white;
            color: #ec211f;
            padding: 10px;
            width: 120px;
            border: 1px solid #ec211f;
            cursor: pointer;
            border-radius: 3px;
        }

        .sreach-button:hover {
            background-color: #ec211f;
            color:white;
        }
    </style>
</head>
<body>
    <header class="header">
        <div class="container">
            <div class="logo"> 
                <a href="trangchu.html">
                    <img src="/data/logo/logotrangchu.png" alt="LogoTrangChu"  width="100" height="100">
                </a>
            </div>
            <div class="auth-links">
                <p>Xin chào, admin</p>
            </div>
        </div>
    </header>
    <div class="home">
        <div class="home-container">
             <aside class="sidebar">
                <nav>
                    <a href="/admin/trangchu">Trang Chủ</a>
                    <a href="/admin/quanlysanpham">Quản Lý Sản Phẩm</a>
                    <a href="/admin/quanlynhanvien">Quản Lý Nhân Viên</a>
                    <a href="/admin/quanlykhachhang">Quản Lý Khách Hàng</a>
                    <a href="/admin/quanlyhoadon">Quản Lý Hóa Đơn</a>
                </nav>
            </aside>
            <div class="content">
                <div class="content-container">
                    <h2>Quản Lý Hóa Đơn</h2>
                    <div class="search-container">
                        <b>Tìm Kiếm Hóa Đơn</b>
                        <div class="search-fields">
                            <div>
                                <label for="searchOrderId">Mã Hóa Đơn</label>
                                <input type="text" id="searchOrderId" name="searchOrderId" placeholder="Nhập mã hóa đơn...">
                            </div>
                            <div>
                                <label for="searchCostMin">Tổng Tiền Từ</label>
                                <input type="number" id="searchCostMin" name="searchCostMin" placeholder="Từ...">
                            </div>
                            <div>
                                <label for="searchCostMax">Tổng Tiền Đến</label>
                                <input type="number" id="searchCostMax" name="searchCostMax" placeholder="Đến...">
                            </div>
                            <div>
                                <label for="searchDateStart">Ngày Đặt Hàng Từ</label>
                                <input type="date" id="searchDateStart" name="searchDateStart">
                            </div>
                            <div>
                                <label for="searchDateEnd">Ngày Đặt Hàng Đến</label>
                                <input type="date" id="searchDateEnd" name="searchDateEnd">
                            </div>
                            <div>
                                <label for="searchStatus">Trạng Thái</label>
                                <select id="searchStatus" name="searchStatus">
                                    <option value="">Tất cả</option>
                                    <option>Đã Giao</option>
                                    <option>Đang Giao</option>
                                    <option>Đang xử lý</option>
                                    <option>Đã Hủy</option>
                                </select>
                            </div>
                            <button class="sreach-button" style="font-size:16px" onclick="searchOrders()">Tìm Kiếm</button>
                        </div>
                    </div>
                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>Mã Hóa Đơn</th>
                                    <th>Tổng Tiền</th>
                                    <th>Ngày Đặt Hàng</th>
                                    <th>Trạng Thái</th>
                                    <th>Chi Tiết</th>
                                </tr>
                            </thead>
                            <tbody id="orders-table-body">
                                <!-- Dữ liệu sẽ được render ở đây -->
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>    
    <script>
    document.addEventListener("DOMContentLoaded", function() {
        fetch("http://localhost:8080/api/orders")
            .then(response => response.json())
            .then(data => {
                renderOrdersTable(data);
            })
            .catch(error => {
                console.error("Lỗi khi lấy danh sách hóa đơn:", error);
                document.getElementById("orders-table-body").innerHTML = "<tr><td colspan='5'>Không thể tải dữ liệu hóa đơn.</td></tr>";
            });
    });
    </script>
    <!-- Modal chi tiết đơn hàng -->
    <div id="orderDetailModal" class="modal" style="display:none;position:fixed;z-index:3000;left:0;top:0;width:100vw;height:100vh;background:rgba(0,0,0,0.3);align-items:center;justify-content:center;">
        <div class="modal-content" style="background:#fff;max-width:600px;margin:40px auto;padding:24px;border-radius:10px;position:relative;">
            <div class="modal-header" style="display:flex;align-items:center;justify-content:space-between;">
                <span class="close-modal" onclick="closeOrderDetailModal()" style="font-size:28px;cursor:pointer;">&times;</span>
                <h2>Chi tiết đơn hàng #<span id="modalOrderId"></span></h2>
            </div>
            <div class="order-info" style="margin:16px 0;display:flex;gap:40px;">
                <div class="order-status-info">
                    <p><strong>Ngày đặt:</strong> <span id="modalOrderDate"></span></p>
                    <p><strong>Trạng thái:</strong> <span id="modalOrderStatus"></span></p>
                </div>
                <div class="shipping-info">
                    <p><strong>Tên khách hàng:</strong> <span id="customerName"></span></p>
                    <p><strong>Email:</strong> <span id="customerEmail"></span></p>
                </div>
            </div>
            <div class="order-items">
                <h3>Danh sách sản phẩm</h3>
                <table style="width:100%;margin-bottom:12px;">
                    <thead>
                        <tr>
                            <th style="text-align: left;">Tên sản phẩm</th>
                            <th style="text-align: center;">Số lượng</th>
                            <th style="text-align: right;">Đơn giá</th>
                            <th style="text-align: right;">Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody id="modalOrderItems"></tbody>
                </table>
            </div>
            <div class="order-total" style="text-align:right;">
                <p class="final-amount">Tổng thanh toán: <span id="modalTotalAmount">0đ</span></p>
            </div>
            <div class="modal-buttons" style="text-align:right;">
                <button class="close-btn" onclick="closeOrderDetailModal()">Đóng</button>
            </div>
        </div>
    </div>
    <script>
    function formatCurrency(amount) {
        return new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(amount);
    }
    function formatDateTime(dateTimeStr) {
        if (!dateTimeStr) return '';
        const date = new Date(dateTimeStr);
        return date.toLocaleString('vi-VN');
    }
    function getStatusClass(status) {
        if (!status) return '';
        switch(status.toLowerCase()) {
            case 'đang xử lý':
                return 'status-pending';
            case 'hoàn thành':
                return 'status-completed';
            case 'đã hủy':
                return 'status-cancelled';
            default:
                return '';
        }
    }
    function toggleOrderDetails(orderId) {
        const order = (window.orderData || []).find(o => (o.orderID || o.orderId) == orderId);
        if (!order) return;

        // Gán mã đơn, ngày, trạng thái
        document.getElementById('modalOrderId').textContent = order.orderID || order.orderId;
        document.getElementById('modalOrderDate').textContent = formatDateTime(order.orderDate || '');
        document.getElementById('modalOrderStatus').innerHTML = '<span class="order-status ' + getStatusClass(order.orderStatus || order.status) + '">' + (order.orderStatus || order.status) + '</span>';

        if (order.customer.userID) {
            fetch('http://localhost:8080/api/user/id/' + order.customer.userID)
                .then(res => res.json())
                .then(customer => {
                    document.getElementById('customerName').textContent = customer.fullName || customer.fullname || customer.username || customer.name || '';
                    document.getElementById('customerEmail').textContent = customer.email || '';
                })
                .catch(() => {
                    document.getElementById('customerName').textContent = '';
                    document.getElementById('customerEmail').textContent = '';
                });
        } else {
            document.getElementById('customerName').textContent = '';
            document.getElementById('customerEmail').textContent = '';
        }

        // Danh sách sản phẩm
        let itemsHtml = '';
        (order.orderDetails || []).forEach(detail => {
            let productName = detail.productName || (detail.product && (detail.product.productName || detail.product.name)) || '';
            itemsHtml += '<tr>' +
                '<td style="text-align: left;">' + productName + '</td>' +
                '<td style="text-align: center;">' + (detail.quantity || 0) + '</td>' +
                '<td style="text-align: right;">' + formatCurrency(detail.unitPrice || 0) + '</td>' +
                '<td style="text-align: right;">' + formatCurrency(detail.totalPrice || 0) + '</td>' +
                '</tr>';
        });
        document.getElementById('modalOrderItems').innerHTML = itemsHtml;

        // Tổng thanh toán - lấy trực tiếp từ tổng tiền của order
        let totalAmount = 0;
        if (order.orderDetails && Array.isArray(order.orderDetails)) {
            totalAmount = order.orderDetails.reduce((sum, detail) => sum + (detail.totalPrice || 0), 0);
        } else if (order.totalAmount) {
            totalAmount = order.totalAmount;
        }
        document.getElementById('modalTotalAmount').textContent = formatCurrency(totalAmount);

        document.getElementById('orderDetailModal').style.display = 'flex';
    }
    function closeOrderDetailModal() {
        document.getElementById('orderDetailModal').style.display = 'none';
    }
    window.onclick = function(event) {
        var modal = document.getElementById('orderDetailModal');
        if (event.target == modal) {
            closeOrderDetailModal();
        }
    }

    function searchOrders() {
        const orderId = document.getElementById('searchOrderId').value.trim();
        const minAmount = document.getElementById('searchCostMin').value.trim();
        const maxAmount = document.getElementById('searchCostMax').value.trim();
        const startDate = document.getElementById('searchDateStart').value.trim();
        const endDate = document.getElementById('searchDateEnd').value.trim();
        const status = document.getElementById('searchStatus').value.trim();

        // Nếu tất cả trường đều rỗng, load lại toàn bộ hóa đơn
        if (!orderId && !minAmount && !maxAmount && !startDate && !endDate && !status) {
            fetch("http://localhost:8080/api/orders")
                .then(response => response.json())
                .then(data => {
                    renderOrdersTable(data);
                })
                .catch(error => {
                    document.getElementById("orders-table-body").innerHTML = "<tr><td colspan='5'>Không thể tải dữ liệu hóa đơn.</td></tr>";
                });
            return;
        }

        // Nếu có tiêu chí, gọi API search
        let params = [];
        if (orderId) params.push("orderId=" + encodeURIComponent(orderId));
        if (minAmount) params.push("minAmount=" + encodeURIComponent(minAmount));
        if (maxAmount) params.push("maxAmount=" + encodeURIComponent(maxAmount));
        if (startDate) params.push("startDate=" + encodeURIComponent(startDate));
        if (endDate) params.push("endDate=" + encodeURIComponent(endDate));
        if (status) params.push("status=" + encodeURIComponent(status));
        const queryString = params.length > 0 ? '?' + params.join('&') : '';

        fetch("http://localhost:8080/api/orders/search" + queryString)
            .then(response => response.json())
            .then(data => {
                renderOrdersTable(data);
            })
            .catch(error => {
                document.getElementById("orders-table-body").innerHTML = "<tr><td colspan='5'>Không thể tải dữ liệu hóa đơn.</td></tr>";
            });
    }

    function renderOrdersTable(data) {
        let html = '';
        data.forEach(order => {
            let totalAmount = order.totalAmount || 0;
            const formattedAmount = totalAmount.toLocaleString('vi-VN') + "đ";
            let orderDate = "";
            if (order.orderDate) {
                orderDate = order.orderDate.length > 10 ? order.orderDate.substring(0, 10) : order.orderDate;
            }
            let statusClass = "";
            let statusText = order.orderStatus || order.status || "";
            switch (statusText.toLowerCase()) {
                case "chờ xác nhận":
                    statusClass = "pending";
                    break;
                case "đang giao":
                    statusClass = "shipped";
                    break;
                case "đã giao":
                    statusClass = "delivered";
                    break;
                case "đã hủy":
                    statusClass = "canceled";
                    break;
                default:
                    statusClass = "";
            }
            html += '<tr>';
            html +=   '<td>' + (order.orderID || order.orderId || "") + '</td>';
            html +=   '<td>' + formattedAmount + '</td>';
            html +=   '<td>' + orderDate + '</td>';
            html +=   '<td class="' + statusClass + '">' + statusText + '</td>';
            html +=   '<td>';
            html +=     '<button class="more" onclick="toggleOrderDetails(' + (order.orderID || order.orderId) + ')">Xem</button>';
            html +=   '</td>';
            html += '</tr>';
        });
        window.orderData = data;
        document.getElementById("orders-table-body").innerHTML = html;
    }
    </script>
</body>
</html>