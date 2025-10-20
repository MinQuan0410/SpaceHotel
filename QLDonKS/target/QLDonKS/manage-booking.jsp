<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý đặt & phòng - Space Hotel</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

        <style>
            body {
                background-color: #f8f9fa;
                font-family: 'Roboto', sans-serif;
            }
            .navbar {
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            }
            table td, table th {
                vertical-align: middle;
            }
            .status-select {
                min-width: 150px;
            }
            .section-divider {
                margin: 60px 0 30px;
                border-bottom: 3px solid #0d6efd;
                padding-bottom: 5px;
            }
        </style>
    </head>
    <body>

        <!-- ===== Navbar ===== -->
        <nav class="navbar navbar-expand-lg bg-white fixed-top shadow-sm">
            <div class="container">
                <a class="navbar-brand fw-bold d-flex align-items-center" href="index.jsp" style="color: #0d6efd; font-size: 1.8rem;">
                    <img src="images/Logo-Q.png" height="55" class="me-2" alt="Logo">
                    Space Hotel Admin
                </a>
            </div>
        </nav>

        <div class="container" style="margin-top:110px;">
            <h2 class="fw-bold text-primary">🛏️ Quản lý đặt phòng</h2>

            <!-- Bộ lọc và tìm kiếm -->
            <div class="row mb-4 mt-3">
                <div class="col-md-4">
                    <input type="text" id="searchBox" class="form-control" placeholder="🔍 Tìm theo tên hoặc SĐT khách hàng...">
                </div>
                <div class="col-md-3">
                    <select id="statusFilter" class="form-select">
                        <option value="">Tất cả trạng thái</option>
                        <option>Đang đặt</option>
                        <option>Đã nhận</option>
                        <option>Đã trả</option>
                        <option>Đã hủy</option>
                    </select>
                </div>
                <div class="col-md-2">
                    <button class="btn btn-secondary w-100" id="clearFilter">Xóa lọc</button>
                </div>
            </div>

            <div class="table-responsive">
                <table class="table table-bordered align-middle text-center shadow-sm bg-white">
                    <thead class="table-primary">
                        <tr>
                            <th>#</th>
                            <th>Họ tên</th>
                            <th>SĐT</th>
                            <th>Phòng</th>
                            <th>Ngày nhận</th>
                            <th>Ngày trả</th>
                            <th>Tổng tiền</th>
                            <th>Trạng thái</th>
                        </tr>
                    </thead>
                    <tbody id="bookingTable">
                        <tr><td colspan="8" class="text-muted">Chưa có dữ liệu đặt phòng</td></tr>
                    </tbody>
                </table>
            </div>

            <!-- ===== QUẢN LÝ PHÒNG ===== -->
            <div class="section-divider mt-5">
                <h2 class="fw-bold text-success mb-3">🏨 Quản lý danh sách phòng</h2>
            </div>

            <!-- Form thêm phòng -->
            <form id="roomForm" class="bg-white shadow-sm p-4 rounded mb-4">
                <h5 class="fw-bold mb-3 text-primary">Thêm / Cập nhật phòng</h5>
                <div class="row g-3">
                    <input type="hidden" id="editIndex">
                    <div class="col-md-4">
                        <label class="form-label">Tên phòng</label>
                        <input type="text" id="roomName" class="form-control" required>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Giá / đêm (VNĐ)</label>
                        <input type="number" id="roomPrice" class="form-control" required>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Loại phòng</label>
                        <select id="roomType" class="form-select">
                            <option>Tiêu chuẩn</option>
                            <option>Deluxe</option>
                            <option>Suite VIP</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label">Số lượng</label>
                        <input type="number" id="roomQuantity" class="form-control" min="1" required>
                    </div>
                    <div class="col-md-12">
                        <label class="form-label">Mô tả</label>
                        <input type="text" id="roomDesc" class="form-control">
                    </div>
                    <div class="col-md-12">
                        <label class="form-label">Link hình ảnh</label>
                        <input type="text" id="roomImage" class="form-control" placeholder="VD: images/deluxe.jpg">
                    </div>
                    <div class="col-md-12 mt-3 text-end">
                        <button type="submit" class="btn btn-success me-2">💾 Lưu phòng</button>
                        <button type="reset" class="btn btn-outline-secondary" id="cancelEdit">Hủy</button>
                    </div>
                </div>
            </form>

            <!-- Danh sách phòng -->
            <table class="table table-bordered align-middle text-center bg-white shadow-sm">
                <thead class="table-success">
                    <tr>
                        <th>#</th>
                        <th>Tên phòng</th>
                        <th>Giá / đêm</th>
                        <th>Loại</th>
                        <th>Số lượng</th>
                        <th>Mô tả</th>
                        <th>Hình ảnh</th>
                        <th>Hành động</th>
                    </tr>
                </thead>
                <tbody id="roomTable"></tbody>
            </table>
        </div>

        <footer class="text-center mt-5 p-3 bg-primary text-white">
            © 2025 Space Hotel | Trang quản trị
        </footer>

        <script>
            // ===== QUẢN LÝ ĐẶT PHÒNG =====
            let bookings = JSON.parse(localStorage.getItem("bookings")) || [];
            bookings = bookings.map(b => ({...b, status: b.status || "Đang đặt"}));
            const bookingTable = document.getElementById("bookingTable");

            function renderBookings() {
                if (bookings.length === 0) {
                    bookingTable.innerHTML = '<tr><td colspan="8" class="text-muted">Chưa có dữ liệu đặt phòng</td></tr>';
                    return;
                }
                bookingTable.innerHTML = bookings.map((b, i) => `
                    <tr>
                        <td>${i+1}</td><td>${b.name}</td><td>${b.phone}</td><td>${b.room}</td>
                        <td>${b.inDate}</td><td>${b.outDate}</td><td>${b.total}</td>
                        <td>
                            <select id="statusFilter" class="form-select"> <option value="">Tất cả trạng thái</option> <option>Đang đặt</option> <option>Đã nhận</option> <option>Đã trả</option> <option>Đã hủy</option> </select>
                        </td>
                    </tr>
                `).join("");
                document.querySelectorAll(".status-select").forEach(sel => {
                    sel.addEventListener("change", e => {
                        bookings[e.target.dataset.index].status = e.target.value;
                        localStorage.setItem("bookings", JSON.stringify(bookings));
                    });
                });
            }
            renderBookings();

            // ===== QUẢN LÝ PHÒNG =====
            let rooms = JSON.parse(localStorage.getItem("rooms")) || [];
            const roomTable = document.getElementById("roomTable");
            const roomForm = document.getElementById("roomForm");
            const editIndex = document.getElementById("editIndex");

            function renderRooms() {
                if (rooms.length === 0) {
                    roomTable.innerHTML = '<tr><td colspan="8" class="text-muted">Chưa có phòng nào</td></tr>';
                    return;
                }
                roomTable.innerHTML = rooms.map((r, i) => `
                    <tr>
                        <td>${i+1}</td>
                        <td>${r.name}</td>
                        <td>${Number(r.price).toLocaleString('vi-VN')}₫</td>
                        <td>${r.type}</td>
                        <td>${r.quantity}</td>
                        <td>${r.desc}</td>
                        <td><img src="${r.image}" width="80" height="60" class="rounded"></td>
                        <td>
                            <button class="btn btn-sm btn-warning me-2" onclick="editRoom(${i})">Sửa</button>
                            <button class="btn btn-sm btn-danger" onclick="deleteRoom(${i})">Xóa</button>
                        </td>
                    </tr>
                `).join("");
            }

            function editRoom(i) {
                const r = rooms[i];
                editIndex.value = i;
                roomForm.roomName.value = r.name;
                roomForm.roomPrice.value = r.price;
                roomForm.roomType.value = r.type;
                roomForm.roomQuantity.value = r.quantity;
                roomForm.roomDesc.value = r.desc;
                roomForm.roomImage.value = r.image;
            }

            function deleteRoom(i) {
                if (confirm("Bạn có chắc muốn xóa phòng này không?")) {
                    rooms.splice(i, 1);
                    localStorage.setItem("rooms", JSON.stringify(rooms));
                    renderRooms();
                }
            }

            roomForm.addEventListener("submit", e => {
                e.preventDefault();
                const data = {
                    name: roomForm.roomName.value.trim(),
                    price: roomForm.roomPrice.value,
                    type: roomForm.roomType.value,
                    quantity: roomForm.roomQuantity.value,
                    desc: roomForm.roomDesc.value,
                    image: roomForm.roomImage.value
                };

                if (editIndex.value) {
                    rooms[editIndex.value] = data;
                    editIndex.value = "";
                } else {
                    rooms.push(data);
                }

                localStorage.setItem("rooms", JSON.stringify(rooms));
                roomForm.reset();
                renderRooms();
            });

            document.getElementById("cancelEdit").addEventListener("click", () => {
                editIndex.value = "";
                roomForm.reset();
            });

            renderRooms();
        </script>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
