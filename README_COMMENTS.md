# Hướng dẫn sử dụng chức năng Bình luận sản phẩm

## Tổng quan
Chức năng bình luận sản phẩm cho phép người dùng đã đăng nhập có thể:
- Xem các bình luận của sản phẩm
- Thêm bình luận mới
- Xem thông tin người bình luận và ngày bình luận

## Cấu trúc dữ liệu

### Model ProductReviews
```java
@Entity
@Table(name = "ProductReviews")
public class ProductReviews {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long reviewID;
    
    @ManyToOne
    @JoinColumn(name = "customerID")
    private Customer customer;
    
    @ManyToOne
    @JoinColumn(name = "productID")
    private Product product;
    
    @Column(name = "reviewText")
    private String reviewText;
    
    @Column(name = "reviewDate")
    private LocalDateTime reviewDate;
}
```

### DTO ProductReviewDTO
```java
public class ProductReviewDTO {
    private Long reviewID;
    private String reviewerName;  // Tên người bình luận
    private String reviewText;    // Nội dung bình luận
    private LocalDateTime reviewDate; // Ngày bình luận
}
```

## API Endpoints

### 1. Lấy danh sách bình luận của sản phẩm
```
GET /api/reviews/product/{productId}
```
**Response:**
```json
[
  {
    "reviewID": 1,
    "reviewerName": "Nguyễn Văn A",
    "reviewText": "Sản phẩm rất tốt!",
    "reviewDate": "2024-01-15T10:30:00"
  }
]
```

### 2. Thêm bình luận mới
```
POST /api/reviews/{productId}
Content-Type: application/json

{
  "reviewText": "Nội dung bình luận"
}
```
**Response:**
```
"Đánh giá đã được lưu"
```

### 3. Xóa bình luận
```
DELETE /api/reviews/{reviewId}
```
**Response:**
```
"Xóa bình luận thành công."
```

### 4. Lấy thông tin user hiện tại
```
GET /api/user/current
```
**Response:**
```json
{
  "userID": 1,
  "username": "user123",
  "fullname": "Nguyễn Văn A",
  "role": "CUSTOMER"
}
```

## Giao diện người dùng

### Trang chi tiết sản phẩm (JSP)
- **File:** `back-end/demo/src/main/webapp/jsp/chitietsanpham.jsp`
- Hiển thị bình luận bên cạnh thông tin sản phẩm
- Form nhập bình luận mới
- Hiển thị số lượng bình luận

### Trang chi tiết sản phẩm (HTML Front-end)
- **File:** `front-end/user/chitietsanpham.html`
- Giao diện tương tự như JSP
- Sử dụng JavaScript để tương tác với API

### File test API
- **File:** `test_api.html`
- Dùng để test các API endpoints
- Hiển thị kết quả chi tiết

## Tính năng

### 1. Hiển thị bình luận
- Tên người bình luận (reviewerName)
- Ngày bình luận (định dạng Việt Nam)
- Nội dung bình luận
- Phân biệt bình luận của mình (border màu đỏ bên trái)

### 2. Thêm bình luận
- Chỉ user đã đăng nhập mới có thể bình luận
- Validation nội dung không được để trống
- Thông báo thành công/thất bại
- Tự động refresh danh sách bình luận

### 3. Responsive Design
- Giao diện thích ứng với màn hình nhỏ
- CSS animations và hover effects
- Styling nhất quán với theme của website

## Cách sử dụng

### 1. Xem bình luận
- Truy cập trang chi tiết sản phẩm
- Phần bình luận sẽ hiển thị bên phải thông tin sản phẩm
- Số lượng bình luận được hiển thị ở tiêu đề

### 2. Thêm bình luận
- Đăng nhập vào hệ thống
- Nhập nội dung bình luận vào textarea
- Nhấn nút "Gửi bình luận"
- Bình luận sẽ xuất hiện ngay lập tức

### 3. Test API
- Mở file `test_api.html` trong trình duyệt
- Test từng chức năng một cách độc lập
- Xem kết quả chi tiết

## Lưu ý kỹ thuật

### 1. Session Management
- Sử dụng HttpSession để quản lý user đăng nhập
- API `/api/user/current` để lấy thông tin user hiện tại

### 2. Error Handling
- Xử lý lỗi 401 (chưa đăng nhập)
- Xử lý lỗi 404 (không tìm thấy sản phẩm/bình luận)
- Hiển thị thông báo lỗi thân thiện

### 3. Security
- Chỉ user đã đăng nhập mới có thể thêm bình luận
- Validation dữ liệu đầu vào
- Sử dụng prepared statements để tránh SQL injection

### 4. Performance
- Sử dụng AJAX để load bình luận không reload trang
- Lazy loading cho danh sách bình luận dài
- Caching thông tin user hiện tại

## Troubleshooting

### 1. Không hiển thị bình luận
- Kiểm tra console browser để xem lỗi JavaScript
- Kiểm tra network tab để xem API calls
- Đảm bảo backend đang chạy

### 2. Không thể thêm bình luận
- Kiểm tra đã đăng nhập chưa
- Kiểm tra nội dung bình luận không được để trống
- Kiểm tra API endpoint có đúng không

### 3. Lỗi 401 Unauthorized
- Đăng nhập lại vào hệ thống
- Kiểm tra session có bị timeout không
- Clear browser cache và cookies

## Tương lai

### Tính năng có thể thêm:
- Đánh giá sao (rating)
- Phản hồi bình luận (reply)
- Like/Dislike bình luận
- Báo cáo bình luận không phù hợp
- Phân trang cho danh sách bình luận
- Filter bình luận theo rating
- Upload ảnh trong bình luận 