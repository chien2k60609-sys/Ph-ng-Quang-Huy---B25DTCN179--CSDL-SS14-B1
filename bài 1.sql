
DELIMITER //
CREATE PROCEDURE PayHospitalFee_Error(IN p_patient_id INT, IN p_amount DECIMAL(18,2))
BEGIN
    UPDATE Wallets SET balance = balance - p_amount WHERE patient_id = p_patient_id;
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: Hệ thống gặp sự cố mạng đột ngột!';
    UPDATE Patient_Invoices SET total_due = total_due - p_amount WHERE patient_id = p_patient_id;
END //
DELIMITER ;

CALL PayHospitalFee_Error(1, 200000.00);

-- Kiểm tra kết quả
SELECT * FROM Wallets WHERE patient_id = 1;
SELECT * FROM Patient_Invoices WHERE patient_id = 1;