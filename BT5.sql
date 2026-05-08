SELECT 
    u.full_name AS Tên_Khách_Hàng,              
    CASE
        WHEN COALESCE(u.total_orders, 0) > 500 THEN 'Kim Cương'
        WHEN COALESCE(u.total_orders, 0) >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang    
FROM users u
WHERE u.is_active = true                                    
ORDER BY u.total_orders DESC, u.full_name ASC;           
