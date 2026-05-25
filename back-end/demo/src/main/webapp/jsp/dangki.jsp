<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Đăng kí</title>
    <link rel="stylesheet" href="/css/dangki.css" />
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</head>
<body>
    <div class="container">
        <a href="trangchu">
            <img src="/data/logo/home-logo.png" alt="Logo Trang Chủ" class="home-logo" />
        </a>
        <div class="logo">
            <img src="/data/logo/logo.png" alt="Logo" />
        </div>
        <h2>Đăng kí</h2>

        <form id="signup-form">
            <div class="input-container">
                <label for="username">Tài Khoản</label>
                <input type="text" id="username" name="username" placeholder="Nhập tài khoản" required />
            </div>

            <div class="input-container">
                <label for="password">Mật khẩu</label>
                <input type="password" id="password" name="password" placeholder="Nhập mật khẩu" required />
            </div>

            <div class="input-container">
                <label for="confirm-password">Xác nhận mật khẩu</label>
                <input type="password" id="confirm-password" name="confirm-password" placeholder="Nhập lại mật khẩu" required />
            </div>

            <div class="input-container">
                <label for="fullname">Họ và tên</label>
                <input type="text" id="fullname" placeholder="Nhập họ tên của bạn" />
            </div>
            
            <p id="error-message" style="color: red;"></p>

            <button class="btn" type="submit">ĐĂNG KÝ</button>
        </form>

        <div class="register">Đã có tài khoản? <a href="dangnhap">ĐĂNG NHẬP</a></div>
    </div>

    <script>
        $(document).ready(function () {
            $("#signup-form").submit(function (event) {
                event.preventDefault();

                let username = $("#username").val().trim();
                let password = $("#password").val().trim();
                let confirmPassword = $("#confirm-password").val().trim();
                let fullname = $("#fullname").val().trim();
                // Nếu bạn muốn thêm các trường khác, nhớ thêm id input tương ứng trong form
                let email = $("#email").val() ? $("#email").val().trim() : "";
                let phone = $("#phone").val() ? $("#phone").val().trim() : "";
                let address = $("#address").val() ? $("#address").val().trim() : "";
                let errorMessage = $("#error-message");

                // Kiểm tra các trường bắt buộc
                if (!username || !password || !confirmPassword || !fullname) {
                    errorMessage.text("Vui lòng nhập đầy đủ tài khoản, mật khẩu, xác nhận mật khẩu và họ tên!");
                    return;
                }

                if (password !== confirmPassword) {
                    errorMessage.text("Mật khẩu xác nhận không khớp!");
                    return;
                } 

                errorMessage.text(""); // Xóa lỗi nếu có

                $.ajax({
                    url: "http://localhost:8080/api/user/register",
                    type: "POST",
                    contentType: "application/json",
                    data: JSON.stringify({
                        username: username,
                        password: password,
                        fullname: fullname,
                        email: email,
                        phone: phone,
                        address: address,
                        url: null,
                        role: "CUSTOMER"
                    }),
                    success: function (response) {
                        alert("Đăng ký thành công!");
                        window.location.href = "/dangnhap";
                    },
                    error: function (xhr) {
                        let result = xhr.responseJSON ? xhr.responseJSON.message : "Đăng ký thất bại!";
                        errorMessage.text(result);
                    }
                });
            });
        });
    </script>
</body>
</html>
