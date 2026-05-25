<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>H Market - Giỏ hàng</title>
    <link rel="stylesheet" href="/css/giohang.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        const contextPath = window.location.pathname.substring(0, window.location.pathname.indexOf("/",2));
        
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

        function loadCart() {
            $.ajax({
                url: contextPath + "/api/cart/list",
                type: "GET",
                success: function(response) {
                    if (!response) {
                        displayCartItems([]);
                        return;
                    }
                    displayCartItems(response);
                },
                error: function(xhr) {
                    if (xhr.status === 401) {
                        alert("Bạn chưa đăng nhập! Vui lòng đăng nhập để xem giỏ hàng.");
                        window.location.href = contextPath + "/dangnhap";
                    } else if (xhr.status === 500) {
                        alert("Có lỗi xảy ra khi tải giỏ hàng. Vui lòng thử lại sau!");
                        displayCartItems([]);
                    } else {
                        alert("Có lỗi xảy ra khi tải giỏ hàng!");
                        displayCartItems([]);
                    }
                }
            });
        }

        function displayCartItems(cartDetails) {
            const productList = $('.product-list');
            productList.empty();
            
            let totalAmount = 0;
            
            if (!cartDetails || !Array.isArray(cartDetails) || cartDetails.length === 0) {
                productList.html('<div class="empty-cart"><p>Giỏ hàng của bạn đang trống</p><a href="/trangchu" class="continue-shopping">Tiếp tục mua sắm</a></div>');
                $('.cart-summary .temp-total').text('0đ');
                $('.cart-summary .final-total').text('0đ');
                return;
            }

            let productsHtml = '';
            cartDetails.forEach(detail => {
                const product = detail.product;
                const formattedPrice = new Intl.NumberFormat('vi-VN').format(detail.unitPrice) + 'đ';
                const itemTotal = detail.totalPrice;
                totalAmount += itemTotal;

                let html = '';
                html += '<div class="product" data-id="' + detail.cartDetailID + '">';
                html +=     '<div class="product-select">';
                html +=         '<input type="checkbox" class="product-checkbox" ' +
                              'data-id="' + detail.cartDetailID + '" ' +
                              'data-price="' + detail.totalPrice + '" ' +
                              'data-unit-price="' + detail.unitPrice + '" ' +
                              'data-name="' + product.productName + '" checked>';
                html +=     '</div>';
                html +=     '<div class="product-image">';
                html +=         '<img src="' + product.url_img_product + '" ';
                html +=              'alt="' + product.productName + '" ';
                html +=              'onerror="this.src=\'/data/logo/logotrangchu.png\'">';
                html +=     '</div>';
                html +=     '<div class="product-info">';
                html +=         '<h3 class="product-name">' + product.productName + '</h3>';
                html +=         '<p class="price">' + formattedPrice + '</p>';
                html +=     '</div>';
                html +=     '<div class="quantity-controls">';
                html +=         '<button class="qty-btn minus" onclick="updateQuantity(' + detail.cartDetailID + ', ' + (detail.quantity - 1) + ')">-</button>';
                html +=         '<input type="text" class="qty-input" value="' + detail.quantity + '" readonly>';
                html +=         '<button class="qty-btn plus" onclick="updateQuantity(' + detail.cartDetailID + ', ' + (detail.quantity + 1) + ')">+</button>';
                html +=         '<button class="remove-btn" onclick="removeItem(' + detail.cartDetailID + ')">×</button>';
                html +=     '</div>';
                html += '</div>';

                productsHtml += html;
            });

            productList.html(productsHtml);
            updateTotalAmount();

            // Thêm event listener cho checkboxes
            $('.product-checkbox').change(function() {
                updateTotalAmount();
            });
        }

        function updateQuantity(cartDetailId, newQuantity) {
            if (newQuantity < 1) return;
            
            $.ajax({
                url: "/api/cart/update/" + cartDetailId,
                type: "POST",
                contentType: "application/json",
                data: JSON.stringify({
                    newQuantity: newQuantity
                }),
                success: function(response) {
                    loadCart(); // Tải lại giỏ hàng để cập nhật giao diện
                },
                error: function(xhr) {
                    if (xhr.status === 401) {
                        alert("Bạn chưa đăng nhập! Vui lòng đăng nhập để cập nhật giỏ hàng.");
                        window.location.href = "/dangnhap";
                    } else if (xhr.status === 500) {
                        alert("Có lỗi xảy ra khi cập nhật số lượng. Vui lòng thử lại sau!");
                    } else if (xhr.responseJSON && xhr.responseJSON.message) {
                        alert(xhr.responseJSON.message);
                    } else {
                        alert("Có lỗi xảy ra khi cập nhật số lượng!");
                    }
                    loadCart(); // Tải lại giỏ hàng để đồng bộ lại số lượng
                }
            });
        }

        function removeItem(cartDetailId) {
            if (confirm("Bạn có chắc muốn xóa sản phẩm này khỏi giỏ hàng?")) {
                $.ajax({
                    url: contextPath + "/api/cart/remove/" + cartDetailId,
                    type: "POST",
                    success: function(response) {
                        loadCart(); // Tải lại giỏ hàng
                    },
                    error: function(xhr) {
                        if (xhr.status === 401) {
                            alert("Bạn chưa đăng nhập!");
                            window.location.href = contextPath + "/dangnhap";
                        } else {
                            alert("Có lỗi xảy ra khi xóa sản phẩm!");
                        }
                    }
                });
            }
        }

        $(document).ready(function() {
            loadCart();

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
        });

        function updateTotalAmount() {
            let totalAmount = 0;
            $('.product-checkbox:checked').each(function() {
                totalAmount += parseFloat($(this).data('price'));
            });
            
            const formattedTotal = new Intl.NumberFormat('vi-VN').format(totalAmount) + 'đ';
            $('.cart-summary .temp-total').text(formattedTotal);
            $('.cart-summary .final-total').text(formattedTotal);
        }

        function proceedToCheckout() {
            const selectedItems = [];
            $('.product-checkbox:checked').each(function() {
                const checkbox = $(this);
                const productDiv = checkbox.closest('.product');
                console.log('Checkbox data:', {
                    id: checkbox.data('id'),
                    name: checkbox.data('name'),
                    unitPrice: checkbox.data('unit-price'),
                    price: checkbox.data('price'),
                    quantity: productDiv.find('.qty-input').val()
                });
                
                selectedItems.push({
                    id: checkbox.data('id'),
                    name: checkbox.data('name'),
                    quantity: parseInt(productDiv.find('.qty-input').val()),
                    unitPrice: parseInt(checkbox.data('unit-price')),
                    total: parseInt(checkbox.data('price'))
                });
            });

            console.log('Selected items:', selectedItems);

            if (selectedItems.length === 0) {
                alert('Vui lòng chọn ít nhất một sản phẩm để đặt hàng!');
                return;
            }

            // Lấy thông tin người dùng từ session
            $.ajax({
                url: '/api/user/current',
                type: 'GET',
                success: function(user) {
                    console.log('User info:', user);
                    showOrderConfirmation(selectedItems, user);
                },
                error: function() {
                    alert('Vui lòng đăng nhập để tiếp tục đặt hàng!');
                    window.location.href = '/dangnhap';
                }
            });
        }

        function showOrderConfirmation(items, user) {
            console.log('Showing confirmation for items:', items);
            
            // Điền thông tin khách hàng
            $('#customerName').text(user.fullname || user.username);
            $('#customerEmail').text(user.email);

            // Điền danh sách sản phẩm
            let html = '';
            let subtotal = 0;
            
            if (!items || items.length === 0) {
                console.error('No items to display');
                return;
            }

            // Thêm từng sản phẩm
            items.forEach(item => {
                const formattedUnitPrice = new Intl.NumberFormat('vi-VN').format(item.unitPrice);
                const formattedTotal = new Intl.NumberFormat('vi-VN').format(item.total);
                
                html += '<tr>';
                html += '<td style="text-align: left; padding: 10px; border-bottom: 1px solid #eee;">' + item.name + '</td>';
                html += '<td style="text-align: center; padding: 10px; border-bottom: 1px solid #eee;">' + item.quantity + '</td>';
                html += '<td style="text-align: right; padding: 10px; border-bottom: 1px solid #eee;">' + formattedUnitPrice + 'đ</td>';
                html += '<td style="text-align: right; padding: 10px; border-bottom: 1px solid #eee;">' + formattedTotal + 'đ</td>';
                html += '</tr>';
                
                subtotal += item.total;
            });

            // Cập nhật HTML vào bảng
            $('#orderItemsList').html(html);

            // Cập nhật style cho bảng
            $('#orderItemsList').parent('table').css({
                'width': '100%',
                'border-collapse': 'collapse',
                'margin-bottom': '20px'
            });

            // Cập nhật tổng tiền
            const formattedSubtotal = new Intl.NumberFormat('vi-VN').format(subtotal) + 'đ';
            $('#subtotal').text(formattedSubtotal);
            $('#totalAmount').text(formattedSubtotal);

            // Hiển thị modal
            $('#confirmOrderModal').css('display', 'block');
        }

        function closeOrderModal() {
            $('#confirmOrderModal').css('display', 'none');
        }

        function confirmOrder() {
            const selectedItems = [];
            $('.product-checkbox:checked').each(function() {
                selectedItems.push($(this).data('id'));
            });

            const totalAmount = $('#totalAmount').text().replace(/\D/g, '');
            
            // Gửi request tạo đơn hàng
            $.ajax({
                url: '/api/orders/create',
                type: 'POST',
                contentType: 'application/json',
                data: JSON.stringify({
                    items: selectedItems,
                    totalAmount: totalAmount,
                    customerName: $('#customerName').text(),
                    customerEmail: $('#customerEmail').text()
                }),
                success: function(response) {
                    console.log('Đặt hàng thành công:', response);
                    window.location.href = '/dathangthanhcong';
                },
                error: function(xhr, status, error) {
                    console.error('Lỗi khi đặt hàng:', xhr.responseText);
                    if (xhr.status === 401) {
                        alert('Bạn chưa đăng nhập! Vui lòng đăng nhập để đặt hàng.');
                        window.location.href = '/dangnhap';
                    } else {
                        alert('Có lỗi xảy ra khi đặt hàng: ' + (xhr.responseText || 'Vui lòng thử lại sau'));
                    }
                }
            });
        }

        // Đóng modal khi click bên ngoài
        $(window).click(function(event) {
            if (event.target == document.getElementById('confirmOrderModal')) {
                closeOrderModal();
            }
        });

        // Đóng modal khi click nút close
        $('.close-modal').click(function() {
            closeOrderModal();
        });

        // Thêm sự kiện khi document ready
        $(document).ready(function() {
            // Đảm bảo modal được khởi tạo
            if ($('#confirmOrderModal').length === 0) {
                console.error('Modal not found in DOM');
            }
            
            // Đảm bảo bảng được khởi tạo
            if ($('#orderItemsList').length === 0) {
                console.error('Order items table not found in DOM');
            }

            // Xử lý sự kiện click nút close
            $('.close-modal').on('click', function() {
                closeOrderModal();
            });

            // Xử lý sự kiện click bên ngoài modal
            $(window).on('click', function(event) {
                if ($(event.target).is('#confirmOrderModal')) {
                    closeOrderModal();
                }
            });

            // Xử lý sự kiện click nút Hủy
            $('.cancel-order-btn').on('click', function() {
                closeOrderModal();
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
    </div>
    <div class="home">
        <div class="home-container">
            <!-- Phần sản phẩm bên trái -->
            <div class="product-list">
                <!-- Sản phẩm sẽ được thêm vào đây bằng JavaScript -->
            </div>

            <!-- Phần giỏ hàng bên phải -->
            <div class="cart-summary">
                <p><span>Tạm tính giỏ hàng:</span> <span class="temp-total">0đ</span></p>
                <p><span>Khuyến mãi:</span> <span>0đ</span></p>
                <p><span>Tiết kiệm được:</span> <span>0đ</span></p>
                <hr>
                <p><strong>Thành tiền:</strong> <strong class="final-total">0đ</strong></p>
                <p>(Giá đã bao gồm VAT)</p>
                <button class="checkout-btn" onclick="proceedToCheckout()">Thanh toán</button>
            </div>
        </div>
    </div>

    <!-- Modal xác nhận đơn hàng -->
    <div id="confirmOrderModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <span class="close-modal">&times;</span>
                <h2>Xác nhận đơn hàng</h2>
            </div>
            <div class="customer-info">
                <p><strong>Tên người đặt:</strong> <span id="customerName"></span></p>
                <p><strong>Email:</strong> <span id="customerEmail"></span></p>
            </div>
            <div class="order-items">
                <h3>Danh sách sản phẩm</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Tên sản phẩm</th>
                            <th style="text-align: center;">Số lượng</th>
                            <th style="text-align: right;">Đơn giá</th>
                            <th style="text-align: right;">Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody id="orderItemsList">
                    </tbody>
                </table>
            </div>
            <div class="order-total">
                <p>Tổng tiền hàng: <span id="subtotal">0đ</span></p>
                <p>Phí vận chuyển: <span id="shippingFee">0đ</span></p>
                <p class="final-amount">Tổng thanh toán: <span id="totalAmount">0đ</span></p>
            </div>
            <div class="modal-buttons">
                <button class="cancel-order-btn" onclick="closeOrderModal()">Hủy</button>
                <button class="confirm-order-btn" onclick="confirmOrder()">Đặt hàng</button>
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
