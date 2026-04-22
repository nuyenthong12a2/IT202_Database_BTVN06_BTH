CREATE TABLE BOOK (
    MaSach CHAR(5) NOT NULL,
    TenSach VARCHAR(200) NOT NULL,
    SoLuong INT NOT NULL,
    GiaThue DECIMAL(10, 2) DEFAULT 5000.00,
    -- Ràng buộc Khóa chính
    PRIMARY KEY (MaSach),
    -- Ràng buộc CHECK để không cho phép số lượng âm
    CONSTRAINT CHK_SoLuong CHECK (SoLuong >= 0)
);
ALTER TABLE BOOK 
ADD NgayNhap DATE;
CREATE TABLE BORROW_BOOKS (
    MaMuon INT AUTO_INCREMENT,
    MaSach CHAR(5) NOT NULL,
    NgayMuon DATE DEFAULT (CURRENT_DATE),
    
    PRIMARY KEY (MaMuon),
  
    CONSTRAINT FK_BookBorrow FOREIGN KEY (MaSach) 
    REFERENCES BOOK(MaSach)
);