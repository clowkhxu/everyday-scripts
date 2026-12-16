<div align="center">

# everyday-scripts

**Bộ script `.bat` / `.cmd` và Python miễn phí giúp tự động hóa các thao tác lặp lại hằng ngày trên Windows.**

![Platform](https://shields.io)
![Batch](https://shields.io)
![Python](https://shields.io)
![License](https://shields.io)

[Tính năng](#-tính-năng) • [Cấu trúc thư mục](#-cấu-trúc-thư-mục) • [Cách dùng nhanh](#-cách-dùng-nhanh) • [Đóng góp](#-đóng-góp) • [Giấy phép](#-giấy-phép)

</div>

---

## Giới thiệu

`everyday-scripts` tập hợp các kịch bản nhỏ gọn, dễ đọc và không cần cài đặt rườm rà. Tải về, chọn đúng script bạn cần và bấm chạy để xử lý nhanh các việc vặt như đổi DNS, xóa bộ nhớ đệm mạng hoặc tự động hóa tác vụ với Python.

## ✨ Tính năng

- **Gọn nhẹ, dễ kiểm tra:** Mã nguồn thuần `.bat`, `.cmd` và `.py`, mở bằng Notepad hay VS Code là đọc được toàn bộ trước khi chạy.
- **Thân thiện với người mới:** Các script Windows ưu tiên thao tác bấm chạy trực tiếp, ít bước cấu hình.
- **Tách nhóm rõ ràng:** Chia riêng script dòng lệnh Windows và script Python để dễ tìm, dễ cập nhật.
- **Hoàn toàn miễn phí:** Tự do sử dụng, chỉnh sửa theo nhu cầu cá nhân hoặc chia sẻ lại.

## 📁 Cấu trúc thư mục

```text
everyday-scripts/
├── batch/
│   ├── dns-cloudflare.cmd    # Đổi DNS sang Cloudflare (1.1.1.1 / 1.0.0.1)
│   ├── dns-google.cmd        # Đổi DNS sang Google (8.8.8.8 / 8.8.4.4)
│   └── flush-dns.cmd         # Xóa bộ nhớ đệm DNS trên Windows
├── python/
│   └── ...                   # Các script tự động hóa bằng Python
├── LICENSE
└── README.md
```

> Tên file trong mục trên là bố cục gợi ý — bạn chỉ cần sửa lại cho khớp với các script thực tế trong repo.

## 🚀 Cách dùng nhanh

### 1. Tải dự án về máy

- **Cách đơn giản:** Bấm nút **Code** → **Download ZIP** ở đầu trang GitHub rồi giải nén.
- **Dùng Git:**

```bash
git clone https://github.com<ten-tai-khoan>/everyday-scripts.git
cd everyday-scripts
```

### 2. Chạy script `.bat` / `.cmd`

1. Mở thư mục `batch/`.
2. Nhấp chuột phải vào file cần chạy và chọn **Run as administrator** nếu script có thay đổi thiết lập mạng hoặc hệ thống.
3. Làm theo thông báo trên cửa sổ dòng lệnh.

### 3. Chạy script Python (`.py`)

Đảm bảo máy đã cài Python 3, sau đó mở Terminal / Command Prompt tại thư mục dự án và chạy:

```bash
python python/<ten-script>.py
```

## 🔒 Lưu ý an toàn

- Luôn mở xem nội dung script trước khi chạy bằng quyền **Administrator**.
- Sao lưu thiết lập hoặc dữ liệu quan trọng trước khi dùng các script dọn dẹp hay chỉnh sửa hệ thống.

## 🤝 Đóng góp

Mọi ý tưởng thêm script mới, sửa lỗi hoặc tối ưu cách chạy đều được hoan nghênh:

1. Fork repo này.
2. Tạo nhánh mới (`git checkout -b feat/ten-script`).
3. Commit thay đổi (`git commit -m "Add ten-script"`).
4. Đẩy nhánh lên GitHub và mở **Pull Request**.

## 📄 Giấy phép

Phát hành theo giấy phép [MIT](LICENSE).
