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
        }

        h2{
            margin:20px;
        }
        .customer-info {
            padding: 15px;
            background: #f1f1f1;
            border-radius: 5px;
            margin-bottom: 20px;
        }

        .customer-info p {
            margin: 8px 0;
        }

        .table-container {
            overflow-x: auto;
            margin-top: 10px;
            max-height: 700px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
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

        td {
            background: #ffffff;
        }

        tr:nth-child(even) {
            background: #f9f9f9;
        }
        .pending { color: orange; }
        .shipped { color: blue; }
        .delivered { color: green; }
        .canceled { color: red; }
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
                    <a href="quanlycuahang.html">Quản Lý Cửa Hàng</a>
                    <a href="quanlysanppham.html">Quản Lý Sản Phẩm</a>
                    <a href="quanlynhanvien.html">Quản Lý Nhân Viên</a>
                    <a href="quanlykhachhang.html">Quản Lý Khách Hàng</a>
                    <a href="quanlyhoadon.html">Quản Lý Hóa Đơn</a>
                </nav>
            </aside>
            <div class="content">
                <div class="content-container">
                    <h2>Chi Tiết Khách Hàng</h2>
                    <div class="customer-info">
                        <p><strong>Họ và Tên:</strong> Trần Văn A</p>
                        <p><strong>Tài khoản:</strong> acb213</p>
                        <p><strong>Mật khẩu:</strong> 123456</p>
                        <p><strong>Địa chỉ:</strong> Số nhà 22, ngõ 222, đường 222</p>
                        <p><strong>Số điện thoại:</strong> 0987654321</p>
                        <p><strong>Tiền mua hàng:</strong> 2.000.000đ</p>
                    </div>
                    <h2>Danh Sách Hóa Đơn Mua Hàng</h2>
                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>Mã Hóa Đơn</th>
                                    <th>Ngày Đặt Hàng</th>
                                    <th>Tổng Tiền</th>
                                    <th>Trạng Thái</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>HD001</td>
                                    <td>2024-03-01</td>
                                    <td>1.000.000đ</td>
                                    <td class="delivered">Đã Giao</td>
                                </tr>
                                <tr>
                                    <td>HD002</td>
                                    <td>2024-03-05</td>
                                    <td>1.000.000đ</td>
                                    <td class="delivered">Đã Giao</td>
                                </tr>
                                <tr>
                                    <td>HD003</td>
                                    <td>2024-03-10</td>
                                    <td>250.000đ</td>
                                    <td class="canceled">Đã Hủy</td>
                                </tr>
                            </tbody>
                        </table>          
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>