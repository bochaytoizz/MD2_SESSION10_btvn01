USE Session10_DB;
INSERT INTO Products
VALUES(1,'ÁO THUN',20);
DELIMITER //

CREATE TRIGGER AfterProductUpdate
AFTER UPDATE ON Products
FOR EACH ROW
BEGIN 
    -- chỉ ghi log khi số lượng thay đổi 
    IF OLD.quantity <> NEW.quantity THEN

        INSERT INTO InventoryChanges
        (
            oldQuantity,
            newQuantity,
            changeDate,
            product_id
        )
        VALUES
        (
            OLD.quantity,     -- số lượng trước update
            NEW.quantity,     -- số lượng sau update
            NOW(),            -- thời điểm thay đổi
            OLD.product_id    -- sản phẩm bị thay đổi
        );

    END IF;
END//

DELIMITER ;
UPDATE Products
SET quantity = quantity + 10
WHERE product_id = 1;

