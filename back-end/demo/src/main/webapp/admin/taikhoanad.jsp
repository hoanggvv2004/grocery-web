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
            event.preventDefault();
            event.stopPropagation();
            var menu = document.getElementById('accountDropdown');
            menu.style.display = (menu.style.display === 'block') ? 'none' : 'block';
        }
        document.addEventListener('click', function(e) {
            var menu = document.getElementById('accountDropdown');
            if (menu && menu.style.display === 'block' && !menu.contains(e.target) && e.target.id !== 'logoutBtn') {
                menu.style.display = 'none';
            }
        });
        $(function() {
            $('#logoutBtn').on('click', function(e) {
                e.preventDefault();
                fetch('/api/user/logout', { method: 'GET' })
                    .then(() => window.location.href = '/dangnhap')
                    .catch(() => alert('Lỗi khi đăng xuất!'));
            });
        });
        $(document).ready(function () {
            // Gọi API khi trang vừa load để điền thông tin user vào các ô input
            $.ajax({
                url: "/api/user/information",
                method: "GET",
                success: function (user) {
                    $('#username').val(user.username);
                    $('#fullname').val(user.fullname);
                    $('#email').val(user.email);
                    $('#phone').val(user.phone);
                    $('#address').val(user.address);
                    if (user.avatar) {
                        $('#avatar').attr('src', user.avatar);
                    } else {
                        $('#avatar').attr('src', 'default-avatar.png');
                    }
                },
                error: function (xhr) {
                    if (xhr.status === 401) {
                        alert("Bạn chưa đăng nhập. Vui lòng đăng nhập lại.");
                        window.location.href = "/dangnhap";
                    } else {
                        alert("Không thể tải thông tin người dùng.");
                    }
                }
            });
            // Cập nhật thông tin
            $('#updateUserBtn').click(function(e) {
                e.preventDefault();
                const userData = {
                    fullname: $('#fullname').val(),
                    email: $('#email').val(),
                    phone: $('#phone').val(),
                    address: $('#address').val()
                };
                $.ajax({
                    url: '/api/user/update-info',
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
    </script>
</head>
<body>
    <header class="header">
        <div class="container">
            <div class="logo"> 
                <a href="/admin/trangchu">
                    <img src="/data/logo/logotrangchu.png" alt="LogoTrangChu" width="100" height="100">
                </a>
            </div>
            <div class="auth-links">
                <div class="dropdown" style="position:relative; display:inline-block;">
                    <a href="#" onclick="toggleDropdown(event)" style="color:white; cursor:pointer;">Xin chào, admin &#9662;</a>
                    <ul class="dropdown-menu" id="accountDropdown" style="display:none; position:absolute; right:0; background:#fff; color:#222; min-width:180px; box-shadow:0 2px 8px rgba(0,0,0,0.12); border-radius:6px; margin-top:8px; padding:0; list-style:none; z-index:2000;">
                        <li><a href="/admin/taikhoanad" style="display:block; padding:10px 18px; text-decoration:none; color:#222;">Thông tin tài khoản</a></li>
                        <li><a href="/admin/doimatkhauad" style="display:block; padding:10px 18px; text-decoration:none; color:#222;">Đổi mật khẩu</a></li>
                        <li><a href="#" id="logoutBtn" style="display:block; padding:10px 18px; text-decoration:none; color:#222;">Đăng xuất</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </header>
    <div class="home" style="margin-top:100px;">
        <div class="home-container">
            <main class="content">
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
                                <button class="update-btn" id="updateUserBtn" style="min-width:140px;height:40px;white-space:nowrap;">Cập nhật thông tin</button>
                                <a href="change_password" class="update-btn" style="min-width:120px;height:40px;white-space:nowrap;text-decoration: none;display:inline-flex;align-items:center;justify-content:center;">Đổi mật khẩu</a>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>
</body>
