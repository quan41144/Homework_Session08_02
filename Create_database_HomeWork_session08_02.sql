-- create database Homework_session08_02
create database Homework_session08_02;
-- create table
create table inventory(
	product_id serial primary key,
	product_name varchar(100),
	quantity int
);

-- insert into
insert into inventory (product_name, quantity) values
('Laptop Dell XPS 13', 15),
('Chuột không dây Logitech', 120),
('Bàn phím cơ Keychron', 45),
('Màn hình LG UltraGear 27"', 30),
('Tai nghe Sony WH-1000XM5', 25),
('Cáp HDMI 2.0 (2m)', 200),
('USB Kingston 64GB', 150),
('Ổ cứng SSD Samsung 1TB', 60),
('Webcam Logitech C920', 40),
('Loa Bluetooth JBL Flip 6', 35),
('Sạc dự phòng Anker 20000mAh', 80),
('Máy in Canon LBP2900', 10),
('Mực in Canon chính hãng', 50),
('Giá đỡ Laptop nhôm', 90),
('Bàn di chuột khổ lớn', 300);

select * from inventory;
-- Viết một Procedure có tên check_stock(p_id INT, p_qty INT)
-- Kiểm tra xem sản phẩm có đủ hàng không
-- Nếu quantity < p_qty, in ra thông báo lỗi bằng RAISE EXCEPTION ‘Không đủ hàng trong kho’
create or replace procedure check_stock(p_id int, p_qty int)
language plpgsql
as $$
declare
	v_current_stock int;
begin
	select quantity into v_current_stock
	from inventory
	where product_id = p_id;
	if v_current_stock is null then
		raise exception 'Sản phẩm có id: % không tồn tại!', p_id;
	end if;

	if v_current_stock >= p_qty then
		raise notice 'Sản phẩm có id: % có đủ hàng!', p_id;
	else
		raise exception 'Sản phẩm có id: % không đủ hàng!', p_id;
	end if;
end;
$$;
-- Gọi Procedure với các trường hợp:
-- Một sản phẩm có đủ hàng
call check_stock(2, 100);
-- Một sản phẩm không đủ hàng
call check_stock(11, 81);