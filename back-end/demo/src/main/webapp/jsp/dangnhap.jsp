<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Đăng Nhập</title>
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
        <h2>Đăng nhập</h2>
       <form id="signin-form">
            <div class="input-container">
                <label for="username">Tài Khoản</label>
                <input type="text" id="username" placeholder="Nhập tài khoản" />
            </div>
            <div class="input-container">
                <label for="password">Mật khẩu</label>
                <input type="password" id="password" placeholder="Nhập mật khẩu" />
            </div>
            <button class="btn" type="submit">ĐĂNG NHẬP</button>
            <p id="error-message" style="color:red;"></p>
            <div class="register">
                Chưa có tài khoản? <a href="dangki">ĐĂNG KÍ</a>
            </div>
        </form>
    </div>
</body>
    <script>
        document.getElementById("signin-form").addEventListener("submit", async function(event) {
            event.preventDefault(); // Chặn form gửi đi mặc định

            let username = document.getElementById("username").value;
            let password = document.getElementById("password").value;
            let errorMessage = document.getElementById("error-message");

            // Gửi request đến API
            let response = await fetch("http://localhost:8080/api/user/login", {
                method: "POST",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify({
                    username: username,
                    password: password
                })
            });

            let result = await response.json();

            if (response.ok) {
                // alert(result.message);
                if(result.role == "CUSTOMER"){
                    window.location.href = "trangchu";
                } else if(result.role == "ADMIN") {
                    window.location.href = "/admin/trangchu";
                } else {
                    window.location.href = "trangchu";
                }
            } else {
                errorMessage.textContent = result.message; // Hiển thị lỗi từ API
            }
        });
    </script>
</html>
