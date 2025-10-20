<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lịch sử đặt phòng - Space Hotel</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Roboto', sans-serif;
        }

        .navbar {
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        h2 {
            color: #0d6efd;
        }

        .table {
            border-radius: 10px;
            overflow: hidden;
        }

        thead th {
            background-color: #0d6efd;
            color: #fff;
        }

        tbody tr:hover {
            background-color: #e8f0ff;
            transition: 0.3s;
        }

        .empty-history {
            text-align: center;
            padding: 50px 0;
            color: #777;
            font-size: 1.1rem;
        }

        footer {
            background-color: #0d6efd;
            color: white;
            padding: 20px 0;
            margin-top: 60px;
        }

        .btn-clear {
            background-color: #d4af37;
            color: white;
            border: none;
        }

        .btn-clear:hover {
            background-color: #b99324;
        }
    </style>
</head>

<body>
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
                    <li class="nav-item"><a class="nav-link" href="room-details.jsp?id=1">Phòng</a></li>
                    <li class="nav-item"><a class="nav-link" href="index.jsp#contact">Liên hệ</a></li>
                    <a class="btn btn-primary px-3" href="manage-booking.jsp">Quản lý đặt phòng</a>
                </ul>
            </div>
        </div>
    </nav>

    <!-- ===== Nội dung chính ===== -->
    <div class="container" style="margin-top:130px;">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold"><i class="bi bi-clock-history me-2"></i>Lịch sử đặt phòng</h2>
            <button id="clearHistory" class="btn btn-clear">
                <i class="bi bi-trash3"></i> Xóa toàn bộ lịch sử
            </button>
        </div>

        <div id="historyContainer" class="table-responsive shadow-sm bg-white p-3 rounded">
            <!-- JS sẽ chèn nội dung ở đây -->
        </div>
    </div>

    <!-- ===== Footer ===== -->
    <footer class="text-center mt-5">
        © 2025 Space Hotel | Thiết kế bởi Quân
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- ===== Xử lý hiển thị lịch sử ===== -->
    <script>
        const history = JSON.parse(localStorage.getItem("bookings")) || [];
        const container = document.getElementById("historyContainer");

        if (history.length === 0) {
            container.innerHTML = `
                <div class="empty-history">
                    <i class="bi bi-journal-x fs-1 text-secondary"></i>
                    <p class="mt-3">Bạn chưa có đặt phòng nào.</p>
                </div>
            `;
        } else {
            let html = `
                <table class="table table-hover align-middle">
                    <thead>
                        <tr>
                            <th><i class="bi bi-person-fill"></i> Họ tên</th>
                            <th><i class="bi bi-phone"></i> Số điện thoại</th>
                            <th><i class="bi bi-door-open"></i> Phòng</th>
                            <th><i class="bi bi-calendar-event"></i> Nhận phòng</th>
                            <th><i class="bi bi-calendar-x"></i> Trả phòng</th>
                            <th><i class="bi bi-cash-coin"></i> Tổng tiền</th>
                        </tr>
                    </thead>
                    <tbody>`;
            
            history.forEach(b => {
                html += `
                    <tr>
                        <td>${b.name}</td>
                        <td>${b.phone}</td>
                        <td>${b.room}</td>
                        <td>${b.inDate}</td>
                        <td>${b.outDate}</td>
                        <td class="text-primary fw-bold">${b.total}</td>
                    </tr>
                `;
            });

            html += `</tbody></table>`;
            container.innerHTML = html;
        }

        // ===== Xóa toàn bộ lịch sử =====
        document.getElementById("clearHistory").addEventListener("click", () => {
            if (confirm("Bạn có chắc muốn xóa toàn bộ lịch sử đặt phòng không?")) {
                localStorage.removeItem("bookings");
                location.reload();
            }
        });
    </script>
</body>
</html>
