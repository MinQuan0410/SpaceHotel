// ======================== TEST DATA KHỞI TẠO =========================

// Tạo danh sách phòng mẫu (nếu chưa có trong localStorage)
if (!localStorage.getItem("rooms")) {
    const sampleRooms = [
        {
            id: 1,
            name: "Phòng Tiêu Chuẩn",
            type: "Standard",
            price: 700000,
            quantity: 5,
            capacity: "2 người lớn",
            size: "25 m²",
            desc: "Không gian tiện nghi, thoải mái với đầy đủ trang thiết bị cơ bản.",
            amenities: ["Wi-Fi tốc độ cao", "TV màn hình phẳng", "Điều hòa", "Phòng tắm riêng", "Bình nước nóng"],
            image: "images/standar.jpg"
        },
        {
            id: 2,
            name: "Phòng Deluxe",
            type: "Deluxe",
            price: 1200000,
            quantity: 3,
            capacity: "2 người lớn, 1 trẻ em",
            size: "35 m²",
            desc: "Phòng Deluxe mang đến không gian sang trọng với ban công hướng phố và nội thất hiện đại.",
            amenities: ["Smart TV 55''", "Máy pha cà phê", "Mini Bar", "Ban công riêng", "Bồn tắm cao cấp"],
            image: "images/deluxe.jpg"
        },
        {
            id: 3,
            name: "Phòng Suite VIP",
            type: "Suite",
            price: 2500000,
            quantity: 2,
            capacity: "4 người lớn",
            size: "50 m²",
            desc: "Phòng Suite mang phong cách hiện đại, sang trọng với tầm nhìn toàn cảnh thành phố.",
            amenities: ["Smart TV 65''", "Phòng khách riêng", "Phòng tắm jacuzzi", "Két an toàn", "Dịch vụ phòng 24/7"],
            image: "images/suite.jpg"
        }
    ];

    localStorage.setItem("rooms", JSON.stringify(sampleRooms));
    console.log("✅ Tạo dữ liệu mẫu cho rooms thành công!");
}

// Tạo danh sách đặt phòng mẫu (nếu chưa có)
if (!localStorage.getItem("bookings")) {
    const sampleBookings = [
        {
            name: "Nguyễn Văn A",
            phone: "0912345678",
            room: "Phòng Deluxe",
            inDate: "2025-10-22",
            outDate: "2025-10-25",
            total: "3.600.000₫",
            status: "Đang đặt"
        },
        {
            name: "Trần Thị B",
            phone: "0987654321",
            room: "Phòng Suite VIP",
            inDate: "2025-10-18",
            outDate: "2025-10-21",
            total: "7.500.000₫",
            status: "Đã nhận"
        }
    ];

    localStorage.setItem("bookings", JSON.stringify(sampleBookings));
    console.log("✅ Tạo dữ liệu mẫu cho bookings thành công!");
}

// Đồng bộ biến phòng còn trống (nếu cần)
if (!localStorage.getItem("availableRooms")) {
    const availableRooms = { "1": 5, "2": 3, "3": 2 };
    localStorage.setItem("availableRooms", JSON.stringify(availableRooms));
    console.log("✅ Tạo dữ liệu availableRooms thành công!");
}

console.log("🚀 Dữ liệu test đã sẵn sàng!");
