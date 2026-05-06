create database ss03_ex4;
use ss03_ex4;

/*
								|	Hard Delete					|	Soft Delete
	Giải phóng dung lượng		|	Tốt 						|	Không đáng kể
	Tốc độ truy vấn				|	Nhanh hơn vì ít dữ liệu 	| 	Phải lọc thêm
	Lưu lịch sử kiểm toán		|	Không phù hợp				| Rất phù hợp
    
    => Nên chọn giải pháp Soft Delete vì:
    - Giữ lại lịch sử giao dịch
    - Dữ liệu an toàn
    - Phù hợp yêu cầu kiểm toán
*/

-- Câu lệnh hoàn chỉnh
-- thêm cột cờ
alter table orders
add is_deleted BIT default 0;

-- đánh dấu các đơn bị hủy
update orders
set is_deleted = 1
where or_status = 'Canceled';

-- truy vấn dùng cho ứng dụng bán hàng
select *
from orders
where is_deleted = 0;

-- truy vấn dùng cho kế toán
select *
from orders
where or_status = 'Canceled';
