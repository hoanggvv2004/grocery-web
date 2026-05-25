<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>H Market</title>
    <link href="/css/doimatkhau.css" rel="stylesheet"/>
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
        <div class="content">
            <div class="change-password-container">
                <h2>Đổi mật khẩu</h2>
                <form id="changePasswordForm">
                    <label for="currentPassword">Mật khẩu hiện tại:</label>
                    <input type="password" id="currentPassword" name="currentPassword" required>
        
                    <label for="newPassword">Mật khẩu mới:</label>
                    <input type="password" id="newPassword" name="newPassword" required>

                    <label for="confirmPassword">Nhập lại mật khẩu mới:</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" required>
        
                    <button type="submit">Đổi mật khẩu</button>
                </form>
                <div id="message"></div>
            </div>
        </div>
    </div>
</body>
<script>
    $('#changePasswordForm').on('submit', function (e) {
        e.preventDefault();

        const currentPassword = $('#currentPassword').val();
        const newPassword = $('#newPassword').val();
        const confirmPassword = $('#confirmPassword').val();

        if (newPassword !== confirmPassword) {
            $('#message').text("Mật khẩu nhập lại không khớp!").css('color', 'red');
            return;
        }

        const data = {
            currentPassword: currentPassword,
            newPassword: newPassword
        };

        $.ajax({
            url: "/api/user/change-password",
            method: 'POST',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function (res) {
                $('#message').text(res.message).css('color', 'green');
                $('#changePasswordForm')[0].reset(); // Reset form sau khi thành công
            },
            error: function (xhr) {
                const res = xhr.responseJSON;
                $('#message').text(res.message).css('color', 'red');
            }
        });
    });
</script>
</html>