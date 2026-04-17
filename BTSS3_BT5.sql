create database baitapss3_bt5;
use baitapss3_bt5;

-- code cua de bai:
create table cart_items (
    cart_item_id int auto_increment primary key,
    user_id int,
    product_id int,
    quantity int,
    adddate datetime default current_timestamp
);

-- code chuc nang theo yeu cau:
-- Them cart:
-- B1: Kiem tra xem vat pham co trong gio chua
select cart_item_id, quantity
from cart_items
where user_id = 36 and product_id = 100;

-- B2a: Neu co thi cap nhat so luong
update cart_items
set quantity = quantity + 1
where user_id = 36 and product_id = 100;

-- B2b: Chua co thi them moi
insert into cart_items (user_id, product_id, quantity)
values (36, 100, 1);

-- Xem cart:
select cart_item_id, product_id, quantity, adddate
from cart_items
where user_id = 36;

-- Cap nhat quantity:
update cart_items
set quantity = 5
where user_id = 36 and product_id = 100 and quantity >= 0;
-- Neu so luong am -> khong thoa dieu kien quantity >= 0, lenh khong thuc thi.

-- Xoa san pham:
delete from cart_items
where user_id = 36 and product_id = 100;