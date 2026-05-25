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

        .h2{
            margin: 10px;
        }

        .content {
            margin-left: 250px;
            flex-grow: 1;
            overflow-y: auto;
            padding: 20px;
            box-sizing: border-box;
        }
        .content-head{
            display: flex;
            justify-content: space-between;
        }

        .dashboard {
            background: white;
            padding: 20px 40px 20px 40px ;
            margin-bottom: 20px;
            box-shadow: 0px 0px 5px rgba(0, 0, 0, 0.1);
            max-height: 1100px;
            min-height: 1100px; 
            display: flex;
            flex-direction: column;
        }

        .dash-title {
            display: flex;
            font-size: 20px;
            font-weight: bold;
        }
        .dash-title a {
            text-decoration: none;
            color: black;
            margin-bottom: 5px;
        }

        .dash-img {
            width: 35px; 
            height: 35px;
            vertical-align: middle;
        }

        .add-button {
            padding: 10px 15px;
            background: white;
            margin-left: 565px;
            color: #ec211f;
            border: 1px solid #ec211f;
            border-radius: 3px;
            cursor: pointer;
        }

        .add-button:hover {
            background: #ec211f;
            color:white;
        }

        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background: white;
            padding: 20px;
            width: 500px;
            border-radius: 5px;
            text-align: center;
            position: relative;
        }

        .close {
            position: absolute;
            top: 10px;
            right: 15px;
            font-size: 24px;
            cursor: pointer;
        }

        .form-group {
            margin-bottom: 10px;
            text-align: left;
        }

        .form-group label {
            display: block;
            font-weight: lighter;
            margin-top:10px;
            margin-bottom: 5px;
            font-size: 16px;
        }

        .form-group input {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .submit-button {
            background-color: white;
            color: #ec211f;
            padding: 10px;
            border: 1px solid #ec211f;
            cursor: pointer;
            width: 100%;
            border-radius: 5px;
            font-size: 20px;
        }

        .submit-button:hover {
            background-color: #ec211f;
            color:white;
        }
            
        .menu-main {
            max-width: 1300px;
            margin: 0 auto;
            top: 136px;
            left: 0;
            list-style: none;
            display: none; 
            align-items: flex-start;
            z-index: 998; 
        }

        .menu-wrapper {
            display: flex; 
        }
        .menu-container{
            width:350px;
            background: white;
            box-shadow: 2px 2px 10px rgba(0, 0, 0, 0.1);
            border: 1px solid #ddd;
        }

        .menu-main li {
            border-bottom: 1px solid #ddd;
            max-width: 1300px;
            margin: 0 auto;
            display: block;
            align-items: center;
            justify-content: space-between;
        }

        .menu-main li a {
            display: block;
            padding: 10px;
            text-decoration: none;
            color: black;
            cursor: pointer;
        }

        .menu-main li a:hover {
            background: #ec211f;
            color: white;
        }

        .submenu {
            display: none;
            width: 250px;
            border: 1px solid #ddd;
            background: white;
            list-style: none;
            margin-left: 20px;
        }
        .submenu li {
            border-bottom: 1px solid #ddd;
            cursor: pointer;
        }
        .submenu li a {
            padding: 10px;
            text-decoration: none;
            display: block;
        }

        .submenu li a:hover {
            background: #ec211f;
            color: white;
        }

        .table-container {
            overflow-x: auto;
            margin-top: 10px;
            max-height: 1000px;
            position: relative;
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

        td, th {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }

        th:nth-child(1) {
            width: 40%;
        }
        th:nth-child(2),
        th:nth-child(3),
        th:nth-child(4) {
            width: 15%;
        }
        th:nth-child(5) {
            width: 15%;
        }
        .sort-container {
            display: flex;
            align-items: center;
        }
        .sort-buttons {
            display: flex;
            flex-direction: column;
            margin-left: 15px;
        }
        .sort-buttons button {
            display: block;
            width: 25px;
            height: 25px;
            border: 1px solid #ddd;
            background: white;
            cursor: pointer;
        }
        .sort-buttons button:hover {
            background: #f0f0f0;
        }
        #pagination {
            margin-top: auto;
            display: flex;
            gap: 12px;
            justify-content: center;
            background: #fff;
            padding: 18px 0 14px 0;
            z-index: 10;
            box-shadow: 0 -2px 8px rgba(0,0,0,0.07);
        }
        #pagination button {
            padding: 6px 14px;
            font-size: 15px;
            border-radius: 4px;
            border: 1px solid #ec211f;
            background: white;
            color: #ec211f;
            cursor: pointer;
            transition: background 0.2s, color 0.2s;
        }
        #pagination button[disabled] {
            opacity: 0.5;
            cursor: not-allowed;
        }
        #pagination button[style*='background:#ec211f'] {
            background: #ec211f !important;
            color: white !important;
            border: 1px solid #ec211f;
        }
        .actions {
            display: flex;
            gap: 5px;
            align-items: center;
            justify-content: center;
            height: 100%;
        }
        .actions button {
            cursor: pointer;
            padding: 5px 5px;
            color: #ec211f;
            border-radius: 3px;
            background-color: white;
            border: 1px solid #ec211f;
            font-size: 16px;
        }
        .actions button:hover {
            background-color: #ec211f;
            color: white;
        }
        th:last-child, td:last-child {
            min-width: 120px;
            width: 120px;
            text-align: center;
        }
        #categoryList {
            display: none;
            position: absolute;
            background: #fff;
            border: 1px solid #ddd;
            z-index: 2000;
            min-width: 220px;
            list-style: none;
            margin: 0;
            padding: 6px 0;
            top: calc(100% + 8px);
            left: 0;
            border-radius: 8px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.08);
            font-size: 16px;
        }
        #categoryList li {
            padding: 0;
            margin: 0;
        }
        #categoryList li a {
            display: block;
            padding: 10px 20px;
            color: #222;
            text-decoration: none;
            transition: background 0.2s, color 0.2s;
            border-radius: 4px;
        }
        #categoryList li a:hover {
            background: #ec211f;
            color: #fff;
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
                <section class="dashboard">
                    <h2 class="dash-title">
                        <div class="content-head">
                            <div class="category-title-wrapper" style="position:relative; display:inline-block;">
                                <a href="javascript:void(0)" onclick="showCategoryMenu()">
                                    <img src="/data/logo/list-logo.png" alt="List" class="dash-img">
                                    <span>Danh mục sản phẩm</span>
                                </a>
                                <ul id="categoryList" style="display:none; position:absolute; background:#fff; border:1px solid #ddd; z-index:2000; min-width:220px; list-style:none; margin:0; padding:6px 0; top:calc(100% + 8px); left:0; border-radius:8px; box-shadow:0 4px 16px rgba(0,0,0,0.08); font-size:16px;"></ul>
                            </div>
                            <button class="add-button" onclick="openModal()">➕ Thêm</button>
                        </div>
                    </h2>
                    <div id="categoryTitle" style="font-size:18px; font-weight:bold; margin: 12px 0 8px 0; color:#ec211f;"></div>
                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>Tên sản phẩm</th>
                                    <th>Giá nhập</th>
                                    <th>Giá bán</th>
                                    <th>Tồn kho</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody id="productTableBody">
                                <!-- Dữ liệu sẽ được render bằng JavaScript -->
                            </tbody>
                        </table>
                    </div>
                    <div id="pagination"></div>
                </section>
            </div>
        </div>
    </div>
    <div id="editProductModal" class="modal" style="display:none">
      <div class="modal-content">
        <span class="close" onclick="closeEditProductModal()">&times;</span>
        <h2>Sửa Sản Phẩm</h2>
        <form id="editProductForm" enctype="multipart/form-data">
          <input type="hidden" id="editProductId">
          <div class="form-group">
            <label>Tên sản phẩm</label>
            <input name="name" id="editName" type="text" required>
          </div>
          <div class="form-group">
            <label>Giá nhập</label>
            <input name="purchase" id="editPurchase" type="number" required>
          </div>
          <div class="form-group">
            <label>Giá bán</label>
            <input name="price" id="editPrice" type="number" required>
          </div>
          <div class="form-group">
            <label>Số lượng</label>
            <input name="stock" id="editStock" type="number" required>
          </div>
          <div class="form-group">
            <label>Mô tả sản phẩm</label>
            <input name="description" id="editDescription" type="text" required>
          </div>
          <div class="form-group">
            <label>Danh mục</label>
            <select name="categoryID" id="editCategorySelect" required></select>
          </div>
          <div class="form-group">
            <label>Nhà cung cấp</label>
            <select name="supplierID" id="editSupplierSelect" required></select>
          </div>
          <div class="form-group">
            <label>Hình ảnh (nếu muốn thay)</label>
            <input name="image" id="editImage" type="file" accept="image/*">
          </div>
          <input type="hidden" id="editCurrentImageUrl">
          <button type="submit" class="submit-button">Lưu thay đổi</button>
        </form>
      </div>
    </div>
</body>
</html>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    function toggleMenu() {
        var menu = document.getElementById("menu");
        if (menu.style.display === "block") {
            menu.style.display = "none";
        } else {
            menu.style.display = "block";
        }
    }

    // Ẩn menu khi click ra ngoài
    document.addEventListener("click", function(event) {
        var menu = document.getElementById("menu");
        if (!menu.contains(event.target)) {
            menu.style.display = "none";
        }
    });

    function showSubMenu(id) {
        // Ẩn tất cả menu con trước khi hiển thị menu con mới
        var submenus = document.querySelectorAll('.submenu');
        submenus.forEach(menu => menu.style.display = 'none');

        // Hiển thị menu con tương ứng
        var submenu = document.getElementById(id);
        if (submenu) {
            submenu.style.display = 'block';
        }
    }

    function hideSubMenu() {
            var submenus = document.querySelectorAll('.submenu');
            submenus.forEach(menu => menu.style.display = 'none');
    }

    function reloadCategoryAndSupplier(selectedCategoryId, selectedSupplierId) {
        // Load danh mục
        fetch('/api/categories')
            .then(res => res.json())
            .then(data => {
                let select = document.getElementById('categorySelect');
                select.innerHTML = '';
                data.forEach(c => {
                    let opt = document.createElement('option');
                    opt.value = c.categoryID;
                    opt.textContent = c.categoryName;
                    select.appendChild(opt);
                });
                if(selectedCategoryId) select.value = selectedCategoryId;
            });
        // Load nhà cung cấp
        fetch('/api/suppliers')
            .then(res => res.json())
            .then(data => {
                let select = document.getElementById('supplierSelect');
                select.innerHTML = '';
                data.forEach(s => {
                    let opt = document.createElement('option');
                    opt.value = s.supplierID;
                    opt.textContent = s.supplierName;
                    select.appendChild(opt);
                });
                if(selectedSupplierId) select.value = selectedSupplierId;
            });
    }

    // Gọi lại khi mở modal
    window.openModal = function() {
        document.getElementById("addProductModal").style.display = "flex";
        reloadCategoryAndSupplier();
    };

    function closeModal() {
        document.getElementById("addProductModal").style.display = "none";
    }

    window.onclick = function(event) {
        let modal = document.getElementById("addProductModal");
        if (event.target === modal) {
            closeModal();
        }
    }

    let currentPage = 1;
    let totalPages = 1;
    const pageSize = 15;

    function renderProducts(products) {
        let html = '';
        products.forEach(function(product) {
            const productId = product.productID || product.productId || product.id;
            html += '<tr>';
            html +=   '<td>' + (product.productName || '') + '</td>';
            html +=   '<td>' + (product.purchase != null ? product.purchase.toLocaleString('vi-VN') + 'đ' : '') + '</td>';
            html +=   '<td>' + (product.price != null ? product.price.toLocaleString('vi-VN') + 'đ' : '') + '</td>';
            html +=   '<td>' + (product.stock != null ? product.stock : '') + '</td>';
            html +=   '<td class="actions">';
            html +=               '<button class="edit" onclick="editProduct(' + productId + ')">✏️</button>';
            html +=               '<button class="delete" onclick="deleteProduct(' + productId + ')">🗑️</button>';
            html +=   '</td>';
            html += '</tr>';
        });
        document.getElementById('productTableBody').innerHTML = html;
    }

    function renderPagination() {
        let html = '';
        html += "<button onclick=\"gotoPage(" + (currentPage - 1) + ")\" " + (currentPage === 1 ? "disabled" : "") + ">Trước</button>";

        for (let i = 1; i <= totalPages; i++) {
            if (i === currentPage) {
                html += "<button onclick=\"gotoPage(" + i + ")\" style='font-weight:bold;background:#ec211f;color:white;'>" + i + "</button>";
            } else {
                html += "<button onclick=\"gotoPage(" + i + ")\">" + i + "</button>";
            }
        }

        html += "<button onclick=\"gotoPage(" + (currentPage + 1) + ")\" " + (currentPage === totalPages ? "disabled" : "") + ">Sau</button>";
        document.getElementById('pagination').innerHTML = html;
    }

    function gotoPage(page) {
        if (page < 1 || page > totalPages) return;
        loadProducts(page);
    }

    function loadProducts(page) {
        fetch("/api/product/all?page=" + page + "&pageSize=" + pageSize)
            .then(function(res) { return res.json(); })
            .then(function(response) {
                console.log('API Response:', response); // Debug log
                currentPage = response.currentPage || 1;
                totalPages = response.totalPages || 1;
                renderProducts(response.products);
                renderPagination();
            })
            .catch(function(err) {
                console.error('Lỗi khi tải danh sách sản phẩm:', err);
            });
    }

    document.addEventListener('DOMContentLoaded', function() {
        loadProducts(1);
        reloadCategoryAndSupplier();

        // Hiện form thêm nhà cung cấp
        document.getElementById('showAddSupplierBtn').onclick = function() {
            document.getElementById('addSupplierForm').style.display = 'block';
        };
        document.getElementById('cancelAddSupplierBtn').onclick = function() {
            document.getElementById('addSupplierForm').style.display = 'none';
            document.getElementById('newSupplierName').value = '';
            document.getElementById('newSupplierPhone').value = '';
            document.getElementById('newSupplierEmail').value = '';
            document.getElementById('newSupplierAddress').value = '';
        };
        document.getElementById('addSupplierBtn').onclick = function() {
            const name = document.getElementById('newSupplierName').value.trim();
            const phone = document.getElementById('newSupplierPhone').value.trim();
            const email = document.getElementById('newSupplierEmail').value.trim();
            const address = document.getElementById('newSupplierAddress').value.trim();
            if(!name) { alert('Vui lòng nhập tên nhà cung cấp!'); return; }
            fetch('/api/suppliers/save', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ supplierName: name, supplierPhone: phone, supplierEmail: email, supplierAddress: address })
            })
            .then(res => {
                if(!res.ok) throw new Error('Lỗi khi thêm nhà cung cấp');
                return res.json();
            })
            .then(() => {
                // Reload lại danh sách và chọn nhà cung cấp vừa thêm
                fetch('/api/suppliers')
                    .then(res => res.json())
                    .then(data => {
                        let select = document.getElementById('supplierSelect');
                        select.innerHTML = '';
                        data.forEach(s => {
                            let opt = document.createElement('option');
                            opt.value = s.supplierID;
                            opt.textContent = s.supplierName;
                            select.appendChild(opt);
                        });
                        // Tìm id nhà cung cấp vừa thêm
                        let added = data.find(s => s.supplierName === name);
                        if(added) select.value = added.supplierID;
                    });
                document.getElementById('addSupplierForm').style.display = 'none';
                document.getElementById('newSupplierName').value = '';
                document.getElementById('newSupplierPhone').value = '';
                document.getElementById('newSupplierEmail').value = '';
                document.getElementById('newSupplierAddress').value = '';
            })
            .catch(err => alert('Lỗi khi thêm nhà cung cấp!'));
        };

        // Xử lý submit form thêm sản phẩm
        document.getElementById('addProductForm').addEventListener('submit', function(e) {
            e.preventDefault();
            var form = e.target;
            var formData = new FormData(form);

            fetch('http://localhost:8080/api/product/save', {
                method: 'POST',
                body: formData
            })
            .then(res => res.text())
            .then(data => {
                if (data.startsWith('redirect:')) {
                    alert('Thêm sản phẩm thành công!');
                    closeModal();
                    loadProducts(1); // Refresh lại danh sách
                } else {
                    alert('Có lỗi khi thêm sản phẩm!');
                    console.error(data);
                }
            })
            .catch(err => {
                alert('Có lỗi khi thêm sản phẩm!');
                console.error(err);
            });
        });

        // Thêm mới danh mục
        document.getElementById('showAddCategoryBtn').onclick = function() {
            document.getElementById('addCategoryForm').style.display = 'block';
        };
        document.getElementById('cancelAddCategoryBtn').onclick = function() {
            document.getElementById('addCategoryForm').style.display = 'none';
            document.getElementById('newCategoryName').value = '';
            document.getElementById('newCategoryDescription').value = '';
        };
        document.getElementById('addCategoryBtn').onclick = function() {
            const name = document.getElementById('newCategoryName').value.trim();
            const desc = document.getElementById('newCategoryDescription').value.trim();
            if(!name) { alert('Vui lòng nhập tên danh mục!'); return; }
            fetch('/api/categories/save', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ categoryName: name, categoryDescription: desc })
            })
            .then(res => {
                if(!res.ok) throw new Error('Lỗi khi thêm danh mục');
                return res.json();
            })
            .then(() => {
                // Reload lại danh sách và chọn danh mục vừa thêm
                fetch('/api/categories')
                    .then(res => res.json())
                    .then(data => {
                        let select = document.getElementById('categorySelect');
                        select.innerHTML = '';
                        data.forEach(c => {
                            let opt = document.createElement('option');
                            opt.value = c.categoryID;
                            opt.textContent = c.categoryName;
                            select.appendChild(opt);
                        });
                        let added = data.find(c => c.categoryName === name);
                        if(added) select.value = added.categoryID;
                    });
                document.getElementById('addCategoryForm').style.display = 'none';
                document.getElementById('newCategoryName').value = '';
                document.getElementById('newCategoryDescription').value = '';
            })
            .catch(err => alert('Lỗi khi thêm danh mục!'));
        };
    });

    function deleteProduct(productID) {
        console.log('Xóa sản phẩm id:', productID, 'Type:', typeof productID);
        if (!productID || productID === 'undefined' || productID === 'null') {
            alert('ID sản phẩm không hợp lệ!');
            return;
        }
        if(confirm('Bạn có chắc chắn muốn xóa sản phẩm này?')) {
            fetch(`/api/product/delete/` + productID, { method: 'POST' })
                .then(res => {
                    if(res.ok) {
                        alert('Đã xóa sản phẩm!');
                        loadProducts(currentPage);
                    } else {
                        alert('Xóa thất bại!');
                    }
                })
                .catch(err => {
                    console.error('Lỗi khi xóa sản phẩm:', err);
                    alert('Có lỗi xảy ra khi xóa sản phẩm!');
                });
        }
    }

    function editProduct(productID) {
        if (!productID) { alert('ID không hợp lệ'); return; }
        // Nếu modal chưa có trong DOM thì chèn vào
        if (!document.getElementById('editProductModal')) {
            document.body.insertAdjacentHTML('beforeend', editProductModalHtml);
        }
        // Sau đó mới fetch và gán giá trị
        fetch(`/api/product/`+productID)
            .then(res => res.json())
            .then(product => {
                document.getElementById('editProductModal').style.display = 'flex';
                document.getElementById('editProductId').value = product.productID;
                document.getElementById('editName').value = product.productName;
                document.getElementById('editPurchase').value = product.purchase;
                document.getElementById('editPrice').value = product.price;
                document.getElementById('editStock').value = product.stock;
                document.getElementById('editDescription').value = product.productDescription;
                document.getElementById('editCurrentImageUrl').value = product.url_img_product || '';
                // Load danh mục
                fetch('/api/categories').then(res => res.json()).then(data => {
                    let select = document.getElementById('editCategorySelect');
                    select.innerHTML = '';
                    data.forEach(c => {
                        let opt = document.createElement('option');
                        opt.value = c.categoryID;
                        opt.textContent = c.categoryName;
                        select.appendChild(opt);
                    });
                    select.value = product.category ? product.category.categoryID : '';
                });
                // Load nhà cung cấp
                fetch('/api/suppliers').then(res => res.json()).then(data => {
                    let select = document.getElementById('editSupplierSelect');
                    select.innerHTML = '';
                    data.forEach(s => {
                        let opt = document.createElement('option');
                        opt.value = s.supplierID;
                        opt.textContent = s.supplierName;
                        select.appendChild(opt);
                    });
                    select.value = product.supplier ? product.supplier.supplierID : '';
                });
            })
            .catch(err => {
                console.error('Lỗi khi lấy thông tin sản phẩm:', err);
                alert('Có lỗi xảy ra khi lấy thông tin sản phẩm!');
            });
    }
    function closeEditProductModal() {
      document.getElementById('editProductModal').style.display = 'none';
    }
    document.getElementById('editProductForm').onsubmit = function(e) {
      e.preventDefault();
      const id = document.getElementById('editProductId').value;
      const form = e.target;
      const formData = new FormData(form);
      formData.append('currentImageUrl', document.getElementById('editCurrentImageUrl').value);
      fetch(`/api/product/update/` + id, {
        method: 'POST',
        body: formData
      })
      .then(res => res.text())
      .then(data => {
        if (data.startsWith('redirect:')) {
          alert('Cập nhật sản phẩm thành công!');
          closeEditProductModal();
          loadProducts(currentPage);
        } else {
          alert('Có lỗi khi cập nhật sản phẩm!');
          console.error(data);
        }
      })
      .catch(err => {
        alert('Có lỗi khi cập nhật sản phẩm!');
        console.error(err);
      });
    };

    function showCategoryMenu() {
        var $list = $('#categoryList');
        if ($list.is(':visible')) {
            $list.hide();
            return;
        }
        $.ajax({
            url: 'http://localhost:8080/api/categories',
            method: 'GET',
            success: function(categories) {
                var html = '';
                categories.forEach(function(category) {
                    html += '<li class="category-item">';
                    html +=   '<a href="#" onclick="loadProductsByCategory(' + category.categoryID + ', \'' + category.categoryName.replace(/'/g, "\\'") + '\'); return false;">';
                    html +=     category.categoryName;
                    html +=   '</a>';
                    html += '</li>';
                });
                $list.html(html).show();
            },
            error: function() {
                $list.html('<li>Không thể tải danh mục</li>').show();
            }
        });
    }
    // Ẩn menu khi click ra ngoài
    $(document).on('click', function(e) {
        var $list = $('#categoryList');
        if ($list.length && $list[0] && typeof $list[0].contains === 'function' && !$list[0].contains(e.target) && e.target.innerText !== 'Danh mục sản phẩm') {
            $list.hide();
        }
    });
    function loadProductsByCategory(categoryId, categoryName) {
        if (!categoryId) {
            alert('Không xác định được danh mục!');
            return;
        }
        $('#categoryList').hide();
        // Hiển thị tên danh mục
        if (categoryName) {
            document.getElementById('categoryTitle').textContent = 'Kết quả cho danh mục: ' + categoryName;
        } else {
            document.getElementById('categoryTitle').textContent = '';
        }
        fetch(`http://localhost:8080/api/product/category/` + categoryId + `/paged?page=1&pageSize=15`)
            .then(res => res.json())
            .then(response => {
                renderProducts(response.products || []);
                currentPage = response.currentPage || 1;
                totalPages = response.totalPages || 1;
                renderPagination();
            })
            .catch(() => {
                document.getElementById('productTableBody').innerHTML = '<tr><td colspan="5">Không thể tải sản phẩm theo danh mục</td></tr>';
            });
    }
</script>