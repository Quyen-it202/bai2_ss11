create database bai2_ss11;
use bai2_ss11;


CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200);


DELIMITER //
create procedure AddInventory (in p_item_id int, in p_quantity int)
begin
	update Inventory
    set stock_quantity = stock_quantity + p_quantity
    where item_id = p_item_id;
end //
DELIMITER ;

drop procedure AddInventory;

call AddInventory(10, -200);
-- khi nhập số lượng âm vào thì số lượng ban đầu cộng với số âm -> thì sẽ thành số lượng ban đầu trừ đi sô lượng thêm. Vậy nên gây ra hiện tượng mất hàng trong kho.

-- Sửa chữa mã nguồn

DELIMITER //
create procedure AddInventory (in p_item_id int, in p_quantity int)
begin
	if(p_quantity) > 0
			then
				update Inventory
				set stock_quantity = stock_quantity + p_quantity
				where item_id = p_item_id;
		else select 'Lỗi số lượng vật tư phải lớn hơn 0' error_mes;
        end if;
end //
DELIMITER ;

call AddInventory(10, -200);
select * from Inventory;