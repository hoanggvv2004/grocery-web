<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>H Market</title>
    <link rel="stylesheet" href="/css/loctheodanhmucsanpham.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</head>
<body>
    <header class="header">
    <div class="container">
    <div class="logo">
    <a href="/trangchu">
    <img alt="LogoTrangChu" height="100" src="/data/logo/logotrangchu.png" width="100"/>
    </a>
    </div>
    <div class="search-bar">
        <input id="searchInput" placeholder="Tìm kiếm" type="text"/>
        <button id="searchBtn" class="search-btn">
            <img alt="SreachLogo" height="35" src="/data/logo/sreach-logo.png" width="35"/>
        </button>
    </div>
    <div class="cart">
    <a href="/giohang">
    <img alt="Giỏ hàng" src="/data/logo/cart.png"/>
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
      <div class="frame-inner">
        <div class="menu-title" onclick="toggleMenu()">Danh mục sản phẩm</div>
        <div class="menu-main" id="menu">
          <div class="menu-wrapper">
            <ul class="menu-container" id="category-list">
              <!-- Danh mục sẽ được load từ API và gắn ở đây -->
            </ul>
          </div>
        </div>
      </div>
    </div>

    <div class="home">
        <div class="wrapper">
            <div class="home-frame">
                <p id="category-title">Trang chủ / </p>
            </div>
            <div class="content">
                <div class="product-container">
                    <!-- Sản phẩm sẽ được render động ở đây -->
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
    <script>
        function getProductNameFromUrl() {
            const params = new URLSearchParams(window.location.search);
            return params.get('productName');
        }
        function getCategoryIdFromUrl() {
            const params = new URLSearchParams(window.location.search);
            return params.get('categoryId');
        }
        function loadCategoryName() {
            const categoryId = getCategoryIdFromUrl();
            if (!categoryId) return;
            $.ajax({
                url: '/api/categories/' + categoryId,
                method: 'GET',
                success: function(category) {
                    if (category && category.categoryName) {
                        $('#category-title').text('Trang chủ / ' + category.categoryName);
                    }
                }
            });
        }
        function renderProducts(products) {
            let html = '';
            if (products && products.length > 0) {
                products.forEach(function(product) {
                    const formattedPrice = new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(product.price);
                    html += '<div class="product-card">';
                    html += '<a href="/chitietsanpham?id=' + product.productID + '" class="product-link">';
                    html +=   '<img src="' + product.url_img_product + '" alt="' + product.productName + '" class="product-image" onerror="this.src=\'/images/no-image.png\'">';
                    html +=   '<div class="product-info">';
                    html +=     '<div class="product-name">' + product.productName + '</div>';
                    html +=     '<div class="product-price">' + formattedPrice + '</div>';
                    html +=     '<div class="product-stock">Còn lại: ' + (product.stock || 0) + '</div>';
                    html +=     '<button class="add-to-cart-btn" onclick="event.preventDefault(); addToCart(' + product.productID + ')">Thêm vào giỏ hàng</button>';
                    html +=   '</div>';
                    html += '</a>';
                    html += '</div>';
                });
            } else {
                html = '<p>Không có sản phẩm nào phù hợp.</p>';
            }
            $('.product-container').html(html);
        }
        function loadProductsByCategory(page = 1, pageSize = 12) {
            const categoryId = getCategoryIdFromUrl();
            if (!categoryId) return;
            $.ajax({
                url: '/api/product/category/' + categoryId + '/paged',
                method: 'GET',
                data: { page: page, pageSize: pageSize },
                success: function(response) {
                    renderProducts(response.products);
                },
                error: function() {
                    $('.product-container').html('<p>Không thể tải sản phẩm.</p>');
                }
            });
        }
        function loadProductsByName(productName) {
            $.ajax({
                url: '/api/product/search',
                method: 'GET',
                data: { productName: productName },
                success: function(products) {
                    renderProducts(products);
                    $('#category-title').text('Kết quả tìm kiếm cho: ' + productName);
                },
                error: function() {
                    $('.product-container').html('<p>Không thể tải sản phẩm.</p>');
                }
            });
        }
        $(document).ready(function() {
            const productName = getProductNameFromUrl();
            if (productName) {
                loadProductsByName(productName);
            } else {
                loadCategoryName();
                loadProductsByCategory();
            }
            $('#searchBtn').on('click', function(e) {
                e.preventDefault();
                const keyword = $('#searchInput').val().trim();
                if (keyword) {
                    window.location.href = '/loctheodanhmucsanpham?productName=' + encodeURIComponent(keyword);
                }
            });
            $('#searchInput').on('keypress', function(e) {
                if (e.which === 13) {
                    e.preventDefault();
                    $('#searchBtn').click();
                }
            });
        });
        const contextPath = window.location.pathname.substring(0, window.location.pathname.indexOf("/",2));
        
        function toggleDropdown(event) {
            event.preventDefault(); // Ngăn reload
            event.stopPropagation(); // Không lan ra ngoài
            const dropdown = event.target.closest('.dropdown');
            dropdown.classList.toggle('show');
        }

        // Ẩn dropdown khi click bên ngoài
        document.addEventListener('click', function (e) {
            document.querySelectorAll('.dropdown').forEach(function (dropdown) {
                if (!dropdown.contains(e.target)) {
                    dropdown.classList.remove('show');
                }
            });
        });

    
        // Ẩn menu khi click ra ngoài
        document.addEventListener("click", function(event) {
            var menu = document.getElementById("menu");
            var frame = document.querySelector(".frame");
    
            if (!menu.contains(event.target) && !frame.contains(event.target)) {
                menu.classList.remove('show');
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
        $(document).ready(function () {
            $('#logoutBtn').click(function (e) {
                e.preventDefault(); // Ngăn chuyển trang
                $.ajax({
                    url: '/api/user/logout',
                    type: 'GET',
                    success: function (response) {
                        // Logout thành công → chuyển về trang login
                        window.location.href = 'dangnhap';
                    },
                    error: function () {
                        alert("Lỗi khi đăng xuất");
                    }
                });
            });

            let currentPage = 1;
            const pageSize = 12;
            let totalPages = 1;

            // Function to safely get product property
            function getProductProperty(product, propertyName, defaultValue) {
                if (!product || product[propertyName] === undefined || product[propertyName] === null) {
                    return defaultValue;
                }
                return product[propertyName];
            }

            function createProductCard(product) {
                console.log('Creating card for product:', product);

                const imgUrl = getProductProperty(product, 'url_img_product', '');
                const name = getProductProperty(product, 'productName', 'Chưa có tên');
                const price = getProductProperty(product, 'price', 0);
                const stock = getProductProperty(product, 'stock', 0);
                const productId = getProductProperty(product, 'productID', 0);

                const formattedPrice = new Intl.NumberFormat('vi-VN', {
                    style: 'currency',
                    currency: 'VND'
                }).format(price);

                console.log('Formatted values:', { imgUrl, name, price: formattedPrice, stock, productId });

                // Khởi tạo chuỗi HTML
                let html = '';
                html += '<div class="product-card">';
                html += '<a href="/chitietsanpham?id=' + productId + '" class="product-link">';
                html +=   '<img src="' + imgUrl + '" ';
                html +=        'alt="anh san phammmm" ';
                html +=        'class="product-image" ';
                html +=        'onerror="this.src=\'/images/no-image.png\'">';
                html +=   '<div class="product-info">';
                html +=     '<div class="product-name">' + name + '</div>';
                html +=     '<div class="product-price">' + formattedPrice + '</div>';
                html +=     '<div class="product-stock">Còn lại: ' + stock + '</div>';
                html +=     '<button class="add-to-cart-btn" onclick="event.preventDefault(); addToCart(' + productId + ')">';
                html +=       'Thêm vào giỏ hàng';
                html +=     '</button>';
                html +=   '</div>';
                html += '</a>';
                html += '</div>';

                return html;
            }

            // Function to load products
            function loadProducts(append = false) {
                const productList = $("#product-list");
                if (!append) {
                    productList.html('<div class="loading-indicator"><p>Đang tải sản phẩm...</p></div>');
                }

                // Đảm bảo currentPage không âm
                if (currentPage < 1) currentPage = 1;

                $.ajax({
                    url: "${pageContext.request.contextPath}/api/product/all",
                    method: "GET",
                    data: {
                        pageSize: pageSize,
                        page: currentPage
                    },
                    success: function(response) {
                        if (!response || !response.products) {
                            productList.html('<p class="error-message">Lỗi: Không nhận được dữ liệu sản phẩm</p>');
                            $("#loadMoreBtn").hide();
                            return;
                        }

                        if (response.products.length === 0 && !append) {
                            productList.html('<p class="no-products">Không có sản phẩm nào!</p>');
                            $("#loadMoreBtn").hide();
                            return;
                        }

                        let productsHtml = '';
                        response.products.forEach((product, index) => {
                            try {
                                const cardHtml = createProductCard(product);
                                productsHtml += cardHtml;
                            } catch (err) {
                                console.error(`Error creating card for product ${index + 1}:`, err);
                            }
                        });

                        if (append) {
                            productList.append(productsHtml);
                        } else {
                            productList.html(productsHtml);
                        }

                        // Thêm CSS để hiển thị grid
                        productList.css({
                            'display': 'grid',
                            'grid-template-columns': 'repeat(auto-fill, minmax(250px, 1fr))',
                            'gap': '20px',
                            'padding': '20px'
                        });

                        // Cập nhật tổng số trang
                        totalPages = response.totalPages || 1;

                        // Hiển thị hoặc ẩn nút "Thêm"
                        if (currentPage < totalPages) {
                            $("#loadMoreBtn").show();
                        } else {
                            $("#loadMoreBtn").hide();
                        }
                    },
                    error: function(xhr, status, error) {
                        productList.html('<p class="error-message">Không thể tải danh sách sản phẩm. Vui lòng thử lại sau.</p>');
                        $("#loadMoreBtn").hide();
                    }
                });
            }

            // Initial load
            loadProducts();

            // Sự kiện nút "Thêm"
            $("#loadMoreBtn").click(function() {
                currentPage++;
                loadProducts(true); // append sản phẩm mới
            });
        });
        let categoriesLoaded = false;

        function toggleMenu() {
            const menu = $('#menu');
            menu.toggleClass('show');
            if (menu.hasClass('show') && !categoriesLoaded) {
                loadCategories();
            }
        }

        function loadCategories() {
            $.ajax({
                url: '/api/categories',
                method: 'GET',
                success: function (categories) {
                    var html = '';
                    categories.forEach(function(category) {
                        html += '<li class="category-item">';
                        html +=   '<a href="/loctheodanhmucsanpham?categoryId=' + category.categoryID + '">';
                        html +=     category.categoryName;
                        html +=   '</a>';
                        html += '</li>';
                    });
                    $('#category-list').html(html);
                    categoriesLoaded = true;
                },
                error: function (err) {
                    console.error('Lỗi khi tải danh mục:', err);
                    $('#category-list').html('<li>Không thể tải danh mục</li>');
                }
            });
        }

        // Function to add product to cart
        window.addToCart = function(productId) {
            if (!productId) {
                console.error('Invalid product ID:', productId);
                return;
            }
            
            $.ajax({
                url: "${pageContext.request.contextPath}/api/cart/add/" + productId,
                type: "POST",
                contentType: "application/json",
                data: JSON.stringify({ quantity: 1 }),
                success: function(response) {
                    alert(response.message || "Thêm vào giỏ hàng thành công!");
                },
                error: function(xhr) {
                    if (xhr.status === 401) {
                        alert("Bạn chưa đăng nhập! Vui lòng đăng nhập để thêm sản phẩm vào giỏ hàng.");
                        window.location.href = "${pageContext.request.contextPath}/dangnhap";
                    } else if (xhr.responseJSON && xhr.responseJSON.message) {
                        alert(xhr.responseJSON.message);
                    } else {
                        alert("Có lỗi xảy ra khi thêm vào giỏ hàng!");
                    }
                }
            });
        }
    </script>
</body>