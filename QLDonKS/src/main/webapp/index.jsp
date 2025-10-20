<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Hotel Booking - Trang Chủ</title>

        <!-- Bootstrap 5 -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

        <!-- Google Font -->
        <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;600&display=swap" rel="stylesheet">

        <!-- Custom CSS -->
        <style>
            body {
                font-family: 'Roboto', sans-serif;
                background-color: #fdfdfd;
            }

            /* Header */
            .navbar {
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            }

            /* Hero Section */
            .hero {
                background: url('images/Hotel.jpg') center/cover no-repeat;
                color: white;
                padding: 120px 0;
                text-align: center;
                position: relative;
            }
            .hero::after {
                content: "";
                position: absolute;
                top:0;
                left:0;
                width:100%;
                height:100%;
                background-color: rgba(0,0,0,0.45);
            }
            .hero .content {
                position: relative;
                z-index: 2;
            }

            /* Card phòng */
            .room-card img {
                width: 100%;
                height: 220px;
                object-fit: cover; /* 👈 hình sẽ tự co/cắt đẹp dù kích thước khác nhau */
                border-radius: 8px 8px 0 0;
            }
            .room-card {
                border: none;
                transition: transform 0.2s ease-in-out;
            }
            .room-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            }

            /* Contact section */
            .contact-section {
                background-color: #f8f9fa;
                padding: 60px 0;
            }
            .contact-section iframe {
                width: 100%;
                height: 400px;
                border: 0;
                border-radius: 8px;
            }

            /* Footer */
            footer {
                background-color: #212529;
                color: #ccc;
                padding: 20px 0;
            }
            footer a {
                color: #f8f9fa;
                text-decoration: none;
            }
            html {
                scroll-behavior: smooth;
            }
        </style>
    </head>

    <body>

        <!-- ===== Header / Navbar ===== -->
        <!-- ===== Navbar sang trọng ===== -->
        <nav class="navbar navbar-expand-lg fixed-top shadow-sm bg-white">
            <div class="container">
                <!-- Logo hoặc tên khách sạn -->
                <a class="navbar-brand fw-bold d-flex align-items-center" href="#"
                   style="color: var(--primary-color); font-size: 1.8rem;">
                    <img src="images/Logo-Q.png" height="55" class="me-2" alt="Logo">
                    Space Hotel
                </a>


                <!-- Nút thu gọn khi màn hình nhỏ -->
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <!-- Menu -->
                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav align-items-center">
                        <li class="nav-item"><a class="nav-link active" href="#">Trang chủ</a></li>
                        <li class="nav-item"><a class="nav-link" href="room-details.jsp">Phòng</a></li>
                        <li class="nav-item"><a class="nav-link" href="history.jsp">Lịch sử đặt phòng</a></li>
                        <li class="nav-item"><a class="nav-link" href="#contact">Liên hệ</a></li>
                        <li class="nav-item ms-3">
                             <a class="btn btn-primary px-3" href="manage-booking.jsp">Quản lý đặt phòng</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- ===== Hero / Banner ===== -->
        <section class="hero">
            <div class="content container">
                <h1 class="display-5 fw-bold">Trải nghiệm kỳ nghỉ đẳng cấp giữa không gian thanh bình</h1>
                <p class="lead">Thư giãn tuyệt đối, tận hưởng dịch vụ chuẩn 5 sao cùng Space Hotel</p>


                <form class="row g-2 justify-content-center mt-4 bg-light p-3 rounded shadow-sm" style="max-width: 700px; margin:auto;">
                    <div class="col-md-4">
                        <input type="date" class="form-control" placeholder="Ngày nhận phòng">
                    </div>
                    <div class="col-md-4">
                        <input type="date" class="form-control" placeholder="Ngày trả phòng">
                    </div>
                    <div class="col-md-3">
                        <select class="form-select">
                            <option selected>Loại phòng</option>
                            <option>Phòng đơn</option>
                            <option>Phòng đôi</option>
                            <option>VIP</option>
                        </select>
                    </div>
                    <div class="col-md-1 d-grid">
                        <button class="btn btn-primary">Tìm</button>
                    </div>
                </form>
            </div>
        </section>

        <!-- ===== Danh sách phòng nổi bật ===== -->
        <section class="container my-5">
            <h2 class="text-center mb-4 fw-bold text-primary">Phòng nổi bật</h2>

            <div class="row g-4">
                <!-- Phòng 1 -->
                <div class="col-md-4">
                    <div class="card room-card">
                        <img src="images/standar.jpg" alt="Phòng standard" class="img-fluid">
                        <div class="card-body">
                            <h5 class="card-title">Phòng Đơn Tiêu Chuẩn</h5>
                            <p class="card-text">Giá: <b>700.000 VND / đêm</b></p>
                            <a href="room-details.jsp?id=1" class="btn btn-outline-primary w-100">Xem chi tiết</a>

                        </div>
                    </div>
                </div>

                <!-- Phòng 2 -->
                <div class="col-md-4">
                    <div class="card room-card">
                        <img src="images/deluxe.jpg" alt="Phòng deluxe" class="img-fluid">
                        <div class="card-body">
                            <h5 class="card-title">Phòng Đôi Cao Cấp</h5>
                            <p class="card-text">Giá: <b>1.200.000 VND / đêm</b></p>
                            <a href="room-details.jsp?id=2" class="btn btn-outline-primary w-100">Xem chi tiết</a>

                        </div>
                    </div>
                </div>

                <!-- Phòng 3 -->
                <div class="col-md-4">
                    <div class="card room-card">
                        <img src="images/suite.jpg" alt="Phòng suite" class="img-fluid">
                        <div class="card-body">
                            <h5 class="card-title">Phòng Vip Cao Cấp</h5>
                            <p class="card-text">Giá: <b>2.500.000 VND / đêm</b></p>
                            <a href="room-details.jsp?id=3" class="btn btn-outline-primary w-100">Xem chi tiết</a>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- ===== Giới thiệu & dịch vụ ===== -->
        <section class="container my-5 text-center">
            <h2 class="fw-bold mb-5" style="color: var(--primary-color);">
                Dịch vụ & Tiện nghi của chúng tôi
            </h2>

            <div class="row g-4">
                <!-- WiFi -->
                <div class="col-md-3">
                    <div class="service-card p-4 rounded shadow-sm">
                        <i class="bi bi-wifi fs-1" style="color: var(--accent-color);"></i>
                        <h5 class="mt-3 fw-semibold">Wi-Fi miễn phí</h5>
                        <p class="text-muted small mb-0">
                            Kết nối tốc độ cao phủ sóng toàn khu vực khách sạn.
                        </p>
                    </div>
                </div>

                <!-- Nhà hàng -->
                <div class="col-md-3">
                    <div class="service-card p-4 rounded shadow-sm">
                        <i class="bi bi-cup-hot fs-1" style="color: var(--accent-color);"></i>
                        <h5 class="mt-3 fw-semibold">Nhà hàng cao cấp</h5>
                        <p class="text-muted small mb-0">
                            Ẩm thực đa dạng từ Á đến Âu, được phục vụ tinh tế.
                        </p>
                    </div>
                </div>

                <!-- Bãi đỗ xe -->
                <div class="col-md-3">
                    <div class="service-card p-4 rounded shadow-sm">
                        <i class="bi bi-car-front fs-1" style="color: var(--accent-color);"></i>
                        <h5 class="mt-3 fw-semibold">Bãi đỗ xe riêng</h5>
                        <p class="text-muted small mb-0">
                            Hệ thống đỗ xe an toàn, rộng rãi, 24/7 bảo vệ.
                        </p>
                    </div>
                </div>

                <!-- Hồ bơi -->
                <div class="col-md-3">
                    <div class="service-card p-4 rounded shadow-sm">
                        <i class="bi bi-water fs-1" style="color: var(--accent-color);"></i>
                        <h5 class="mt-3 fw-semibold">Hồ bơi ngoài trời</h5>
                        <p class="text-muted small mb-0">
                            Thư giãn trong làn nước trong xanh với view thành phố.
                        </p>
                    </div>
                </div>
            </div>
        </section>


        <!-- ===== Contact Section ===== -->
        <section id="contact" class="contact-section">
            <div class="container">
                <h2 class="text-center fw-bold text-primary mb-4">Liên hệ với chúng tôi</h2>
                <div class="row g-4">
                    <!-- Form liên hệ -->
                    <div class="col-md-6">
                        <form class="bg-white p-4 shadow-sm rounded">
                            <div class="mb-3">
                                <label class="form-label">Họ tên</label>
                                <input type="text" class="form-control" placeholder="Nhập họ tên của bạn">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Email</label>
                                <input type="email" class="form-control" placeholder="you@example.com">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Nội dung</label>
                                <textarea class="form-control" rows="4" placeholder="Lời nhắn của bạn..."></textarea>
                            </div>
                            <button class="btn btn-primary w-100">Gửi liên hệ</button>
                        </form>
                    </div>

                    <!-- Bản đồ Google -->
                    <div class="col-md-6">
                        <iframe 
                            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3919.2805862229754!2d106.68218177586372!3d10.79084098936141!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x31752f379177a223%3A0x9edc12a1ffbf1a6b!2zMTIzIE5ndXnhu4VuIFbEg24gQ8O5LCBRdeG6rW4gMywgSOG7kyBDaMOtbmggTWluaCwgVMOibiBI4buTIE3hu5lp!5e0!3m2!1svi!2s!4v1697468315612!5m2!1svi!2s" 
                            allowfullscreen="" loading="lazy">
                        </iframe>
                    </div>
                </div>
            </div>
        </section>

        <!-- ===== Footer ===== -->
        <footer class="text-center">
            <p class="mb-0">© 2025 HotelBooking | Thiết kế giao diện bởi Quân</p>
        </footer>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
