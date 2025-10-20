<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Chi tiết phòng - Space Hotel</title>

        <!-- Bootstrap 5 -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;600&display=swap" rel="stylesheet">

        <style>
            body {
                font-family: 'Roboto', sans-serif;
                background-color: #fdfdfd;
            }

            .navbar {
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            }

            .room-header img {
                width: 100%;
                height: 420px;
                object-fit: cover;
                border-radius: 10px;
            }

            .amenities i {
                color: #d4af37; /* vàng ánh kim */
            }

            .room-details {
                margin-top: 100px;
            }

            .price-tag {
                font-size: 1.5rem;
                color: #0d6efd;
                font-weight: 700;
            }

            footer {
                background-color: #0d6efd;
                color: white;
                padding: 20px 0;
                margin-top: 60px;
            }
        </style>
    </head>

    <body>
        <%
            // Lấy tham số id từ URL
            String id = request.getParameter("id");
if (id == null || id.isEmpty()) id = "1";

            // Tạo biến mặc định
            String roomName = "Phòng Tiêu Chuẩn";
            String image = "images/standar.jpg";
            String price = "700.000₫ / đêm";
            String capacity = "2 người lớn";
            String size = "25 m²";
            String description = "Không gian tiện nghi, thoải mái với đầy đủ trang thiết bị cơ bản.";
            String[] amenities = {
                "Wi-Fi tốc độ cao",
                "TV màn hình phẳng",
                "Điều hòa hai chiều",
                "Bình nước nóng lạnh",
                "Phòng tắm riêng",
                "Tủ quần áo"
            };

            // Dựa vào ID thay đổi nội dung
            if ("2".equals(id)) {
                roomName = "Phòng Deluxe";
                image = "images/deluxe.jpg";
                price = "1.200.000₫ / đêm";
                capacity = "2 người lớn, 1 trẻ em";
                size = "35 m²";
                description = "Phòng Deluxe mang đến không gian sang trọng, ban công hướng phố và nội thất hiện đại.";
                amenities = new String[]{
                    "Wi-Fi tốc độ cao",
                    "Smart TV 55''",
                    "Máy pha cà phê",
                    "Mini Bar",
                    "Ban công riêng",
                    "Bồn tắm cao cấp"
                };
            } else if ("3".equals(id)) {
                roomName = "Phòng Suite VIP";
                image = "images/suite.jpg";
                price = "2.500.000₫ / đêm";
                capacity = "4 người lớn";
                size = "50 m²";
                description = "Phòng Suite mang phong cách hiện đại, sang trọng với tầm nhìn toàn cảnh thành phố.";
                amenities = new String[]{
                    "Wi-Fi tốc độ cao",
                    "Smart TV 65''",
                    "Phòng khách riêng",
                    "Phòng tắm jacuzzi",
                    "Két an toàn",
                    "Dịch vụ phòng 24/7"
                };
            }
        %>


        <!-- ===== Navbar ===== -->
        <nav class="navbar navbar-expand-lg fixed-top bg-white shadow-sm">
            <div class="container">
                <a class="navbar-brand fw-bold d-flex align-items-center" href="#"
                   style="color: var(--primary-color); font-size: 1.8rem;">
                    <img src="images/Logo-Q.png" height="55" class="me-2" alt="Logo">
                    Space Hotel
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav align-items-center">
                        <li class="nav-item"><a class="nav-link" href="index.jsp">Trang chủ</a></li>
                        
                        <li class="nav-item"><a class="nav-link" href="history.jsp">Lịch sử đặt phòng</a></li>
                        <li class="nav-item"><a class="nav-link" href="index.jsp#contact">Liên hệ</a></li>
                        <a class="btn btn-primary px-3" href="manage-booking.jsp">Quản lý đặt phòng</a>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- ===== Nội dung chính ===== -->
        <section class="container room-details">
            <div class="row g-4">
                <!-- Ảnh và mô tả -->
                <div class="col-lg-7">
                    <div class="room-header mb-4">
                        <img src="<%= image%>" alt="<%= roomName%>">
                    </div>
                    <!-- Tiêu đề và dropdown chọn loại phòng -->
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h2 class="fw-bold text-primary mb-0"><%= roomName%></h2>

                        <select class="form-select w-auto border-primary fw-semibold text-primary"
                                style="min-width: 200px;"
                                onchange="window.location.href = 'room-details.jsp?id=' + this.value;">
                            <option value="1" <%= "1".equals(id) ? "selected" : ""%>>Phòng Tiêu Chuẩn</option>
                            <option value="2" <%= "2".equals(id) ? "selected" : ""%>>Phòng Deluxe</option>
                            <option value="3" <%= "3".equals(id) ? "selected" : ""%>>Phòng Suite VIP</option>
                        </select>
                    </div>

                    <p class="text-muted"><%= description%></p>
                    <p class="fw-semibold mb-1">
                        <i class="bi bi-people"></i> Phù hợp cho: <span class="text-primary"><%= capacity%></span>
                    </p>
                    <p class="fw-semibold mb-4">
                        <i class="bi bi-door-open"></i> Diện tích: <span class="text-primary"><%= size%></span>
                    </p>

                    <h5 class="fw-bold mb-3 text-primary">Tiện nghi bao gồm:</h5>
                    <div class="row row-cols-2 amenities text-muted">
                        <% for (String a : amenities) {%>
                        <div class="col mb-2"><i class="bi bi-check-circle"></i> <%= a%></div>
                        <% }%>
                    </div>
                </div>

                <!-- Cột giá và đặt phòng -->
                <div class="col-lg-5">
                    <div class="card shadow-sm p-4 sticky-top" style="top:100px;">
                        <h4 class="fw-bold text-primary mb-3">Thông tin đặt phòng</h4>
                        <p class="price-tag mb-3"><%= price%></p>
                        <p class="text-muted mb-3">
                            <i class="bi bi-door-closed"></i> Số phòng còn trống: 
                            <span id="availableRooms" class="fw-bold text-primary">--</span>
                        </p>


                        <form>
                            <div class="mb-3">
                                <label class="form-label">Ngày nhận phòng</label>
                                <input type="date" id="checkIn" class="form-control">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Ngày trả phòng</label>
                                <input type="date" id="checkOut" class="form-control">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Họ tên</label>
                                <input type="text" id="guestName" class="form-control" placeholder="Nhập tên của bạn">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Số điện thoại</label>
                                <input type="text" id="phone" class="form-control" placeholder="Nhập số điện thoại">
                            </div>
                            <p class="fw-semibold mt-3">Tổng tiền: <span id="totalPrice" class="text-primary fw-bold">0₫</span></p>
                            <button type="button" id="bookNow" class="btn btn-primary w-100">Đặt ngay</button>
                        </form>
                    </div>
                </div>
            </div>
        </section>
        <script>
    // ===================== THÔNG TIN TỪ JSP =====================
    const roomId = "<%= id %>";
    const roomName = "<%= roomName %>";
     const pricePerNight = parseInt("<%= price.replaceAll("[^0-9]", "") %>");

    // ===================== CÁC BIẾN HTML =====================
    const checkIn = document.getElementById("checkIn");
    const checkOut = document.getElementById("checkOut");
    const totalPrice = document.getElementById("totalPrice");
    const availableRoomsEl = document.getElementById("availableRooms");
    const bookButton = document.getElementById("bookNow");

    // ===================== DỮ LIỆU SỐ PHÒNG CÒN TRỐNG =====================
    let availableRoomsData = JSON.parse(localStorage.getItem("availableRooms")) || {
        "1": 5, // Phòng Tiêu chuẩn
        "2": 3, // Deluxe
        "3": 2  // Suite VIP
    };

    // Hiển thị số phòng còn lại
    availableRoomsEl.innerText = availableRoomsData[roomId];

    // Nếu hết phòng thì khóa nút đặt
    function updateBookingButton() {
        if (availableRoomsData[roomId] <= 0) {
            availableRoomsEl.innerText = "Hết phòng";
            bookButton.disabled = true;
            bookButton.innerText = "Hết phòng";
            bookButton.classList.add("btn-secondary");
            bookButton.classList.remove("btn-primary");
        }
    }
    updateBookingButton();

    // ===================== TÍNH TỔNG TIỀN =====================
    function calculateTotal() {
        if (checkIn.value && checkOut.value) {
            const inDate = new Date(checkIn.value);
            const outDate = new Date(checkOut.value);
            const days = (outDate - inDate) / (1000 * 60 * 60 * 24);

            if (days > 0) {
                totalPrice.innerText = (days * pricePerNight).toLocaleString('vi-VN') + "₫";
            } else {
                totalPrice.innerText = "0₫";
            }
        }
    }

    checkIn.addEventListener("change", calculateTotal);
    checkOut.addEventListener("change", calculateTotal);

    // ===================== XỬ LÝ ĐẶT PHÒNG =====================
    bookButton.addEventListener("click", function () {
        const name = document.getElementById("guestName").value.trim();
        const phone = document.getElementById("phone").value.trim();
        const inDate = checkIn.value;
        const outDate = checkOut.value;
        const total = totalPrice.innerText;

        if (!name || !phone || !inDate || !outDate) {
            alert("⚠️ Vui lòng nhập đầy đủ thông tin trước khi đặt phòng!");
            return;
        }

        if (availableRoomsData[roomId] <= 0) {
            alert("❌ Phòng này đã hết chỗ!");
            return;
        }

        // Lưu thông tin đặt phòng vào lịch sử
        const booking = { name, phone, room: roomName, inDate, outDate, total };
        const history = JSON.parse(localStorage.getItem("bookings")) || [];
        history.push(booking);
        localStorage.setItem("bookings", JSON.stringify(history));

        // Giảm số phòng còn trống đi 1
        availableRoomsData[roomId] -= 1;
        localStorage.setItem("availableRooms", JSON.stringify(availableRoomsData));
        availableRoomsEl.innerText = availableRoomsData[roomId];

        alert("✅ Đặt phòng thành công!\nBạn có thể xem lại trong 'Lịch sử đặt phòng'.");
        window.location.href = "history.jsp";
    });
</script>



        


        <!-- ===== Footer ===== -->
        <footer class="text-center mt-5">
            © 2025 Space Hotel | All rights reserved.
        </footer>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <!-- Bootstrap Icon -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    </body>
</html>
