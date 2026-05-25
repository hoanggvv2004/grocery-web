<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>H Market</title>
    <link rel="stylesheet" href="/css/dathang.css">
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

        $(document).ready(function () {
            // Lấy tổng tiền từ URL
            const urlParams = new URLSearchParams(window.location.search);
            const total = urlParams.get('total') || '0';
            
            // Format số tiền theo định dạng Việt Nam
            const formattedTotal = new Intl.NumberFormat('vi-VN').format(total) + 'đ';
            
            // Cập nhật hiển thị
            $('.order-summary .temp-total').text(formattedTotal);
            $('.order-summary .final-total').text(formattedTotal);

            // Xử lý chọn phương thức thanh toán
            $('.payment-option').click(function() {
                $('.payment-option').removeClass('active');
                $(this).addClass('active');
            });

            // Xử lý submit form đặt hàng
            $('.confirm-button').click(function(e) {
                e.preventDefault();

                // Lấy thông tin từ form
                const receiverName = $('#receiverName').val();
                const phone = $('#phone').val();
                const address = $('#address').val();
                const paymentMethod = $('.payment-option.active').attr('id') === 'cash-btn' ? 'CASH' : 'ONLINE';

                // Validate form
                if (!receiverName || !phone || !address) {
                    alert('Vui lòng điền đầy đủ thông tin!');
                    return;
                }

                // Gửi request tạo đơn hàng
                $.ajax({
                    url: '/api/orders/create-from-cart',
                    type: 'POST',
                    contentType: 'application/json',
                    data: JSON.stringify({
                        receiverName: receiverName,
                        phone: phone,
                        address: address,
                        paymentMethod: paymentMethod
                    }),
                    success: function(response) {
                        alert('Đặt hàng thành công!');
                        window.location.href = '/dathangthanhcong';
                    },
                    error: function(xhr) {
                        if (xhr.status === 401) {
                            alert('Bạn chưa đăng nhập! Vui lòng đăng nhập để đặt hàng.');
                            window.location.href = '/dangnhap';
                        } else {
                            alert(xhr.responseText || 'Có lỗi xảy ra khi đặt hàng!');
                        }
                    }
                });
            });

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
        <div class="card">
            <h2>Thông tin đặt hàng</h2>
            <div class="input-group">
                <label>Họ và tên người nhận:</label>
                <input type="text" id="receiverName" placeholder="Nhập tên người nhận" required>
            </div>
            <div class="input-group">
                <label>Số điện thoại:</label>
                <input type="text" id="phone" placeholder="Nhập số điện thoại" required>
            </div>
            <div class="input-group">
                <label>Địa chỉ giao hàng:</label>
                <input type="text" id="address" placeholder="Nhập rõ số nhà, tên đường" required>
            </div>
        </div>
        <div class="card">
            <h2>Phương thức thanh toán & Tổng tiền</h2>
            <div class="payment-section">
                <div class="payment-method">
                    <button id="cash-btn" class="payment-option active">💵 Tiền mặt</button>
                    <button id="online-btn" class="payment-option">💳 Thanh toán online</button>
                </div>
                <div class="order-summary">
                    <p><strong>Tổng tiền:</strong> <span class="temp-total">0đ</span></p>
                    <p><strong>Khuyến mãi:</strong> <span>0đ</span></p>
                    <p><strong>Thành tiền:</strong> <span class="final-total">0đ</span></p>
                    <p>(Giá đã bao gồm VAT)</p>
                    <button class="confirm-button">Xác nhận đặt hàng</button>
                </div>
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