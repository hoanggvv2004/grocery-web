<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh Sách Khách Hàng</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f4f4f4;
        }

        .content-container {
            width: 100%;
            max-width: 900px;
            margin: 0 auto;
            background: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }

        th {
            background-color: #f4f4f4;
        }

        .actions {
            display: flex;
            gap: 5px;
            justify-content: center;
        }

        .edit-btn, .delete-btn {
            padding: 5px 10px;
            border: none;
            color: white;
            border-radius: 3px;
            cursor: pointer;
        }

        .edit-btn {
            background-color: #007bff;
        }

        .delete-btn {
            background-color: #dc3545;
        }

        .edit-btn:hover {
            background-color: #0056b3;
        }

        .delete-btn:hover {
            background-color: #b30000;
        }
    </style>
</head>
<body>
    <div class="content-container">
        <h2>Danh Sách Khách Hàng</h2>
        <table>
            <thead>
                <tr>
                    <th>Tên khách hàng</th>
                    <th>Tài khoản</th>
                    <th>Mật khẩu</th>
                    <th>Địa chỉ</th>
                    <th>Số điện thoại</th>
                    <th>Tiền mua hàng</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>Trần Văn A</td>
                    <td>acb213</td>
                    <td>******</td>
                    <td>Số nhà 22, ngõ 222, đường 222</td>
                    <td>0987654321</td>
                    <td>$0</td>
                    <td class="actions">
                        <button class="edit-btn">Sửa</button>
                        <button class="delete-btn">Xóa</button>
                    </td>
                </tr>
                <!-- Thêm nhiều dòng khác nếu cần -->
                <tr>
                    <td>Trần Văn A</td>
                    <td>acb213</td>
                    <td>******</td>
                    <td>Số nhà 22, ngõ 222, đường 222</td>
                    <td>0987654321</td>
                    <td>$0</td>
                    <td class="actions">
                        <button class="edit-btn">Sửa</button>
                        <button class="delete-btn">Xóa</button>
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
</body>
</html>
