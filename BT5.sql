/* 
   TRUY VẤN LẤY DANH SÁCH ĐƠN HÀNG THẤT BẠI 
   Giải pháp: Sử dụng toán tử IN để tối ưu hiệu suất và code sạch
*/

SELECT 
    order_id, 
    customer_id, 
    order_status, 
    cancel_reason, 
    created_at
FROM Orders
WHERE cancel_reason IN (
    'KHACH_HUY', 
    'QUAN_DONG_CUA', 
    'KHONG_CO_TAI_XE', 
    'BOM_HANG'
)
ORDER BY created_at DESC;



-- Ví dụ xử lý bằng Javascript/Nodejs
function getOrdersByReasons(reasons) {
    -- Bẫy mảng rỗng: Chặn ngay lập tức
    if (!reasons || reasons.length === 0) {
        console.log("Mảng rỗng - Trả về kết quả rỗng không cần gọi DB");
        return []; 
    }

    -- Nếu có dữ liệu, thực hiện truy vấn
    const sql = `SELECT * FROM Orders WHERE cancel_reason IN (?)`;
    return db.query(sql, [reasons]);
}