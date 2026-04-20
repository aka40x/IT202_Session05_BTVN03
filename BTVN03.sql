create database BTVN03Ses05;
use BTVN03Ses05;

/*
Input:
minTrustScore: Số nguyên 
currentLocation: Tọa độ quán 
Logic kiểm tra:
Bước 1: Nhận giá trị minTrustScore từ hệ thống.
Bước 2: Kiểm tra hợp lệ:
Nếu minTrustScore IS NULL OR minTrustScore < 0:
    Gán giá trị mặc định an toàn = 80
Nếu thì minTrustScore > 100:
    Gán = 100
Còn lại:
    Giữ nguyên giá trị
Bước 3: Gọi câu lệnh SQL với minTrustScore đã được validate.
Bước 4: Trả về danh sách tài xế:
status = 'AVAILABLE'
trust_score >= minTrustScore
Sắp xếp:
distance_km tăng dần 
Nếu bằng nhau → trust_score giảm dần
*/

select driverId, driverName, status, trustScore, distance_Km
from Drivers
where status = 'AVAILABLE' 
  and trustScore >= 80
order by 
  distance_Km asc, 
  trustScore desc;