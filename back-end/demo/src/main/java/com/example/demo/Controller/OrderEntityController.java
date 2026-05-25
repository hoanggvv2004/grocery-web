    package com.example.demo.Controller;

    import com.example.demo.Model.Cart;
    import com.example.demo.Model.CartDetail;
    import com.example.demo.Model.Customer;
    import com.example.demo.Model.OrderDetail;
    import com.example.demo.Model.OrderEntity;
    import com.example.demo.Model.User;
    import com.example.demo.Services.CartService;
    import com.example.demo.Services.CustomerService;
    import com.example.demo.Services.OrderEntityService;
    import com.example.demo.DTO.OrderDTO;

    import jakarta.servlet.http.HttpSession;

    import org.springframework.beans.factory.annotation.Autowired;
    import org.springframework.http.HttpStatus;
    import org.springframework.http.ResponseEntity;
    import org.springframework.web.bind.annotation.*;

    import java.time.LocalDateTime;
    import java.time.LocalDate;
    import java.time.LocalTime;
    import java.time.format.DateTimeFormatter;
    import java.util.ArrayList;
    import java.util.List;
    import java.util.Map;
    import java.util.stream.Collectors;

    @RestController
    @RequestMapping("/api/orders")
    public class OrderEntityController {

        @Autowired
        private OrderEntityService orderService;

        @Autowired
        private CustomerService customerService;

        @Autowired
        private CartService cartService;

        @PostMapping("/create-from-cart")
        public ResponseEntity<String> createOrderFromCart(@RequestBody Map<String, String> orderInfo, 
                                                        @RequestParam List<Long> selectedItems,
                                                        HttpSession session) {
            // 1. Lấy thông tin user từ session
            User user = (User) session.getAttribute("user");
            if (user == null) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body("Chưa đăng nhập.");
            }

            // 2. Validate thông tin đặt hàng
            String receiverName = orderInfo.get("receiverName");
            String phone = orderInfo.get("phone");
            String address = orderInfo.get("address");
            String paymentMethod = orderInfo.get("paymentMethod");

            if (receiverName == null || phone == null || address == null || paymentMethod == null) {
                return ResponseEntity.badRequest().body("Thiếu thông tin đặt hàng.");
            }

            // 3. Lấy customer từ user
            Customer customer = customerService.getCustomerByUserId(user.getUserID());
            if (customer == null) {
                return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("Không tìm thấy khách hàng.");
            }

            // 4. Lấy giỏ hàng từ customer
            Cart cart = cartService.getCartByCustomerId(customer.getCustomerID());
            if (cart == null || cart.getCartDetails().isEmpty()) {
                return ResponseEntity.badRequest().body("Giỏ hàng trống.");
            }

            // 5. Lọc chỉ những sản phẩm được chọn
            List<CartDetail> selectedCartDetails = cart.getCartDetails().stream()
                .filter(cd -> selectedItems.contains(cd.getCartDetailID()))
                .collect(Collectors.toList());

            if (selectedCartDetails.isEmpty()) {
                return ResponseEntity.badRequest().body("Không có sản phẩm nào được chọn.");
            }

            // 6. Tạo đơn hàng
            OrderEntity order = new OrderEntity();
            order.setCustomer(customer);
            order.setOrderDate(LocalDateTime.now());
            order.setOrderStatus("Đang xử lý");
            
            // Sử dụng địa chỉ từ thông tin user
            String shippingAddress = user.getFullname() + " - " + user.getEmail();
            order.setShippingAddress(shippingAddress);

            // 7. Tạo chi tiết đơn hàng
            List<OrderDetail> orderDetails = new ArrayList<>();
            for (CartDetail cd : selectedCartDetails) {
                OrderDetail od = new OrderDetail();
                od.setOrder(order);
                od.setProduct(cd.getProduct());
                od.setQuantity(cd.getQuantity().intValue());
                od.setUnitPrice(cd.getUnitPrice());
                od.setTotalPrice(cd.getTotalPrice());
                orderDetails.add(od);
            }
            order.setOrderDetails(orderDetails);

            // 8. Lưu đơn hàng
            try {
                orderService.saveOrder(order);
                
                // 9. Xóa sản phẩm đã đặt khỏi giỏ hàng
                cart.getCartDetails().removeAll(selectedCartDetails);
                cartService.saveCart(cart);
                
                return ResponseEntity.ok("Đặt hàng thành công.");
            } catch (Exception e) {
                return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                                   .body("Có lỗi xảy ra khi tạo đơn hàng: " + e.getMessage());
            }
        }

        @PostMapping("/create")
        public ResponseEntity<String> createOrder(@RequestBody Map<String, Object> orderData, HttpSession session) {
            try {
                // 1. Lấy thông tin user từ session
                User user = (User) session.getAttribute("user");
                if (user == null) {
                    return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body("Chưa đăng nhập.");
                }

                // 2. Lấy customer từ user
                Customer customer = customerService.getCustomerByUserId(user.getUserID());
                if (customer == null) {
                    return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("Không tìm thấy khách hàng.");
                }

                // 3. Lấy danh sách sản phẩm từ request
                @SuppressWarnings("unchecked")
                List<Integer> items = (List<Integer>) orderData.get("items");
                if (items == null || items.isEmpty()) {
                    return ResponseEntity.badRequest().body("Không có sản phẩm nào được chọn.");
                }

                // 4. Lấy giỏ hàng từ customer
                Cart cart = cartService.getCartByCustomerId(customer.getCustomerID());
                if (cart == null) {
                    return ResponseEntity.badRequest().body("Không tìm thấy giỏ hàng.");
                }

                // 5. Lọc các sản phẩm được chọn từ giỏ hàng
                List<CartDetail> selectedCartDetails = cart.getCartDetails().stream()
                    .filter(cd -> items.contains(cd.getCartDetailID().intValue()))
                    .collect(Collectors.toList());

                if (selectedCartDetails.isEmpty()) {
                    return ResponseEntity.badRequest().body("Không tìm thấy sản phẩm trong giỏ hàng.");
                }

                // 6. Tạo đơn hàng mới
                OrderEntity order = new OrderEntity();
                order.setCustomer(customer);
                order.setOrderDate(LocalDateTime.now());
                order.setOrderStatus("Đang xử lý");
                
                // Sử dụng địa chỉ từ thông tin user
                String shippingAddress = user.getFullname() + " - " + user.getEmail();
                order.setShippingAddress(shippingAddress);

                // 7. Tạo chi tiết đơn hàng và cập nhật số lượng trong kho
                List<OrderDetail> orderDetails = new ArrayList<>();
                for (CartDetail cd : selectedCartDetails) {
                    OrderDetail od = new OrderDetail();
                    od.setOrder(order);
                    od.setProduct(cd.getProduct());
                    od.setQuantity(cd.getQuantity().intValue());
                    od.setUnitPrice(cd.getUnitPrice());
                    od.setTotalPrice(cd.getTotalPrice());
                    orderDetails.add(od);
                }
                order.setOrderDetails(orderDetails);

                // 8. Lưu đơn hàng
                orderService.saveOrder(order);

                // 9. Xóa sản phẩm đã đặt khỏi giỏ hàng
                cart.getCartDetails().removeAll(selectedCartDetails);
                cartService.saveCart(cart);

                return ResponseEntity.ok("Đặt hàng thành công.");
            } catch (Exception e) {
                e.printStackTrace(); // In ra log để debug
                return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                                   .body("Có lỗi xảy ra khi tạo đơn hàng: " + e.getMessage());
            }
        }

        // Lấy toàn bộ đơn hàng
        @GetMapping
        public List<OrderDTO> getAllOrders() {
            List<OrderEntity> orders = orderService.getAllOrders();
            return orders.stream().map(OrderDTO::new).collect(java.util.stream.Collectors.toList());
        }

        // Tìm đơn hàng theo ID
        @GetMapping("/{id}")
        public OrderEntity getOrderById(@PathVariable Long id) {
            return orderService.findById(id);
        }

        // Tìm danh sách đơn hàng theo ID khách hàng
        @GetMapping("/customer/{customerId}")
        public List<OrderEntity> getOrdersByCustomerId(@PathVariable Long customerId) {
            return orderService.getOrdersByCustomerId(customerId);
        }

        // Xem chi tiết đơn hàng
        @GetMapping("/{id}/details")
        public OrderEntity getOrderWithDetails(@PathVariable Long id) {
            return orderService.getOrderWithDetails(id);
        }

        // Xóa đơn hàng
        @DeleteMapping("/{id}")
        public String deleteOrder(@PathVariable Long id) {
            boolean deleted = orderService.deleteOrder(id);
            if (deleted) {
                return "Xóa đơn hàng thành công.";
            } else {
                return "Không tìm thấy đơn hàng.";
            }
        }

        // Tìm danh sách đơn hàng theo ID khách hàng với thông tin chi tiết
        @GetMapping("/customer/{customerId}/details")
        public ResponseEntity<?> getDetailedOrdersByCustomerId(@PathVariable Long customerId) {
            try {
                // Kiểm tra xem customer có tồn tại không
                Customer customer = customerService.getCustomerById(customerId);
                if (customer == null) {
                    return ResponseEntity.status(HttpStatus.NOT_FOUND)
                            .body("Không tìm thấy khách hàng với ID: " + customerId);
                }

                // Lấy danh sách đơn hàng
                List<OrderEntity> orders = orderService.getOrdersByCustomerId(customerId);
                
                if (orders.isEmpty()) {
                    return ResponseEntity.ok()
                            .body("Khách hàng chưa có đơn hàng nào");
                }

                // Chuyển đổi danh sách đơn hàng thành format dễ đọc hơn
                List<Map<String, Object>> formattedOrders = orders.stream()
                    .map(order -> {
                        Map<String, Object> orderMap = new java.util.HashMap<>();
                        orderMap.put("orderId", order.getOrderID());
                        orderMap.put("orderDate", order.getOrderDate().format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss")));
                        orderMap.put("status", order.getOrderStatus());
                        orderMap.put("shippingAddress", order.getShippingAddress());
                        
                        // Tính tổng tiền từ chi tiết đơn hàng
                        double totalAmount = order.getOrderDetails().stream()
                            .mapToDouble(OrderDetail::getTotalPrice)
                            .sum();
                        orderMap.put("totalAmount", totalAmount);
                        
                        // Thêm chi tiết các sản phẩm trong đơn hàng
                        List<Map<String, Object>> orderDetails = order.getOrderDetails().stream()
                            .map(detail -> {
                                Map<String, Object> detailMap = new java.util.HashMap<>();
                                detailMap.put("productId", detail.getProduct().getProductID());
                                detailMap.put("productName", detail.getProduct().getProductName());
                                detailMap.put("quantity", detail.getQuantity());
                                detailMap.put("unitPrice", detail.getUnitPrice());
                                detailMap.put("totalPrice", detail.getTotalPrice());
                                return detailMap;
                            })
                            .collect(Collectors.toList());
                        orderMap.put("orderDetails", orderDetails);
                        
                        return orderMap;
                    })
                    .collect(Collectors.toList());

                return ResponseEntity.ok(formattedOrders);
            } catch (Exception e) {
                return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                        .body("Lỗi khi lấy danh sách đơn hàng: " + e.getMessage());
            }
        }

        // Lấy danh sách đơn hàng của người dùng đang đăng nhập
        @GetMapping("/my-orders")
        public ResponseEntity<?> getMyOrders(HttpSession session) {
            try {
                // Kiểm tra đăng nhập
                User user = (User) session.getAttribute("user");
                if (user == null) {
                    return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                            .body("Vui lòng đăng nhập để xem đơn hàng");
                }

                // Lấy thông tin customer từ user
                Customer customer = customerService.getCustomerByUserId(user.getUserID());
                if (customer == null) {
                    return ResponseEntity.status(HttpStatus.NOT_FOUND)
                            .body("Không tìm thấy thông tin khách hàng");
                }

                // Lấy danh sách đơn hàng
                List<OrderEntity> orders = orderService.getOrdersByCustomerId(customer.getCustomerID());
                
                if (orders.isEmpty()) {
                    return ResponseEntity.ok()
                            .body("Bạn chưa có đơn hàng nào");
                }

                // Chuyển đổi danh sách đơn hàng thành format dễ đọc hơn
                List<Map<String, Object>> formattedOrders = orders.stream()
                    .map(order -> {
                        Map<String, Object> orderMap = new java.util.HashMap<>();
                        orderMap.put("orderId", order.getOrderID());
                        orderMap.put("orderDate", order.getOrderDate().format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss")));
                        orderMap.put("status", order.getOrderStatus());
                        orderMap.put("shippingAddress", order.getShippingAddress());
                        
                        // Tính tổng tiền từ chi tiết đơn hàng
                        double totalAmount = order.getOrderDetails().stream()
                            .mapToDouble(OrderDetail::getTotalPrice)
                            .sum();
                        orderMap.put("totalAmount", totalAmount);
                        
                        // Thêm chi tiết các sản phẩm trong đơn hàng
                        List<Map<String, Object>> orderDetails = order.getOrderDetails().stream()
                            .map(detail -> {
                                Map<String, Object> detailMap = new java.util.HashMap<>();
                                detailMap.put("productId", detail.getProduct().getProductID());
                                detailMap.put("productName", detail.getProduct().getProductName());
                                detailMap.put("quantity", detail.getQuantity());
                                detailMap.put("unitPrice", detail.getUnitPrice());
                                detailMap.put("totalPrice", detail.getTotalPrice());
                                return detailMap;
                            })
                            .collect(Collectors.toList());
                        orderMap.put("orderDetails", orderDetails);
                        
                        return orderMap;
                    })
                    .collect(Collectors.toList());

                return ResponseEntity.ok(formattedOrders);
            } catch (Exception e) {
                return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                        .body("Lỗi khi lấy danh sách đơn hàng: " + e.getMessage());
            }
        }

        @GetMapping("/search")
        public List<OrderDTO> searchOrders(
                @RequestParam(value = "orderId", required = false) Long orderId,
                @RequestParam(value = "minAmount", required = false) Double minAmount,
                @RequestParam(value = "maxAmount", required = false) Double maxAmount,
                @RequestParam(value = "startDate", required = false) String startDateStr,
                @RequestParam(value = "endDate", required = false) String endDateStr,
                @RequestParam(value = "status", required = false) String status
        ) {
            List<OrderEntity> orders = orderService.getAllOrders();
            return orders.stream()
                    .filter(order -> orderId == null || order.getOrderID().equals(orderId))
                    .filter(order -> {
                        double total = order.getOrderDetails() != null ? order.getOrderDetails().stream().mapToDouble(OrderDetail::getTotalPrice).sum() : 0.0;
                        return (minAmount == null || total >= minAmount) && (maxAmount == null || total <= maxAmount);
                    })
                    .filter(order -> {
                        if (startDateStr == null && endDateStr == null) return true;
                        java.time.LocalDateTime orderDate = order.getOrderDate();
                        java.time.LocalDate start = startDateStr != null ? java.time.LocalDate.parse(startDateStr) : null;
                        java.time.LocalDate end = endDateStr != null ? java.time.LocalDate.parse(endDateStr) : null;
                        if (start != null && orderDate.toLocalDate().isBefore(start)) return false;
                        if (end != null && orderDate.toLocalDate().isAfter(end)) return false;
                        return true;
                    })
                    .filter(order -> status == null || status.isEmpty() || (order.getOrderStatus() != null && order.getOrderStatus().equalsIgnoreCase(status)))
                    .map(OrderDTO::new)
                    .collect(java.util.stream.Collectors.toList());
        }

        // API doanh thu trong ngày
        @GetMapping("/daily-revenue")
        public java.util.Map<String, Object> getDailyRevenue() {
            LocalDate today = LocalDate.now();
            List<OrderEntity> orders = orderService.getAllOrders().stream()
                .filter(o -> o.getOrderDate() != null && o.getOrderDate().toLocalDate().isEqual(today))
                .collect(Collectors.toList());
            double total = orders.stream()
                .flatMap(o -> o.getOrderDetails().stream())
                .mapToDouble(OrderDetail::getTotalPrice)
                .sum();
            // Doanh thu theo khung giờ (6h, 9h, 12h, 15h, 18h, 21h)
            String[] hours = {"06:00", "09:00", "12:00", "15:00", "18:00", "21:00"};
            java.util.Map<String, Double> revenueByHour = new java.util.LinkedHashMap<>();
            for (int i = 0; i < hours.length; i++) {
                int startHour = Integer.parseInt(hours[i].split(":")[0]);
                int endHour = (i + 1 < hours.length) ? Integer.parseInt(hours[i + 1].split(":")[0]) : 24;
                double sum = orders.stream()
                    .filter(o -> {
                        int h = o.getOrderDate().getHour();
                        return h >= startHour && h < endHour;
                    })
                    .flatMap(o -> o.getOrderDetails().stream())
                    .mapToDouble(OrderDetail::getTotalPrice)
                    .sum();
                revenueByHour.put(hours[i], sum);
            }
            java.util.Map<String, Object> result = new java.util.HashMap<>();
            result.put("total", total);
            result.put("revenueByHour", revenueByHour);
            return result;
        }

        // API doanh thu theo tháng
        @GetMapping("/monthly-revenue")
        public java.util.Map<String, Object> getMonthlyRevenue(@RequestParam(defaultValue = "2024") int year) {
            double[] revenueByMonth = new double[12];
            List<OrderEntity> orders = orderService.getAllOrders().stream()
                .filter(o -> o.getOrderDate() != null && o.getOrderDate().getYear() == year)
                .collect(Collectors.toList());
            for (OrderEntity o : orders) {
                int month = o.getOrderDate().getMonthValue() - 1;
                double sum = o.getOrderDetails().stream().mapToDouble(OrderDetail::getTotalPrice).sum();
                revenueByMonth[month] += sum;
            }
            java.util.Map<String, Object> result = new java.util.HashMap<>();
            result.put("year", year);
            result.put("revenueByMonth", revenueByMonth);
            return result;
        }
    }
