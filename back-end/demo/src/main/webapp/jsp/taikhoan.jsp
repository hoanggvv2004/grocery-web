<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thông tin cá nhân</title>
     <link rel="stylesheet" href="/css/taikhoan.css">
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
            // Gọi API khi trang vừa load
            $.ajax({
                url: "http://localhost:8080/api/user/information",
                method: "GET",
                success: function (user) {
                    // Gán dữ liệu vào các ô input
                    $('#username').val(user.username);
                    $('#fullname').val(user.fullname);
                    $('#email').val(user.email);
                    $('#phone').val(user.phone);
                    $('#address').val(user.address);

                    // Nếu có ảnh đại diện thì hiển thị (giả sử trả về user.avatar là URL)
                    if (user.avatar) {
                        $('#avatar').attr('src', user.avatar);
                    } else {
                        $('#avatar').attr('src', 'default-avatar.png'); // ảnh mặc định nếu không có
                    }
                },
                error: function (xhr) {
                    if (xhr.status === 401) {
                        alert("Bạn chưa đăng nhập. Vui lòng đăng nhập lại.");
                        window.location.href = "dangnhap"; 
                    } else {
                        alert("Không thể tải thông tin người dùng.");
                    }
                }
            });
        });
        $(document).ready(function() {
            $('#updateUserBtn').click(function(e) {
                e.preventDefault();

                // Lấy dữ liệu từ form
                const userData = {
                    fullname: $('#fullname').val(),
                    email: $('#email').val(),
                    phone: $('#phone').val(),
                    address: $('#address').val()
                };

                $.ajax({
                    url: 'http://localhost:8080/api/user/update-info',
                    type: 'POST',
                    contentType: 'application/json',
                    data: JSON.stringify(userData),
                    success: function(response) {
                        alert(response.message);
                    },
                    error: function(xhr) {
                        if (xhr.responseJSON && xhr.responseJSON.message) {
                            alert("Lỗi: " + xhr.responseJSON.message);
                        } else {
                            alert("Có lỗi xảy ra khi cập nhật thông tin.");
                        }
                    }
                });
            });
        });
         $(document).ready(function () {
            $('#logoutBtn').click(function (e) {
                e.preventDefault(); // Ngăn chuyển trang
                $.ajax({
                    url: 'http://localhost:8080/api/user/logout',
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
    <link href="/css/trangchu.css" rel="stylesheet"/>
</head>
<body>
    <header class="header">
    <div class="container">
    <div class="logo">
    <a href="/trangchu">
    <img alt="LogoTrangChu" height="100" src="/data/logo/logotrangchu.png" width="100"/>
    </a>
    </div>
    <div class="search-bar">
    <input placeholder="Tìm kiếm" type="text"/>
    <button class="close-btn">
    <img alt="SreachLogo" height="35" src="/data/logo/sreach-logo.png" width="35"/>
    </button>
    </div>
    <div class="cart">
    <a href="/giohang">
    <img alt="Giỏ hàng" src="/data/logo/cart.png"/>
    </a>
    <a href="/giohang">Giỏ Hàng</a>
    </div>
    <div class="auth-links">
        <% if (session.getAttribute("user") != null) { %>
            <div class="dropdown">
                <a href="#" onclick="toggleDropdown(event)">Tài khoản</a>
                <ul class="dropdown-menu" id="accountDropdown">
                    <li><a href="/taikhoan">Thông tin chi tiết</a></li>
                    <li><a href="/doimatkhau">Đổi mật khẩu</a></li>
                    <li><a href="/donhangdadat">Đơn hàng đã đặt</a></li>
                    <li><a href="dangnhap">Đăng xuất</a></li>
                </ul>
            </div>
        <% } else { %>
            <a href="/dangnhap">Đăng nhập</a> | <a href="/dangki">Đăng ký</a>
        <% } %>
    </div>
    </div>
    </header>
    <div class="profile-container">
    <div class="profile-card">
        <div class="avatar-section" style="display:flex; flex-direction:column; align-items:center;">
            <form id="avatarForm" enctype="multipart/form-data">
                <div class="form-group">
                    <img class="avatar-img" id="avatar" alt="Avatar" />
                    <input type="file" name="image" id="imageInput" accept="image/*" required style="display: none;">
                </div>
                <button type="button" id="updateAvatarBtn" class="update-btn" style="min-width:140px;height:40px;white-space:nowrap;display:inline-flex;align-items:center;justify-content:center;margin-top:8px;">Cập nhật ảnh</button>
            </form>
        </div>

        <div class="info-section">
        <div class="form-row">
            <label for="username">Tài khoản:</label>
            <input type="text" name="username" id="username" readonly>
        </div>
        <div class="form-row">
            <label for="fullname">Họ và tên:</label>
            <input type="text" name="fullname" id="fullname">
        </div>
        <div class="form-row">
            <label for="email">Email:</label>
            <input type="text" name="email" id="email">
        </div>
        <div class="form-row">
            <label for="phone">Số điện thoại:</label>
            <input type="text" name="phone" id="phone">
        </div>
        <div class="form-row">
            <label for="address">Địa chỉ:</label>
            <input type="text" name="address" id="address">
        </div>

        <div class="form-row button-row" style="display:flex; gap:12px; align-items:center;">
            <button class="update-btn" id="updateUserBtn" style="min-width:140px;height:40px;white-space:nowrap;display:inline-flex;align-items:center;justify-content:center;">Cập nhật thông tin</button>
            <a href="change_password" class="update-btn" style="min-width:140px;height:40px;white-space:nowrap;text-decoration: none;display:inline-flex;align-items:center;justify-content:center;">Đổi mật khẩu</a>
        </div>
        </div>
    </div>
    </div>
    <footer style="margin-top: 595px;" class="footer">
        <div class="footer-top">
            <div class="footer-top-frame">
                <img alt="Free Shipping" src="/data/logo/free_shipping.png"/>
                <p>Miễn phí giao hàng trong phạm vi 2km<br/>Giao hàng siêu tốc</p>
            </div>
            <div class="footer-top-frame">
                <img alt="100% Chính Hãng" src="/data/logo/hang-chat-luong.png"/>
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
                            <img alt="Facebook" src="/data/logo/Facebook_Logo.png"/>
                        </a>
                        <a href="https://zalo.me/0926858529" target="_blank">
                            <img alt="Zalo" src="/data/logo/zalo-icon.png"/>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </footer>
</body>
