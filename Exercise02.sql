CREATE DATABASE ss06;
USE ss06;

SELECT hotel_id,
       MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;

/*
📌 Vì sao lỗi?
🔹 GROUP BY đang làm gì?
GROUP BY hotel_id
👉 Database sẽ:
gom tất cả phòng theo từng khách sạn
mỗi nhóm chỉ còn 1 dòng kết quả
⚠️ Vấn đề nằm ở room_name
Trong 1 khách sạn có thể có:
hotel_id	room_name	price
1	Deluxe	2tr
1	Standard	1tr
1	VIP Suite	5tr
Khi GROUP BY:
GROUP BY hotel_id
👉 Database biết:
MIN(price_per_night)
= 1tr
Nhưng:
room_name
thì lấy phòng nào?
Deluxe?
Standard?
VIP Suite?
❌ Không xác định được.
*/