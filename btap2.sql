USE RikkeiClinicDB;
-- PHẦN A
-- lỗi này vi phạm tính Consistency trong ACID
-- vì dữ liệu phải luôn nhất quán
-- nhưng bệnh nhân lại không nằm ở giường nào
-- làm dữ liệu hệ thống bị sai lệch

-- PHẦN B : SỬA PROCEDURE
DROP PROCEDURE IF EXISTS TransferBed;
DELIMITER //
CREATE PROCEDURE TransferBed(
    IN p_patient_id INT,
    IN p_new_bed_id INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;
    START TRANSACTION;
    UPDATE Beds
    SET patient_id = NULL
    WHERE patient_id = p_patient_id;

    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Loi he thong';

    UPDATE Beds
    SET patient_id = p_patient_id
    WHERE bed_id = p_new_bed_id;

    COMMIT;
END //
DELIMITER ;

-- TEST PROCEDURE
CALL TransferBed(1,201);
SELECT * FROM Beds;
