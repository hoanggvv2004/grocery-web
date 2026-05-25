<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>H Market - Chi tiết sản phẩm</title>
    <link rel="stylesheet" href="/css/chitietsanpham.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        const contextPath = window.location.pathname.substring(0, window.location.pathname.indexOf("/",2));
        
        // Khởi tạo thông tin user hiện tại từ JSP
        const currentUserName = '<c:out value="${sessionScope.user.fullname}" default=""/>';
        
        function toggleDropdown(event) {
            event.preventDefault();
            event.stopPropagation();
            const dropdown = event.target.closest('.dropdown');
            dropdown.classList.toggle('show');
        }

        document.addEventListener('click', function (e) {
            document.querySelectorAll('.dropdown').forEach(function (dropdown) {
                if (!dropdown.contains(e.target)) {
                    dropdown.classList.remove('show');
                }
            });
        });

        function toggleMenu() {
            var menu = document.getElementById("menu");
            menu.style.display = menu.style.display === "block" ? "none" : "block";
        }
    
        document.addEventListener("click", function(event) {
            var menu = document.getElementById("menu");
            var frame = document.querySelector(".frame");
    
            if (!menu.contains(event.target) && !frame.contains(event.target)) {
                menu.style.display = "none";
            }
        });

        function showSubMenu(id) {
            var submenus = document.querySelectorAll('.submenu');
            submenus.forEach(menu => menu.style.display = 'none');
            var submenu = document.getElementById(id);
            if (submenu) {
                submenu.style.display = 'block';
            }
        }

        function hideSubMenu() {
            var submenus = document.querySelectorAll('.submenu');
            submenus.forEach(menu => menu.style.display = 'none');
        }

        function decreaseQuantity() {
            let qty = document.getElementById("quantity");
            if (parseInt(qty.value) > 1) {
                qty.value = parseInt(qty.value) - 1;
            }
        }

        function increaseQuantity() {
            let qty = document.getElementById("quantity");
            const maxStock = parseInt(qty.getAttribute('max'));
            const newValue = parseInt(qty.value) + 1;
            if (newValue <= maxStock) {
                qty.value = newValue;
            }
        }

        function addToCart(productId) {
            const quantity = document.getElementById("quantity").value;
            $.ajax({
                url: contextPath + "/api/cart/add/" + productId + "?quantity=" + quantity,
                type: "POST",
                success: function(response) {
                    alert(response.message || "Thêm vào giỏ hàng thành công!");
                },
                error: function(xhr) {
                    if (xhr.status === 401) {
                        alert("Bạn chưa đăng nhập! Vui lòng đăng nhập để thêm sản phẩm vào giỏ hàng.");
                        window.location.href = contextPath + "/dangnhap";
                    } else if (xhr.responseJSON && xhr.responseJSON.message) {
                        alert(xhr.responseJSON.message);
                    } else {
                        alert("Có lỗi xảy ra khi thêm vào giỏ hàng!");
                    }
                }
            });
        }

        function submitReview() {
            const reviewText = document.getElementById('reviewText').value.trim();
            if (!reviewText) {
                alert('Vui lòng nhập nội dung bình luận!');
                return;
            }

            const productId = new URLSearchParams(window.location.search).get('id');
            $.ajax({
                url: contextPath + "/api/reviews/" + productId,
                type: "POST",
                contentType: "application/json",
                data: JSON.stringify({
                    reviewText: reviewText
                }),
                success: function(response) {
                    alert('Bình luận đã được gửi thành công!');
                    document.getElementById('reviewText').value = '';
                    loadReviews(); // Tải lại danh sách bình luận
                },
                error: function(xhr) {
                    if (xhr.status === 401) {
                        alert("Bạn chưa đăng nhập! Vui lòng đăng nhập để bình luận.");
                        window.location.href = contextPath + "/dangnhap";
                    } else if (xhr.responseJSON && xhr.responseJSON.message) {
                        alert(xhr.responseJSON.message);
                    } else {
                        alert("Có lỗi xảy ra khi gửi bình luận!");
                    }
                }
            });
        }

        function loadReviews() {
            const productId = new URLSearchParams(window.location.search).get('id');
            $.ajax({
                url: contextPath + "/api/reviews/product/" + productId,
                type: "GET",
                success: function(reviews) {
                    displayReviews(reviews);
                },
                error: function(xhr) {
                    console.error('Error loading reviews:', xhr);
                    $('#reviewsContainer').html('<p>Có lỗi khi tải bình luận</p>');
                }
            });
        }

        function displayReviews(reviews) {
            const container = $('#reviewsContainer');
            if (reviews.length === 0) {
                container.html('<p>Chưa có bình luận nào cho sản phẩm này.</p>');
                return;
            }

            let html = '<h3>Bình luận (' + reviews.length + ')</h3>';
            
            reviews.forEach(function(review) {
                const date = new Date(review.reviewDate).toLocaleDateString('vi-VN', {
                    year: 'numeric',
                    month: 'long',
                    day: 'numeric',
                    hour: '2-digit',
                    minute: '2-digit'
                });

                // Kiểm tra xem user hiện tại có phải là người viết bình luận không
                const isMyReview = currentUserName && currentUserName === review.reviewerName;
                
                // Hiển thị tên người dùng - nếu là bình luận của mình thì hiển thị "Bạn"
                const displayName = isMyReview ? 'Bạn' : review.reviewerName;
                
                // Tạo HTML cho nút sửa và xóa nếu là bình luận của user hiện tại
                let actionButtons = '';
                if (isMyReview) {
                    actionButtons = '<button onclick="editReview(' + review.reviewID + ', \'' + review.reviewText.replace(/'/g, '\\\'') + '\')" style="background-color: #007bff; color: white; padding: 5px 10px; border: none; border-radius: 3px; cursor: pointer; font-size: 12px; margin-right: 5px;">Sửa</button>' +
                                   '<button onclick="deleteReview(' + review.reviewID + ')" style="background-color: #dc3545; color: white; padding: 5px 10px; border: none; border-radius: 3px; cursor: pointer; font-size: 12px;">Xóa</button>';
                }
                
                html += '<div class="review-item" id="review-' + review.reviewID + '">' +
                    '<div class="review-header">' +
                    '<strong>' + displayName + '</strong>' +
                    '<div style="display: flex; align-items: center; gap: 10px;">' +
                    '<span class="review-date">' + date + '</span>' +
                    actionButtons +
                    '</div>' +
                    '</div>' +
                    '<div class="review-content" id="review-content-' + review.reviewID + '">' +
                    review.reviewText +
                    '</div>' +
                    '</div>';
            });
            container.html(html);
        }

        function editReview(reviewId, currentText) {
            const reviewItem = $('#review-' + reviewId);
            const contentDiv = $('#review-content-' + reviewId);
            
            // Tạo form sửa bình luận
            const editForm = '<div class="edit-review-form">' +
                '<textarea id="edit-review-text" style="width: 100%; min-height: 80px; padding: 10px; border: 1px solid #ddd; border-radius: 5px; resize: vertical; margin-bottom: 10px;">' + currentText + '</textarea>' +
                '<div style="display: flex; gap: 10px;">' +
                '<button onclick="saveReview(' + reviewId + ')" style="background-color: #28a745; color: white; padding: 8px 15px; border: none; border-radius: 3px; cursor: pointer;">Lưu</button>' +
                '<button onclick="cancelEdit(' + reviewId + ', \'' + currentText.replace(/'/g, '\\\'') + '\')" style="background-color: #6c757d; color: white; padding: 8px 15px; border: none; border-radius: 3px; cursor: pointer;">Hủy</button>' +
                '</div>' +
                '</div>';
            
            contentDiv.html(editForm);
        }

        function saveReview(reviewId) {
            const newText = $('#edit-review-text').val().trim();
            if (!newText) {
                alert('Vui lòng nhập nội dung bình luận!');
                return;
            }

            $.ajax({
                url: contextPath + "/api/reviews/" + reviewId,
                type: "PUT",
                contentType: "application/json",
                data: JSON.stringify({
                    reviewText: newText
                }),
                success: function(response) {
                    alert('Cập nhật bình luận thành công!');
                    loadReviews(); // Tải lại danh sách bình luận
                },
                error: function(xhr) {
                    if (xhr.responseJSON && xhr.responseJSON.message) {
                        alert(xhr.responseJSON.message);
                    } else {
                        alert("Có lỗi xảy ra khi cập nhật bình luận!");
                    }
                }
            });
        }

        function cancelEdit(reviewId, originalText) {
            $('#review-content-' + reviewId).html(originalText);
        }

        function deleteReview(reviewId) {
            if (confirm('Bạn có chắc chắn muốn xóa bình luận này?')) {
                $.ajax({
                    url: contextPath + "/api/reviews/" + reviewId,
                    type: "DELETE",
                    success: function(response) {
                        alert('Xóa bình luận thành công!');
                        loadReviews(); // Tải lại danh sách bình luận
                    },
                    error: function(xhr) {
                        if (xhr.responseJSON && xhr.responseJSON.message) {
                            alert(xhr.responseJSON.message);
                        } else {
                            alert("Có lỗi xảy ra khi xóa bình luận!");
                        }
                    }
                });
            }
        }

        function goBack() {
            window.history.back();
        }

        $(document).ready(function() {
            $('#logoutBtn').click(function (e) {
                e.preventDefault();
                $.ajax({
                    url: '/api/user/logout',
                    type: 'GET',
                    success: function (response) {
                        window.location.href = 'dangnhap';
                    },
                    error: function () {
                        alert("Lỗi khi đăng xuất");
                    }
                });
            });

            // Lấy ID sản phẩm từ URL
            const urlParams = new URLSearchParams(window.location.search);
            const productId = urlParams.get('id');

            if (!productId) {
                alert('Không tìm thấy ID sản phẩm');
                goBack();
                return;
            }

            // Gọi API để lấy thông tin sản phẩm
            $.ajax({
                url: "/api/product/" + productId,
                type: "GET",
                success: function(response) {
                    if (!response) {
                        alert('Không tìm thấy thông tin sản phẩm');
                        goBack();
                        return;
                    }

                    const product = response;
                    console.log('Product data:', product); // Debug log

                    // Cập nhật tiêu đề trang
                    document.title = "H Market - " + product.productName;

                    // Cập nhật thông tin sản phẩm
                    $('.product-title').text(product.productName);
                    $('.id-product').text('Mã sản phẩm: ' + product.productID);
                    
                    // Format giá tiền
                    const formattedPrice = new Intl.NumberFormat('vi-VN', {
                        style: 'currency',
                        currency: 'VND'
                    }).format(product.price);
                    $('.price span').text(formattedPrice);

                    // Cập nhật hình ảnh
                    if (product.url_img_product) {
                        $('.product-image img').attr('src', product.url_img_product);
                    } else {
                        $('.product-image img').attr('src', '/data/logo/logotrangchu.png');
                    }
                    
                    // Cập nhật tình trạng kho
                    const stockStatus = product.stock > 0 
                        ? `Còn hàng (${product.stock} sản phẩm)`
                        : 'Hết hàng';
                    $('.status span').text(stockStatus);
                    $('.status span').removeClass('in-stock out-of-stock')
                        .addClass(product.stock > 0 ? 'in-stock' : 'out-of-stock');

                    // Cập nhật số lượng tối đa có thể mua
                    $('#quantity').attr('max', product.stock);

                    // Hiển thị/ẩn nút thêm vào giỏ hàng và input số lượng
                    if (product.stock > 0) {
                        $('.quantity').show();
                        $('.add-to-cart').show();
                    } else {
                        $('.quantity').hide();
                        $('.add-to-cart').hide();
                    }

                    // Cập nhật mô tả sản phẩm
                    $('.product-description').html(product.productDescription || 'Chưa có mô tả cho sản phẩm này');

                    // Tải bình luận sản phẩm
                    loadReviews();
                },
                error: function(xhr, status, error) {
                    console.error('Error:', error); // Debug log
                    alert('Không thể tải thông tin sản phẩm. Vui lòng thử lại sau.');
                    goBack();
                }
            });
        });
    </script>
</head>
<body>
    <header class="header">
        <div class="container">
            <div class="logo"> 
                <a href="/trangchu">
                    <img src="/data/logo/logotrangchu.png" alt="LogoTrangChu"  width="100" height="100">
                </a>
            </div>
            <div class="search-bar">
                <input type="text" placeholder="Tìm kiếm">
                <button class="close-btn">
                    <img src="/data/logo/sreach-logo.png" alt="SreachLogo" width="35" height="35">
                </button>
            </div>
            <div class="cart">
                <a href="/giohang">
                    <img src="/data/logo/cart.png" alt="Giỏ hàng">
                </a>
                <a href="/giohang">Giỏ Hàng</a>
            </div>
            <div class="auth-links">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <div class="dropdown">
                            <a href="#" onclick="toggleDropdown(event)">Tài khoản</a>
                            <ul class="dropdown-menu" id="accountDropdown">
                                <li><a href="/taikhoan">Thông tin chi tiết</a></li>
                                <li><a href="/doimatkhau">Đổi mật khẩu</a></li>
                                <li><a href="/donhangdadat">Đơn hàng đã đặt</a></li>
                                <li><a href="#" id="logoutBtn">Đăng xuất</a></li>
                            </ul>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <a href="/dangnhap">Đăng nhập</a> | <a href="/dangki">Đăng ký</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </header>
    <div class="frame">
        <a href="javascript:void(0)" onclick="toggleMenu()">Danh mục sản phẩm</a>
        <div class="menu-main" id="menu">
            <div class="menu-wrapper">
                <div class="menu-container">
                    <li><a href="#" onclick="hideSubMenu(); return false;">Trứng - Đậu Hũ</a></li>
                    <li><a href="#" onclick="showSubMenu('submenu-milk'); return false;">Sữa</a></li>
                    <li><a href="#" onclick="showSubMenu('submenu-fruit'); return false;">Rau - Củ - Quả</a></li>
                    <li><a href="#" onclick="showSubMenu('submenu-wash'); return false;">Nước Giặt, Tẩy Rửa</a></li>
                    <li><a href="#" onclick="showSubMenu('submenu-personalCare'); return false;">Đồ Chăm Sóc Cá Nhân</a></li>
                    <li><a href="#" onclick="showSubMenu('submenu-meat'); return false;">Thịt</a></li>
                    <li><a href="#" onclick="showSubMenu('submenu-drink'); return false;">Đồ Uống</a></li>
                    <li><a href="#" onclick="showSubMenu('submenu-fastFood'); return false;">Thực Phẩm Ăn Liền</a></li>
                    <li><a href="#" onclick="showSubMenu('submenu-dryFood'); return false;">Thực Phẩm Khô</a></li>
                    <li><a href="#" onclick="showSubMenu('submenu-giaVi'); return false;">Gia Vị</a></li>
                    <li><a href="#" onclick="showSubMenu('submenu-houseItems'); return false;">Đồ Gia Dụng</a></li>
                    <li><a href="#" onclick="showSubMenu('submenu-houseItems'); return false;">Chăm Sóc Bé</a></li>
                    <li><a href="#" onclick="hideSubMenu(); return false;">Đồ Chơi</a></li>
                </div>   
                <div class="submenu" id="submenu-milk">
                    <li><a href="#">Sữa Tươi</a></li>
                    <li><a href="#">Sữa Hạt - Sữa Đậu</a></li>
                    <li><a href="#">Sữa Bột</a></li>
                </div>
                <div class="submenu" id="submenu-fruit">
                    <li><a href="#">Rau Lá</a></li>
                    <li><a href="#">Củ</a></li>
                    <li><a href="#">Quả</a></li>
                </div>
                <div class="submenu" id="submenu-wash">
                    <li><a href="#">Nước Giặt</a></li>
                    <li><a href="#">Nước Xả</a></li>
                    <li><a href="#">Nước Rửa Chén</a></li>
                    <li><a href="#">Bình Xịt Côn Trùng</a></li>
                    <li><a href="#">Nước Lau Sàn - Lau Kính</a></li>
                    <li><a href="#">Nước Tẩy Rửa</a></li>
                </div>
                <div class="submenu" id="submenu-personalCare">
                    <li><a href="#">Chăm Sóc Răng Miệng</a></li>
                    <li><a href="#">Chăm Sóc Da</a></li>
                    <li><a href="#">Chăm Sóc Phụ Nữ</a></li>
                    <li><a href="#">Khăn Giấy, Khăn Ướt</a></li>
                    <li><a href="#">Chăm Sóc Cá Nhân Khác</a></li>
                </div>
                <div class="submenu" id="submenu-meat">
                    <li><a href="#">Thịt</a></li>
                    <li><a href="#">Hải Sản</a></li>
                </div>
                <div class="submenu" id="submenu-drink">
                    <li><a href="#">Đồ Uống Có Cồn</a></li>
                    <li><a href="#">Nước Ngọt</a></li>
                    <li><a href="#">Nước Lọc Các Loại</a></li>
                    <li><a href="#">Cà Phê</a></li>
                </div>
                <div class="submenu" id="submenu-fastFood">
                    <li><a href="#">Mì</a></li>
                    <li><a href="#">Miến</a></li>
                    <li><a href="#">Cháo</a></li>
                    <li><a href="#">Phở</a></li>
                    <li><a href="#">Bún</a></li>
                </div>
                <div class="submenu" id="submenu-dryFood">
                    <li><a href="#">Gạo</a></li>
                    <li><a href="#">Ngũ Cốc</a></li>
                    <li><a href="#">Thực Phẩm Đóng Hộp</a></li>
                    <li><a href="#">Bột Các Loại</a></li>
                </div>
                <div class="submenu" id="submenu-giaVi">
                    <li><a href="#">Dầu Ăn</a></li>
                    <li><a href="#">Nước Mắm</a></li>
                    <li><a href="#">Nước Tương</a></li>
                    <li><a href="#">Đường</a></li>
                    <li><a href="#">Hạt Nêm</a></li>
                    <li><a href="#">Các Gia Vị Khác</a></li>
                </div>
                <div class="submenu" id="submenu-houseItems">
                    <li><a href="#">Đồ Dùng Phòng Ngủ</a></li>
                    <li><a href="#">Đồ Dùng Nhà Bếp</a></li>
                    <li><a href="#">Đồ Dùng Trong Nhà</a></li>
                    <li><a href="#">Dụng Cụ Sửa Chữa</a></li>
                    <li><a href="#">Thiết Bị Dùng Điện Trong Nhà</a></li>
                </div>
                <div class="submenu" id="submenu-babyCare">
                    <li><a href="#">Sữa Bột - Sữa Dinh Dưỡng</a></li>
                    <li><a href="#">Tã - Bỉm</a></li>
                    <li><a href="#">Sữa Tắm, Gội Cho Bé</a></li>
                    <li><a href="#">Chăm Sóc Cá Nhân Cho Bé</a></li>
                </div>
            </div>
        </div>
    </div>
    <div class="home">
        <button onclick="goBack()" class="back-btn">← Quay lại</button>
        <p>Trang chủ / <span class="product-title"></span></p>
        <div class="product-card">
            <div class="product-container">
                <div class="product-image">
                    <img src="" alt="" onerror="this.src='/data/logo/logotrangchu.png'">
                </div>
                <div class="product-info">
                    <h2 class="product-title"></h2>
                    <p class="id-product"></p>
                    <div class="price-container">
                        <p class="price">Giá: <span></span></p>
                    </div>
                    <p class="status">Tình trạng: <span></span></p>
                    <div class="shipping-info">
                        <p>Miễn phí giao hàng cho đơn từ 300.000đ.</p>
                        <p>Giao hàng trong 2 giờ.</p>
                    </div>
                    <div class="quantity" style="display: none;">
                        <p>Số lượng:</p>
                        <button class="qty-btn" onclick="decreaseQuantity()">-</button>
                        <input type="text" id="quantity" value="1" max="1">
                        <button class="qty-btn" onclick="increaseQuantity()">+</button>
                    </div>
                    <button class="add-to-cart" style="display: none;" onclick="addToCart(new URLSearchParams(window.location.search).get('id'))">
                        Thêm vào giỏ hàng
                    </button>
                </div>
            </div>
        </div>
        <div class="info-container" style="display: flex; align-items: flex-start;">
            <div class="left">
                <div style="display: flex; align-items: center; gap: 20px;">
                    <h2 style="margin-bottom: 20px;">Thông tin sản phẩm</h2>
                </div>
                <div class="product-description"></div>
            </div>
            <div class="right">
                <!-- Phần bình luận -->
                <div class="reviews-section" style="margin-left: 40px;">
                    <h2 style="margin-bottom: 20px;">Bình luận sản phẩm</h2>
                    
                    <!-- Form bình luận -->
                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <div class="review-form" style="margin-bottom: 30px;">
                                <h3>Viết bình luận</h3>
                                <div style="margin-bottom: 15px;">
                                    <textarea id="reviewText" placeholder="Nhập bình luận của bạn..." 
                                              style="width: 100%; min-height: 100px; padding: 10px; border: 1px solid #ddd; border-radius: 5px; resize: vertical;"></textarea>
                                </div>
                                <button onclick="submitReview()" 
                                        style="background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer;">
                                    Gửi bình luận
                                </button>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div style="margin-bottom: 30px; padding: 15px; background-color: #f8f9fa; border-radius: 5px;">
                                <p>Vui lòng <a href="/dangnhap" style="color: #007bff;">đăng nhập</a> để viết bình luận.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                    
                    <!-- Hiển thị bình luận -->
                    <div id="reviewsContainer">
                        <p>Đang tải bình luận...</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <footer class="footer">
        <div class="footer-top">
            <div class="footer-top-frame">
                <img src="/data/logo/free_shipping.png" alt="Free Shipping">
                <p>Miễn phí giao hàng trong phạm vi 2km<br>Giao hàng siêu tốc</p>
            </div>
           <div class="footer-top-frame">
                <img src="/data/logo/hang-chat-luong.png" alt="100% Chính Hãng">
                <p>Hàng đảm bảo chính hãng</p>
           </div>
        </div>
        <div class="footer-bottom">
            <div class="footer-container">
                <div class="footer-info">
                    <h3>H Market</h3>
                    <p>Địa chỉ: Xóm Cuốn Cờ, Xã Khôi Kỳ, Huyện Đại Từ, Tỉnh Thái Nguyên</p>
                    <p>Số điện thoại: 0926858529</p>
                    <p>Email: hoanggvv2004@gmail.com</p>
                </div>
                <div class="footer-contact">
                    <p>Liên hệ với chúng tôi</p>
                    <div class="social-icons">
                        <a href="https://www.facebook.com/hwangvis.204" target="_blank">
                            <img src="/data/logo/Facebook_Logo.png" alt="Facebook">
                        </a>
                        <a href="https://zalo.me/0926858529" target="_blank">
                            <img src="/data/logo/zalo-icon.png" alt="Zalo">
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </footer>
</body>
</html>