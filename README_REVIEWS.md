# Chức năng Bình luận Sản phẩm

## Tổng quan
Chức năng bình luận cho phép người dùng đã đăng nhập viết bình luận về sản phẩm và xem các bình luận của người khác.

## Các tính năng

### 1. Viết bình luận
- Chỉ người dùng đã đăng nhập mới có thể viết bình luận
- Form bình luận hiển thị trong trang chi tiết sản phẩm
- Người dùng chưa đăng nhập sẽ thấy thông báo yêu cầu đăng nhập

### 2. Hiển thị bình luận
- Hiển thị tất cả bình luận của sản phẩm
- Hiển thị tên người viết, ngày viết và nội dung bình luận
- Sắp xếp theo thời gian (mới nhất trước)

### 3. Xóa bình luận
- Chỉ người viết bình luận mới có thể xóa bình luận của mình
- Nút "Xóa" chỉ hiển thị cho bình luận của user hiện tại

## API Endpoints

### 1. Thêm bình luận
```
POST /api/reviews/{productId}
Content-Type: application/json

{
    "reviewText": "Nội dung bình luận"
}
```

### 2. Lấy bình luận theo sản phẩm
```
GET /api/reviews/product/{productId}
```

### 3. Xóa bình luận
```
DELETE /api/reviews/{reviewId}
```

## Cấu trúc dữ liệu

### ProductReviewDTO
```java
{
    "reviewID": Long,
    "reviewerName": String,
    "reviewText": String,
    "reviewDate": LocalDateTime
}
```

## Cách sử dụng

### 1. Trong trang chi tiết sản phẩm
- Truy cập trang chi tiết sản phẩm với URL: `/chitietsanpham?id={productId}`
- Nếu đã đăng nhập, sẽ thấy form viết bình luận
- Nếu chưa đăng nhập, sẽ thấy thông báo yêu cầu đăng nhập
- Các bình luận sẽ được hiển thị bên dưới thông tin sản phẩm

### 2. Test API
- Sử dụng file `test_reviews.html` để test các API bình luận
- File này cho phép test thêm, lấy và xóa bình luận

## Bảo mật
- Tất cả API đều yêu cầu đăng nhập (trừ API lấy bình luận)
- Chỉ người viết bình luận mới có thể xóa bình luận của mình
- Session được sử dụng để xác thực người dùng

## CSS Classes
- `.reviews-section`: Container chính cho phần bình luận
- `.review-form`: Form viết bình luận
- `.review-item`: Mỗi bình luận
- `.review-header`: Header của bình luận (tên + ngày)
- `.review-content`: Nội dung bình luận

## Lưu ý
- Cần đảm bảo database có bảng `ProductReviews` với các trường tương ứng
- Cần có relationship giữa `ProductReviews`, `Customer` và `Product`
- Session phải được cấu hình đúng để lưu thông tin user 