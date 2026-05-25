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
        
        h2 {
            margin-bottom: 20px;
        }
        .content-container{
            background: white;
            padding: 20px 40px 20px 40px ;
            margin-bottom: 20px;
            box-shadow: 0px 0px 5px rgba(0, 0, 0, 0.1);
            max-height: 1100px;
            min-height: 1100px; 
        }
        .content-head{
            display: flex;
            justify-content: space-between;
        }
        .table-container {
            overflow-x: auto;
            margin-top: 10px;
            max-height: 850px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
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
        }
        th {
            background-color: #f4f4f4;
        }

        th:nth-child(2), th:nth-child(4), th:nth-child(5), td:nth-child(2), td:nth-child(4) {
            width: 15%;
        }
        th:nth-child(3), td:nth-child(3){
            width: 20%;
        }
        .actions {
            display: flex;
            gap: 5px;
            align-items: center;
            justify-content: center;
            height: 40px;
        }
        .actions button {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 5px 8px;
            border: 1px solid #ec211f;
            background: white;
            color: #ec211f;
            border-radius: 3px;
            cursor: pointer;
            font-size: 16px;
        }
        .actions button:hover {
            background: #ec211f;
            color: white;
        }
        th:last-child, td:last-child {
            min-width: 90px;
            width: 90px;
        }
        .add-button {
            background: white;
            color: #ec211f;
            padding: 10px;
            border: 1px solid #ec211f;
            cursor: pointer;
            border-radius: 3px;
        }

        .add-button:hover {
            background-color: #ec211f;
            color:white;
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

        .modal {
            display: none; 
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background: white;
            padding: 20px;
            border-radius: 5px;
            width: 300px;
            position: relative;
        }

        .close {
            position: absolute;
            top: 10px;
            right: 15px;
            font-size: 20px;
            cursor: pointer;
            color: #333;
        }

        .close:hover {
            color: red;
        }

        .modal-content h3 {
            margin-top: 0;
            text-align: center;
        }

        .modal-content label {
            display: block;
            font-weight: bold;
            margin-top: 10px;
            margin-bottom: 5px;
        }

        .modal-content input,
        .modal-content select {
            width: 100%;
            padding: 8px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }

        .submit-button {
            width: 100%;
            margin-top: 15px;
            padding: 10px;
            background-color: white;
            color: #ec211f;
            border: 1px solid #ec211f;
            cursor: pointer;
            border-radius: 5px;
            font-size: 16px;
        }

        .submit-button:hover {
            background-color: #ec211f;
            color: white;
        }
    </style>
    <script>
        function filterTable() {
            const nameFilter = document.getElementById("searchName").value.toLowerCase();
            const phoneFilter = document.getElementById("searchPhone").value.toLowerCase();
            const roleFilter = document.getElementById("searchRole").value.toLowerCase();
            const adminFilter = document.getElementById("searchAdmin").value; // "admin", "user" hoặc ""
    
            const rows = document.querySelectorAll("tbody tr");
    
            rows.forEach(row => {
                const name = row.cells[0].textContent.toLowerCase();
                const phone = row.cells[1].textContent.toLowerCase();
                const role = row.cells[2].textContent.toLowerCase();
                const isAdmin = row.cells[3].querySelector("input").checked ? "admin" : "user"; 
    
                // Kiểm tra xem hàng có khớp với tất cả các bộ lọc không
                if (
                    name.includes(nameFilter) &&
                    phone.includes(phoneFilter) &&
                    role.includes(roleFilter) &&
                    (adminFilter === "" || isAdmin === adminFilter)
                ) {
                    row.style.display = "";
                } else {
                    row.style.display = "none";
                }
            });
        }

        document.addEventListener("DOMContentLoaded", function () {
            var modal = document.getElementById("addEmployeeModal");
            var openModalButton = document.getElementById("openModalButton");
            var closeModalButton = document.querySelector(".close");
            var addButton = document.querySelector("#addEmployeeModal .submit-button");

            // Kiểm tra phần tử có tồn tại không trước khi gán sự kiện
            if (modal && openModalButton && closeModalButton) {
                // Hàm mở modal
                function openModal() {
                    modal.style.display = "flex"; // Hiện modal
                }

                // Hàm đóng modal
                function closeModal() {
                    modal.style.display = "none"; // Ẩn modal
                }

                // Khi bấm vào nút mở modal -> gọi hàm openModal
                openModalButton.addEventListener("click", openModal);

                // Khi bấm vào nút đóng modal (X) -> gọi hàm closeModal
                closeModalButton.addEventListener("click", closeModal);

                // Khi bấm ra ngoài modal -> cũng đóng modal
                window.addEventListener("click", function (event) {
                    if (event.target === modal) {
                        closeModal();
                    }
                });
            } else {
                console.error("Lỗi: Không tìm thấy modal hoặc nút mở/đóng modal!");
            }

            if (addButton) {
                addButton.onclick = function(e) {
                    e.preventDefault();
                    if (currentUserRole.toUpperCase() !== 'ADMIN') {
                        alert('Chỉ admin mới được thêm nhân viên!');
                        return;
                    }
                    // Lấy dữ liệu từ các trường nhập
                    var fullname = document.getElementById('employeeName').value.trim();
                    var phone = document.getElementById('employeePhone').value.trim();
                    var email = document.getElementById('employeeEmail') ? document.getElementById('employeeEmail').value.trim() : '';
                    var address = document.getElementById('employeeAddress') ? document.getElementById('employeeAddress').value.trim() : '';
                    var username = document.getElementById('employeeUsername') ? document.getElementById('employeeUsername').value.trim() : '';
                    var password = document.getElementById('employeePassword') ? document.getElementById('employeePassword').value.trim() : '';
                    var role = document.getElementById('employeeRole').value.trim() || 'EMPLOYEE';
                    // Validate cơ bản
                    if (!fullname || !phone || !username || !password) {
                        alert('Vui lòng nhập đầy đủ họ tên, số điện thoại, tài khoản và mật khẩu!');
                        return;
                    }
                    var data = {
                        fullname: fullname,
                        phone: phone,
                        email: email,
                        address: address,
                        username: username,
                        password: password,
                        role: role
                    };
                    fetch('/api/user/register', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' },
                        body: JSON.stringify(data)
                    })
                    .then(res => res.json())
                    .then(result => {
                        alert(result.message || 'Thêm nhân viên thành công!');
                        modal.style.display = 'none';
                        // Reset form
                        document.getElementById('employeeName').value = '';
                        document.getElementById('employeePhone').value = '';
                        if(document.getElementById('employeeEmail')) document.getElementById('employeeEmail').value = '';
                        if(document.getElementById('employeeAddress')) document.getElementById('employeeAddress').value = '';
                        if(document.getElementById('employeeUsername')) document.getElementById('employeeUsername').value = '';
                        if(document.getElementById('employeePassword')) document.getElementById('employeePassword').value = '';
                        fetch("/api/user/role?exclude=CUSTOMER")
                            .then(res => res.json())
                            .then(users => {
                                renderEmployees(users);
                            });
                    })
                    .catch(() => {
                        alert('Có lỗi khi thêm nhân viên!');
                    });
                }
            }
        });

        // Lấy role hiện tại từ sessionStorage hoặc backend (nếu có)
        var currentUserRole = sessionStorage.getItem('role') || 'ADMIN'; // test thử với ADMIN

        function renderEmployees(users) {
            var html = "";
            for (var i = 0; i < users.length; i++) {
                var user = users[i];
                html += '<tr>';
                html +=   '<td>' + (user.fullname || "") + '</td>';
                html +=   '<td>' + (user.phone || "") + '</td>';
                html +=   '<td>' + (user.email || "") + '</td>';
                html +=   '<td>' + (user.address || "") + '</td>';
                html +=   '<td>' + (user.username || "") + '</td>';
                html +=   '<td>' + (user.role || "") + '</td>';
                html +=   '<td class="actions">';
                if (currentUserRole.toUpperCase() === 'ADMIN') {
                    html +=     '<button class="edit" onclick="editUser(' + user.userID + ')">✏️</button>';
                    html +=     '<button class="delete" onclick="deleteUser(' + user.userID + ')">🗑️</button>';
                } else {
                    html +=     '<button class="edit" disabled title="Chỉ admin mới sửa được">✏️</button>';
                    html +=     '<button class="delete" disabled title="Chỉ admin mới xóa được">🗑️</button>';
                }
                html +=   '</td>';
                html += '</tr>';
            }
            document.querySelector("table tbody").innerHTML = html;
        }

        function deleteUser(userId) {
            if (currentUserRole.toUpperCase() !== 'ADMIN') {
                alert('Chỉ admin mới được xóa nhân viên!');
                return;
            }
            if (confirm("Bạn có chắc muốn xóa người dùng này?")) {
                fetch('/api/user/delete/' + userId, { method: "DELETE" })
                    .then(res => res.json())
                    .then(data => {
                        alert(data.message || "Đã xóa!");
                        // Reload lại danh sách nhân viên
                        fetch("/api/user/role?exclude=CUSTOMER")
                            .then(res => res.json())
                            .then(users => {
                                renderEmployees(users);
                            });
                    });
            }
        }

        function editUser(userId) {
            if (currentUserRole.toUpperCase() !== 'ADMIN') {
                alert('Chỉ admin mới được chỉnh sửa nhân viên!');
                return;
            }
            fetch('/api/user/id/' + userId)
                .then(res => res.json())
                .then(user => {
                    document.getElementById('editUserId').value = user.userID;
                    document.getElementById('editFullname').value = user.fullname || '';
                    document.getElementById('editPhone').value = user.phone || '';
                    document.getElementById('editEmail').value = user.email || '';
                    document.getElementById('editAddress').value = user.address || '';
                    document.getElementById('editRole').value = user.role || 'EMPLOYEE';
                    document.getElementById('editModal').style.display = 'flex';
                });
        }
        function closeEditModal() {
            document.getElementById('editModal').style.display = 'none';
        }

        document.addEventListener("DOMContentLoaded", function() {
            fetch("/api/user/role?exclude=CUSTOMER")
                .then(res => res.json())
                .then(users => {
                    renderEmployees(users);
                });

            var editForm = document.getElementById('editForm');
            if (editForm) {
                editForm.onsubmit = function(e) {
                    e.preventDefault();
                    const userId = document.getElementById('editUserId').value;
                    const data = {
                        userID: userId,
                        fullname: document.getElementById('editFullname').value,
                        phone: document.getElementById('editPhone').value,
                        email: document.getElementById('editEmail').value,
                        address: document.getElementById('editAddress').value,
                        role: document.getElementById('editRole').value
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
                        fetch("/api/user/role?exclude=CUSTOMER")
                            .then(res => res.json())
                            .then(users => {
                                renderEmployees(users);
                            });
                    })
                    .catch(() => {
                        alert('Có lỗi khi cập nhật!');
                    });
                };
            }
        });
        function searchEmployees() {
            const fullname = document.getElementById('searchFullname').value.trim();
            const phone = document.getElementById('searchPhone').value.trim();
            const role = document.getElementById('searchRole').value.trim();

            let url = "/api/user/search?";
            let params = [];

            if (fullname) params.push("fullname=" + encodeURIComponent(fullname));
            if (phone) params.push("phone=" + encodeURIComponent(phone));
            if (role) {
                params.push("role=" + encodeURIComponent(role));
            }
            url += params.join("&");

            fetch(url)
                .then(res => res.json())
                .then(users => {
                    // Lọc lại để loại bỏ CUSTOMER nếu backend trả về cả CUSTOMER
                    const filtered = users.filter(function(u) {
                        return u.role && u.role.toUpperCase() !== "CUSTOMER";
                    });
                    renderEmployees(filtered);
                });
        }
    </script>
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
                    <div class="content-head">
                        <h2>Nhân Viên Của Cửa Hàng</h2>
                        <button id="openModalButton" class="add-button">➕ Thêm</button>
                    </div>
                    <div id="addEmployeeModal" class="modal">
                        <div class="modal-content">
                            <span class="close">&times;</span>
                            <h3>Thêm Nhân Viên</h3>
                    
                            <label for="employeeName">Họ và tên</label>
                            <input type="text" id="employeeName" placeholder="Nhập tên nhân viên">
                    
                            <label for="employeePhone">Số điện thoại</label>
                            <input type="text" id="employeePhone" placeholder="Nhập số điện thoại">
                    
                            <label for="employeeEmail">Email</label>
                            <input type="email" id="employeeEmail" placeholder="Nhập email">
                    
                            <label for="employeeAddress">Địa chỉ</label>
                            <input type="text" id="employeeAddress" placeholder="Nhập địa chỉ">
                    
                            <label for="employeeUsername">Tài khoản</label>
                            <input type="text" id="employeeUsername" placeholder="Nhập tài khoản">
                    
                            <label for="employeePassword">Mật khẩu</label>
                            <input type="password" id="employeePassword" placeholder="Nhập mật khẩu">
                    
                            <label for="employeeRole">Chức vụ</label>
                            <select id="employeeRole">
                                <option value="EMPLOYEE">EMPLOYEE</option>
                                <option value="ADMIN">ADMIN</option>
                            </select>
                    
                            <button class="submit-button">Thêm nhân viên</button>
                        </div>
                    </div>
                    <div class="search-container">
                        <b>Tìm Kiếm Thông Tin Nhân Viên</b>
                        <div class="search-fields">
                            <div>
                                <label for="searchFullname">Họ tên</label>
                                <input type="text" id="searchFullname" placeholder="Nhập họ tên...">
                            </div>
                            <div>
                                <label for="searchPhone">Số điện thoại</label>
                                <input type="text" id="searchPhone" placeholder="Nhập số điện thoại...">
                            </div>
                            <div>
                                <label for="searchRole">Vai trò</label>
                                <select id="searchRole">
                                    <option value="">Tất cả</option>
                                    <option value="ADMIN">ADMIN</option>
                                    <option value="EMPLOYEE">EMPLOYEE</option>
                                </select>
                            </div>
                            <button class="sreach-button" style="font-size:16px" onclick="searchEmployees()">Tìm Kiếm</button>
                        </div>
                    </div>
                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>Họ và tên</th>
                                    <th>Số điện thoại</th>
                                    <th>Email</th>
                                    <th>Địa chỉ</th>
                                    <th>Tài khoản</th>
                                    <th>Vai Trò</th>
                                    <th>Thao Tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <!-- Dữ liệu sẽ được render ở đây bằng JavaScript -->
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div id="editModal" style="display:none; position:fixed; top:0; left:0; width:100vw; height:100vh; background:rgba(0,0,0,0.3); align-items:center; justify-content:center; z-index:2000;">
      <div style="background:#fff; padding:30px; border-radius:8px; min-width:350px; position:relative;">
        <h3>Chỉnh sửa nhân viên</h3>
        <form id="editForm">
          <input type="hidden" id="editUserId">
          <div style="margin-bottom:10px;">
            <label>Họ tên:</label>
            <input type="text" id="editFullname" required style="width:100%; padding:6px;">
          </div>
          <div style="margin-bottom:10px;">
            <label>Số điện thoại:</label>
            <input type="text" id="editPhone" style="width:100%; padding:6px;">
          </div>
          <div style="margin-bottom:10px;">
            <label>Email:</label>
            <input type="email" id="editEmail" style="width:100%; padding:6px;">
          </div>
          <div style="margin-bottom:10px;">
            <label>Địa chỉ:</label>
            <input type="text" id="editAddress" style="width:100%; padding:6px;">
          </div>
          <div style="margin-bottom:10px;">
            <label>Vai trò:</label>
            <select id="editRole" style="width:100%; padding:6px;">
              <option value="ADMIN">ADMIN</option>
              <option value="EMPLOYEE">EMPLOYEE</option>
            </select>
          </div>
          <button type="submit" style="margin-top:10px;">Lưu</button>
          <button type="button" onclick="closeEditModal()" style="margin-top:10px;">Hủy</button>
        </form>
        </div>
    </div>
</body>
</html>