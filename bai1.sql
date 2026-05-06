CREATE DATABASE bai1;
USE bai1;

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100),
    appointment_date DATETIME,
    status ENUM('Pending', 'Completed', 'Cancelled') DEFAULT 'Pending'
);

INSERT INTO Appointments (patient_name, appointment_date, status) VALUES 
('Nguyễn Văn A', '2026-05-10 08:00:00', 'Pending'),
('Trần Thị B', '2026-05-10 09:00:00', 'Completed'),
('Lê Văn C', '2026-05-10 10:00:00', 'Cancelled');

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    -- Kiểm tra điều kiện trạng thái trước khi xử lý
    IF EXISTS (SELECT 1 FROM Appointments WHERE appointment_id = p_appointment_id AND status = 'Pending') THEN
        UPDATE Appointments 
        SET status = 'Cancelled' 
        WHERE appointment_id = p_appointment_id;
        
        SELECT 'Thành công: Lịch khám đã được hủy.' AS Message;
    ELSE
        -- Chặn hành động sai quy trình và ném lỗi
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi: Chỉ được phép hủy lịch khám ở trạng thái Pending.';
    END IF;
END //

DELIMITER ;

-- Thử nghiệm trường hợp hợp lệ
CALL CancelAppointment(1);

-- Thử nghiệm trường hợp vi phạm logic (Sẽ báo lỗi)
-- CALL CancelAppointment(2); 

SELECT * FROM Appointments;