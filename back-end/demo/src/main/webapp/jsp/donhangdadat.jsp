<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>H Market</title>
    <link rel="stylesheet" href="/css/donhangdadat.css">

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        function toggleDropdown(event) {
            event.preventDefault();
            event.stopPropagation();
            const dropdown = event.target.closest('.dropdown');
            dropdown.classList.toggle('show');
        }

        document.addEventListener('click', function (e) {
            document.querySelectorAll('.dropdown').forEach(function (dropdown) {
                if (!dropdown.contains(e.target)) {
                    dropdown.classList.remove('show');
                }
            });
        });

        // Hàm format số tiền
        function formatCurrency(amount) {
            return new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(amount);
        }

        // Hàm format ngày giờ
        function formatDateTime(dateTimeStr) {
            const date = new Date(dateTimeStr);
            return date.toLocaleString('vi-VN');
        }

        // Hàm lấy class cho trạng thái
        function getStatusClass(status) {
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
        $.ajax({
                url: '/api/user/current',
                type: 'GET',
                success: function(user) {
                    console.log('User info:', user);
                    showOrderConfirmation(user);
                },
                error: function() {
                    alert('Vui lòng đăng nhập để tiếp tục đặt hàng!');
                    window.location.href = '/dangnhap';
                }
            });

        function showOrderConfirmation(user) {
            $('#customerName').text(user.fullname || user.username);
            $('#customerEmail').text(user.email);
        }

        // Hàm hiển thị chi tiết đơn hàng - đã được di chuyển ra ngoài
        function toggleOrderDetails(orderId) {
            const order = window.orderData.find(o => o.orderId === orderId);
            if (!order) return;

            // Cập nhật thông tin vào modal
            $('#modalOrderId').text(order.orderId);
            $('#modalOrderDate').text(order.orderDate);
            $('#modalOrderStatus').html('<span class="order-status ' + getStatusClass(order.status) + '">' + order.status + '</span>');

            // Cập nhật danh sách sản phẩm
            let itemsHtml = '';
            order.orderDetails.forEach(detail => {
                itemsHtml += '<tr>' +
                    '<td style="text-align: left;">' + detail.productName + '</td>' +
                    '<td style="text-align: center;">' + detail.quantity + '</td>' +
                    '<td style="text-align: right;">' + formatCurrency(detail.unitPrice) + '</td>' +
                    '<td style="text-align: right;">' + formatCurrency(detail.totalPrice) + '</td>' +
                    '</tr>';
            });
            $('#modalOrderItems').html(itemsHtml);

            // Cập nhật tổng tiền
            $('#modalTotalAmount').text(formatCurrency(order.totalAmount));

            // Hiển thị modal
            $('#orderDetailModal').css('display', 'block');
        }

        function closeOrderDetailModal() {
            $('#orderDetailModal').css('display', 'none');
        }

        $(document).ready(function () {
            $('#logoutBtn').click(function (e) {
                e.preventDefault();
                $.ajax({
                    url: '/api/user/logout',
                    type: 'GET',
                    success: function (response) {
                        window.location.href = 'dangnhap';
                    },
                    error: function () {
                        alert("Lỗi khi đăng xuất");
                    }
                });
            });

            // Thêm biến để lưu trữ dữ liệu đơn hàng
            window.orderData = [];

            // Cập nhật hàm loadOrders để lưu dữ liệu
            function loadOrders() {
                $.ajax({
                    url: '/api/orders/my-orders',
                    type: 'GET',
                    success: function(orders) {
                        const tableBody = $('#ordersTableBody');
                        tableBody.empty();

                        if (typeof orders === 'string') {
                            tableBody.append(
                                '<tr>' +
                                    '<td colspan="5" class="text-align: center;">' + orders + '</td>' +
                                '</tr>'
                            );
                            return;
                        }

                        // Lưu dữ liệu đơn hàng để sử dụng sau này
                        window.orderData = orders;

                        orders.forEach(function(order) {
                            let mainRow = 
                                '<tr>' +
                                    '<td>' + order.orderId + '</td>' +
                                    '<td>' + order.orderDate + '</td>' +
                                    '<td>' + formatCurrency(order.totalAmount) + '</td>' +
                                    '<td>' +
                                        '<span class="order-status ' + getStatusClass(order.status) + '">' +
                                            order.status +
                                        '</span>' +
                                    '</td>' +
                                    '<td>' +
                                        '<button class="view-detail-btn" onclick="toggleOrderDetails(' + order.orderId + ')">' +
                                            'Xem chi tiết' +
                                        '</button>' +
                                    '</td>' +
                                '</tr>';

                            tableBody.append(mainRow);
                        });
                    },
                    error: function(xhr) {
                        if (xhr.status === 401) {
                            window.location.href = '/dangnhap';
                        } else {
                            console.error('Error:', xhr.responseText);
                            alert('Có lỗi xảy ra khi tải danh sách đơn hàng');
                        }
                    }
                });
            }

            // Tải danh sách đơn hàng khi trang được load
            loadOrders();

            // Đóng modal khi click bên ngoài
            $(window).click(function(event) {
                if (event.target == document.getElementById('orderDetailModal')) {
                    closeOrderDetailModal();
                }
            });
        });
    </script>
</head>
<body>
    <header class="header">
        <div class="container">
            <div class="logo"> 
                <a href="/trangchu">
                    <img src="/data/logo/logotrangchu.png" alt="LogoTrangChu"  width="100" height="100">
                </a>
            </div>
            <div class="search-bar">
                <input type="text" placeholder="Tìm kiếm">
                <button class="close-btn">
                    <img src="/data/logo/sreach-logo.png" alt="SreachLogo" width="35" height="35">
                </button>
            </div>
            <div class="cart">
                <a href="/giohang">
                    <img src="/data/logo/cart.png" alt="Giỏ hàng">
                </a>
                <a href="/giohang">Giỏ Hàng</a>
            </div>
            <div class="auth-links">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <div class="dropdown">
                            <a href="#" onclick="toggleDropdown(event)">Tài khoản</a>
                            <ul class="dropdown-menu">
                                <li><a href="/taikhoan">Thông tin chi tiết</a></li>
                                <li><a href="/doimatkhau">Đổi mật khẩu</a></li>
                                <li><a href="/donhangdadat">Đơn hàng đã đặt</a></li>
                                <li><a href="#" id="logoutBtn">Đăng xuất</a></li>
                            </ul>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <a href="/dangnhap">Đăng nhập</a> | <a href="/dangki">Đăng ký</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </header>
    <div class="frame">
        <a href="javascript:void(0)" onclick="toggleMenu()">Danh mục sản phẩm</a>
    </div>
    <div class="home">
        <div class="home-container">
            <h2>Danh Sách Đơn Hàng Đã Đặt</h2>
            <table>
                <thead>
                    <tr>
                        <th>Mã Đơn Hàng</th>
                        <th>Ngày Đặt</th>
                        <th>Tổng Tiền</th>
                        <th>Trạng Thái</th>
                        <th>Chi Tiết</th>
                    </tr>
                </thead>
                <tbody id="ordersTableBody">
                    <!-- Dữ liệu đơn hàng sẽ được thêm vào đây bằng JavaScript -->
                </tbody>
            </table>
        </div>
    </div>

    <!-- Modal chi tiết đơn hàng -->
    <div id="orderDetailModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <span class="close-modal" onclick="closeOrderDetailModal()">&times;</span>
                <h2>Chi tiết đơn hàng #<span id="modalOrderId"></span></h2>
            </div>
            <div class="order-info">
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
                <table>
                    <thead>
                        <tr>
                            <th style="text-align: left;">Tên sản phẩm</th>
                            <th style="text-align: center;">Số lượng</th>
                            <th style="text-align: right;">Đơn giá</th>
                            <th style="text-align: right;">Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody id="modalOrderItems">
                    </tbody>
                </table>
            </div>
            <div class="order-total">
                <p class="final-amount">Tổng thanh toán: <span id="modalTotalAmount">0đ</span></p>
            </div>
            <div class="modal-buttons">
                <button class="close-btn" onclick="closeOrderDetailModal()">Đóng</button>
            </div>
        </div>
    </div>

    <footer class="footer">
        <div class="footer-top">
            <div class="footer-top-frame">
                <img src="/data/logo/free_shipping.png" alt="Free Shipping">
                <p>Miễn phí giao hàng trong phạm vi 2km<br>Giao hàng siêu tốc</p>
            </div>
           <div class="footer-top-frame">
                <img src="/data/logo/hang-chat-luong.png" alt="100% Chính Hãng">
                <p>Hàng đảm bảo chính hãng</p>
           </div>
        </div>
        <div class="footer-bottom">
            <div class="footer-container">
                <div class="footer-info">
                    <h3>H Market</h3>
                    <p>Địa chỉ: Xóm Cuốn Cờ, Xã Khôi Kỳ, Huyện Đại Từ, Tỉnh Thái Nguyên</p>
                    <p>Số điện thoại: 0926858529</p>
                    <p>Email: hoanggvv2004@gmail.com</p>
                </div>
                <div class="footer-contact">
                    <p>Liên hệ với chúng tôi</p>
                    <div class="social-icons">
                        <a href="https://www.facebook.com/hwangvis.204" target="_blank">
                            <img src="/data/logo/Facebook_Logo.png" alt="Facebook">
                        </a>
                        <a href="https://zalo.me/0926858529" target="_blank">
                            <img src="/data/logo/zalo-icon.png" alt="Zalo">
                        </a> 
                    </div>
                </div>
            </div>
        </div>
    </footer>
</body>
</html>