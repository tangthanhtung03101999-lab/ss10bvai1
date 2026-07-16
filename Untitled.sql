DELIMITER //

CREATE TRIGGER AfterProductUpdate
AFTER UPDATE ON Products
FOR EACH ROW
BEGIN
    -- Chỉ ghi lại lịch sử nếu số lượng cũ khác số lượng mới
    IF OLD.quantity <> NEW.quantity THEN
        INSERT INTO InventoryChanges (product_id, old_quantity, new_quantity)
        VALUES (OLD.product_id, OLD.quantity, NEW.quantity);
    END IF;
END //

DELIMITER ;


