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
            min-width: 900px;
        }

        h2 {
            margin-bottom: 20px;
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
            flex-wrap: wrap; /* Cho phép xuống dòng nếu màn hình nhỏ */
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

        .table-container {
            max-height: 800px; /* Giới hạn chiều cao bảng */
            overflow-y: auto;  /* Chỉ cuộn tbody */
        }

        table {
            width: 100%;
            border-collapse: collapse;
            table-layout: auto;
        }
        thead {
            position: sticky;
            top: 0;
            background: #f4f4f4; 
            z-index: 2;
            border: 1px solid #ddd;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
            min-width: 120px;
        }

        th {
            background-color: #f4f4f4;
        }
        td {
            height: 85px;
        }
        th:nth-child(4), td:nth-child(4){
            width: 25%;
        }
        th:nth-child(6), td:nth-child(6){
            width: 10%;
        }

        .actions {
            display: flex;
            gap: 5px;
            align-items: center;
            justify-content: center;
            height: 100%;
        }
        .edit, .delete {
            cursor: pointer;
            padding: 5px 5px;
            color: #ec211f;
            border-radius: 3px;
            background-color: white;
            border: 1px solid #ec211f;
        }
        .edit:hover, .delete:hover {
            background-color: #ec211f;
            color: white;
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
                    <h2>Danh Sách Khách Hàng</h2>
                    <div class="search-container">
                        <b>Tìm Kiếm Thông Tin Khách Hàng</b>
                        <div class="search-fields">
                            <div>
                                <label>Tên Khách Hàng</label>
                                <input type="text" id="searchFullname" placeholder="Nhập họ tên...">
                            </div>
                            <div>
                                <label>Tài Khoản</label>
                                <input type="text" id="searchUsername" placeholder="Nhập tài khoản..." >
                            </div>
                            <div>
                                <label>Số Điện Thoại</label>
                                <input type="text" id="searchPhone" placeholder="Nhập số điện thoại...">
                            </div>
                            <div>
                                <label>Email</label>
                                <input type="text" id="searchEmail" placeholder="Nhập email">
                            </div>
                            <button class="sreach-button" id="searchBtn" style="font-size:16px">Tìm Kiếm</button>
                        </div>
                    </div>
                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>Tên khách hàng</th>
                                    <th>Tài khoản</th>
                                    <th>Mật khẩu</th>
                                    <th>Địa chỉ</th>
                                    <th>Số điện thoại</th>
                                    <th>Email</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <!-- Dữ liệu sẽ được render bằng JavaScript -->
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal chỉnh sửa -->
    <div id="editModal" style="display:none; position:fixed; top:0; left:0; width:100vw; height:100vh; background:rgba(0,0,0,0.3); align-items:center; justify-content:center; z-index:2000;">
      <div style="background:#fff; padding:30px; border-radius:8px; min-width:350px; position:relative;">
        <h3>Chỉnh sửa khách hàng</h3>
        <form id="editForm">
          <input type="hidden" id="editUserId">
          <div style="margin-bottom:10px;">
            <label>Họ tên:</label>
            <input type="text" id="editFullname" required style="width:100%; padding:6px;">
          </div>
          <div style="margin-bottom:10px;">
            <label>Địa chỉ:</label>
            <input type="text" id="editAddress" style="width:100%; padding:6px;">
          </div>
          <div style="margin-bottom:10px;">
            <label>Số điện thoại:</label>
            <input type="text" id="editPhone" style="width:100%; padding:6px;">
          </div>
          <div style="margin-bottom:10px;">
            <label>Email:</label>
            <input type="email" id="editEmail" style="width:100%; padding:6px;">
          </div>
          <button type="submit" style="margin-top:10px;">Lưu</button>
          <button type="button" onclick="closeEditModal()" style="margin-top:10px;">Hủy</button>
        </form>
      </div>
    </div>
</body>
</html>
<script>
    let currentEditUser = null;
    
    function editUser(userId) {
        fetch('/api/user/id/' + userId)
            .then(res => res.json())
            .then(user => {
                currentEditUser = user;
                document.getElementById('editUserId').value = user.userID;
                document.getElementById('editFullname').value = user.fullname || '';
                document.getElementById('editAddress').value = user.address || '';
                document.getElementById('editPhone').value = user.phone || '';
                document.getElementById('editEmail').value = user.email || '';
                document.getElementById('editModal').style.display = 'flex';
            });
    }
    
    function closeEditModal() {
        document.getElementById('editModal').style.display = 'none';
    }
    
    document.getElementById('editForm').onsubmit = function(e) {
        e.preventDefault();
        const userId = document.getElementById('editUserId').value;
        const data = {
            userID: userId,
            fullname: document.getElementById('editFullname').value,
            address: document.getElementById('editAddress').value,
            phone: document.getElementById('editPhone').value,
            email: document.getElementById('editEmail').value
        };
        fetch('/api/user/admin-update-info', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(data)
        })
        .then(res => res.json())
        .then(result => {
            alert(result.message || 'Cập nhật thành công!');
            closeEditModal();
            location.reload();
        })
        .catch(() => {
            alert('Có lỗi khi cập nhật!');
        });
    };
    
    function renderUsers(users) {
        var html = "";
        for (var i = 0; i < users.length; i++) {
            var user = users[i];
            html += '<tr>';
            html +=   '<td>' + (user.fullname || "") + '</td>';
            html +=   '<td>' + (user.username || "") + '</td>';
            html +=   '<td>' + (user.password || "") + '</td>';
            html +=   '<td>' + (user.address || "") + '</td>';
            html +=   '<td>' + (user.phone || "") + '</td>';
            html +=   '<td>' + (user.email || "") + '</td>';
            html +=   '<td class="actions">';
            html +=     '<button class="edit" onclick="editUser(' + user.userID + ')">✏️</button>';
            html +=     '<button class="delete" onclick="deleteUser(' + user.userID + ')">🗑️</button>';
            html +=   '</td>';
            html += '</tr>';
        }
        document.querySelector("table tbody").innerHTML = html;
    }

    function searchUsers() {
        const fullname = document.getElementById('searchFullname').value.trim();
        const username = document.getElementById('searchUsername').value.trim();
        const phone = document.getElementById('searchPhone').value.trim();
        const email = document.getElementById('searchEmail').value.trim();
        let url = "/api/user/search?role=CUSTOMER";
        if (fullname) url += `&fullname=${'$'}{encodeURIComponent(fullname)}`;
        if (username) url += `&username=${'$'}{encodeURIComponent(username)}`;
        if (phone) url += `&phone=${'$'}{encodeURIComponent(phone)}`;
        if (email) url += `&email=${'$'}{encodeURIComponent(email)}`;
        fetch(url)
            .then(res => res.json())
            .then(users => {
                renderUsers(users);
            });
    }

    document.getElementById('searchBtn').onclick = function() {
        searchUsers();
    };

    document.addEventListener("DOMContentLoaded", function() {
        // Load all customers ban đầu
        fetch("/api/user/role/CUSTOMER")
            .then(res => res.json())
            .then(users => {
                renderUsers(users);
            });
    });
    
    function deleteUser(userId) {
        if (confirm("Bạn có chắc muốn xóa người dùng này?")) {
            fetch('/api/user/delete/' + userId, { method: "DELETE" })
                .then(res => res.json())
                .then(data => {
                    alert(data.message || "Đã xóa!");
                    location.reload();
                });
        }
    }
    </script>
