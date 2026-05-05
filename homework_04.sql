SELECT order_id, status, reason, created_at
FROM Orders
WHERE reason = 'KHACH_HUY'
   OR reason = 'QUAN_DONG_CUA'
   OR reason = 'KHONG_CO_TAI_XE'
   OR reason = 'BOM_HANG';

-- Nếu hệ thống gửi xuống một mảng rỗng [], câu lệnh SQL sẽ trở thành WHERE reason IN (). Đây là một lỗi Syntax Error (lỗi cú pháp) nghiêm trọng vì trong ngoặc đơn bắt buộc phải có ít nhất một giá trị.
SELECT order_id, customer_name, status, reason, created_at
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG')
ORDER BY created_at DESC;

-- Cách chặn ở tầng Backend (if/else):
-- Trước khi thực hiện truy vấn, bạn cần kiểm tra độ dài của mảng:
-- Nếu mảng rỗng:
-- Trả về kết quả rỗng ngay lập tức (vì không có nguyên nhân nào thì cũng không có đơn hàng nào thỏa mãn).
-- KHÔNG gọi vào cơ sở dữ liệu để tiết kiệm tài nguyên và tránh lỗi.
-- Nếu mảng có dữ liệu: Tiến hành truyền mảng vào câu lệnh SQL.

-- So sánh hai cách:
-- 1. Mức độ code sạch (Clean Code)
-- Dùng = và OR: Code bị "rác" vì lặp lại tên cột và toán tử nhiều lần (ví dụ: reason = ... OR reason = ...). Điều này làm câu lệnh dài dòng và khó theo dõi luồng logic chính.
-- Dùng IN (...): Code cực kỳ tối giản và chuyên nghiệp. Nó nhóm tất cả các giá trị vào một chỗ, giúp câu lệnh SQL trông gọn gàng và dễ đọc như một câu nói thông thường.
-- 2. Khả năng mở rộng (Lọc 20 nguyên nhân)
-- Dùng = và OR: Cực kỳ vất val khi phải copy-paste và sửa đổi 20 lần tên cột. Chỉ cần thiếu một dấu ngoặc đơn khi kết hợp với điều kiện khác là sẽ gây ra lỗi logic nghiêm trọng, khiến dữ liệu trả về sai hoàn toàn.
-- Dùng IN (...): Việc mở rộng rất dễ dàng, bạn chỉ cần phẩy và thêm giá trị mới vào trong ngoặc. Cấu trúc câu lệnh không bị phình to hay phức tạp thêm, giúp việc bảo trì mã nguồn trở nên đơn giản.
-- 3. Hiệu năng biên dịch (SQL Engine)
-- Dùng = và OR: Hiệu năng thấp hơn vì SQL Engine phải phân tích và kiểm tra từng biểu thức logic một cách riêng rẽ.
-- Dùng IN (...): Hiệu năng cao hơn. SQL Engine có các thuật toán tối ưu hóa riêng cho toán tử IN (như dùng danh sách băm hoặc sắp xếp giá trị) để tìm kiếm dữ liệu nhanh chóng hơn so với việc duyệt qua một chuỗi OR dài.