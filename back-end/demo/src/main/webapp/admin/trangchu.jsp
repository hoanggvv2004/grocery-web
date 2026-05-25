<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>H Market</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
            /* border-bottom: 1px solid #ddd; */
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
            height: 100vh;
            padding: 20px;
            box-sizing: border-box;
        }

        .dashboard {
            background: white;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0px 0px 5px rgba(0, 0, 0, 0.1);
        }
        .summary {
            background: #f7f7f7;
            padding: 15px; 
            margin: 15px auto;
            box-shadow: 0px 2px 5px rgba(0, 0, 0, 0.1); 
            max-width: 600px;

        }
        .summary p{
            display: flex;
            justify-content: space-between;
            margin: 5px;
        }

        .dropdown-menu li a:hover {
            background: #ec211f;
            color: #fff;
        }

    </style>
     <script>
        document.addEventListener("DOMContentLoaded", function() {
            fetch('/api/orders/daily-revenue')
                .then(res => res.json())
                .then(data => {
                    // data.revenueByHour là object: { '06:00': 100000, ... }
                    const labels = Object.keys(data.revenueByHour);
                    const values = Object.values(data.revenueByHour).map(v => v / 1000000); // triệu đồng

                    const dailyCanvas = document.getElementById('dailyRevenueChart');
                    if (dailyCanvas) {
                        const dailyCtx = dailyCanvas.getContext('2d');
                        new Chart(dailyCtx, {
                            type: 'line',
                            data: {
                                labels: labels,
                                datasets: [{
                                    label: 'Doanh thu hôm nay',
                                    data: values,
                                    borderColor: 'red',
                                    fill: true,
                                    backgroundColor: 'rgba(255, 99, 132, 0.2)'
                                }]
                            },
                            options: {
                                scales: {
                                    y: {
                                        beginAtZero: true,
                                        min: 0
                                    }
                                }
                            }
                        });
                    }
                    // Cập nhật tổng doanh thu vào .summary
                    if (document.querySelector('.summary span')) {
                        document.querySelector('.summary span').innerHTML = '<strong style="font-size:18px;">' + data.total.toLocaleString('vi-VN') + '</strong>';
                    }
                });
        });
    </script>
</head>
<body>
    <header class="header">
        <div class="container">
            <div class="logo"> 
                <a href="trangchu.jsp">
                    <img src="/data/logo/logotrangchu.png" alt="LogoTrangChu"  width="100" height="100">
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
            <main class="content">
                <section class="dashboard">
                    <h2>Doanh thu hôm nay</h2>
                    <p>(Đơn vị: Triệu đồng)</p>
                    <canvas id="dailyRevenueChart"></canvas>
                    <div class="summary">
                        <p style="font-size:18px;"><strong>Tổng doanh thu hôm nay:</strong> <span style="font-size:18px; font-weight:bold; float:right;">0</span></p>
                    </div>
                </section>
                <section class="dashboard">
                    <h2>Doanh thu theo tháng</h2>
                    <p>(Đơn vị: Triệu đồng)</p>
                    <div style="margin-bottom:10px;">
                      <label for="yearSelect"><strong>Chọn năm:</strong></label>
                      <select id="yearSelect"></select>
                    </div>
                    <canvas id="monthlyRevenueChart" height="320"></canvas>
                    <div id="yearlyTotalSummary" class="summary" style="margin-top:18px; max-width:600px;">
                        <p id="yearlyTotal" style="font-size:18px; font-weight:bold; margin:0; display:flex; justify-content:space-between; align-items:center;">
                            <span>Tổng doanh thu năm <span id="yearLabel"></span>:</span>
                            <span id="yearTotalValue" style="font-weight:bold; color:#000;"></span>
                        </p>
                    </div>
                </section>
            </main>
        </div>
    </div>
    <script>
        let monthlyChart;
        function loadMonthlyRevenue(year) {
            fetch('/api/orders/monthly-revenue?year=' + year)
                .then(res => res.json())
                .then(data => {
                    const labels = [
                        'Tháng 1', 'Tháng 2', 'Tháng 3', 'Tháng 4', 'Tháng 5', 'Tháng 6',
                        'Tháng 7', 'Tháng 8', 'Tháng 9', 'Tháng 10', 'Tháng 11', 'Tháng 12'
                    ];
                    let values = Array.isArray(data.revenueByMonth) ? data.revenueByMonth : new Array(12).fill(0);
                    if (values.length < 12) values = values.concat(new Array(12 - values.length).fill(0));
                    values = values.map(v => v / 1000000); // triệu đồng
                    const ctx = document.getElementById('monthlyRevenueChart').getContext('2d');
                    if (monthlyChart) monthlyChart.destroy();
                    monthlyChart = new Chart(ctx, {
                        type: 'bar',
                        data: {
                            labels: labels,
                            datasets: [{
                                label: 'Doanh thu theo tháng (' + data.year + ')',
                                data: values,
                                backgroundColor: 'rgba(54, 162, 235, 0.7)'
                            }]
                        },
                        options: {
                            responsive: true,
                            plugins: {
                                legend: { display: true },
                                title: { display: false }
                            },
                            scales: {
                                y: {
                                    beginAtZero: true,
                                    min: 0,
                                    title: { display: true, text: 'Triệu đồng' }
                                },
                                x: {
                                    title: { display: true, text: 'Tháng' }
                                }
                            }
                        }
                    });
                    // Hiển thị tổng doanh thu năm
                    const total = values.reduce((a, b) => a + b, 0);
                    document.getElementById('yearLabel').textContent = data.year;
                    document.getElementById('yearTotalValue').textContent = total.toLocaleString('vi-VN', {maximumFractionDigits: 3}) + ' triệu đồng';
                });
        }
        function populateYearSelect() {
            const now = new Date();
            const yearSelect = document.getElementById('yearSelect');
            yearSelect.innerHTML = '';
            for (let y = now.getFullYear(); y >= 2022; y--) {
                const opt = document.createElement('option');
                opt.value = y;
                opt.textContent = y;
                yearSelect.appendChild(opt);
            }
            yearSelect.value = now.getFullYear();
        }
        document.addEventListener('DOMContentLoaded', function() {
            populateYearSelect();
            loadMonthlyRevenue(document.getElementById('yearSelect').value);
            document.getElementById('yearSelect').addEventListener('change', function() {
                loadMonthlyRevenue(this.value);
            });
        });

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
        document.getElementById('logoutBtn').onclick = function(e) {
            e.preventDefault();
            fetch('/api/user/logout', { method: 'GET' })
                .then(() => window.location.href = '/dangnhap')
                .catch(() => alert('Lỗi khi đăng xuất!'));
        };
    </script>
</body>
</html>