/*
kịch bản rủi ro:
 Số tiền âm
 1 user có nhiều ví
 Giao dịch thiếu thông tin
*/

CREATE TABLE Wallet (
    WalletID INT AUTO_INCREMENT PRIMARY KEY, 
    UserID INT UNIQUE,                        
    Balance DECIMAL(10,2) DEFAULT 0          
);
CREATE TABLE Transactions (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,  
    WalletID INT NOT NULL,                         
    Type VARCHAR(20) NOT NULL,                     
    Amount DECIMAL(10,2) NOT NULL,                
    Status VARCHAR(20) DEFAULT 'PENDING',         
    FOREIGN KEY (WalletID) REFERENCES Wallet(WalletID)
);
