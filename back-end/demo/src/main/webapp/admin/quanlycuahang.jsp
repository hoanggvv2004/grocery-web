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
            overflow-y: hidden;
        }

        .dashboard {
            background: white;
            padding: 20px 40px 20px 40px ;
            margin-bottom: 20px;
            box-shadow: 0px 0px 5px rgba(0, 0, 0, 0.1);
        }
        .dashboard p{
            display: flex;
            justify-content: space-between;
            margin: 5px;
        }

        .employee-table-container {
            max-height: 600px;
            min-height: 600px; 
            overflow-y: auto; 
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        thead {
            background: #f4f4f4;
        }

        td, th {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }

        .summary {
            background: #f7f7f7;
            padding: 15px;
            margin-top: 15px;
            box-shadow: 0px 2px 5px rgba(0, 0, 0, 0.1);
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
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
                    <a href="quanlycuahang.html">Quản Lý Cửa Hàng</a>
                    <a href="quanlysanppham.html">Quản Lý Sản Phẩm</a>
                    <a href="quanlynhanvien.html">Quản Lý Nhân Viên</a>
                    <a href="quanlykhachhang.html">Quản Lý Khách Hàng</a>
                    <a href="quanlyhoadon.html">Quản Lý Hóa Đơn</a>
                </nav>
            </aside>
            <main class="content">
                <section class="dashboard">
                    <h2>Nhân Viên Tại Cửa Hàng</h2>
                    <div class="employee-table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>Họ và tên</th>
                                    <th>Số điện thoại</th>
                                    <th>Chức vụ</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>Nguyễn Văn A</td>
                                    <td>0123456789</td>
                                    <td>Quản lý</td>
                                </tr>
                                <tr>
                                    <td>Nguyễn Văn B</td>
                                    <td>0123456789</td>
                                    <td>Thu Ngân</td>
                                </tr>
                                <tr>
                                    <td>Nguyễn Văn C</td>
                                    <td>0123456789</td>
                                    <td>Bán hàng</td>
                                </tr>
                                <tr>
                                    <td>Nguyễn Văn D</td>
                                    <td>0123456789</td>
                                    <td>Quản lý kho</td>
                                </tr>
                                <tr>
                                    <td>Nguyễn Văn D</td>
                                    <td>0123456789</td>
                                    <td>Vệ sinh</td>
                                </tr>
                                <tr>
                                    <td>Nguyễn Văn A</td>
                                    <td>0123456789</td>
                                    <td>Quản lý</td>
                                </tr>
                                <tr>
                                    <td>Nguyễn Văn B</td>
                                    <td>0123456789</td>
                                    <td>Thu Ngân</td>
                                </tr>
                                <tr>
                                    <td>Nguyễn Văn C</td>
                                    <td>0123456789</td>
                                    <td>Bán hàng</td>
                                </tr>
                                <tr>
                                    <td>Nguyễn Văn D</td>
                                    <td>0123456789</td>
                                    <td>Quản lý kho</td>
                                </tr>
                                <tr>
                                    <td>Nguyễn Văn D</td>
                                    <td>0123456789</td>
                                    <td>Vệ sinh</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </section>
                <section class="dashboard">
                    <h2>Tổng Quan Cửa Hàng</h2>
                    <p><strong>Trạng thái cửa hàng:</strong> Đang mở</p>
                    <p><strong>Số lượt khách hàng giao dịch trong ngày:</strong> 100</p>
                    <p><strong>Tổng thu:</strong> 4.000.000</p>
                </section>
            </main>
        </div>
    </body>
    </html>
        </div>
    </div>
</body>