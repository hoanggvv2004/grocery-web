<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>H Market</title>
    <link rel="stylesheet" href="/css/dathangthanhcong.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        function toggleDropdown(event) {
            event.preventDefault(); // Ngăn reload
            event.stopPropagation(); // Không lan ra ngoài
            const dropdown = event.target.closest('.dropdown');
            dropdown.classList.toggle('show');
        }

        // Ẩn dropdown khi click bên ngoài
        document.addEventListener('click', function (e) {
            document.querySelectorAll('.dropdown').forEach(function (dropdown) {
                if (!dropdown.contains(e.target)) {
                    dropdown.classList.remove('show');
                }
            });
        });

        $(document).ready(function () {
            $('#logoutBtn').click(function (e) {
                e.preventDefault(); // Ngăn chuyển trang
                $.ajax({
                    url: '/api/user/logout',
                    type: 'GET',
                    success: function (response) {
                        // Logout thành công → chuyển về trang login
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
        <div class="order-success">
            <h2>Đơn hàng của bạn đã được đặt thành công</h2>
            <div class="divider">
                <span></span>
                <p>Tiếp tục mua sắm?</p>
                <span></span>
            </div>
            <div class="buttons">
                <a href="/trangchu" class="btn">Quay về trang chủ</a>
                <span>Hoặc</span>
                <a href="/donhangdadat" class="btn">Xem các đơn hàng đã mua</a>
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