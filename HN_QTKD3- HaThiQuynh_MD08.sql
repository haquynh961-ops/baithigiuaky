use  HotelManagement;
create table Customers (
Custome_id VARCHAR(10) primary KEY ,
Full_Name VARCHAR(100) NOT NULL,
Identity_Card VARCHAR(20) UNIQUE,
Phone_Number VARCHAR(15)
);

create table Room (
Room_id VARCHAR(10) primary key ,
RoomType ENUM ('Standard', 'VIP', 'Suite') default 'Standard',
Price DECIMAL(10, 2),
Capacity INT
);

CREATE TABLE Bookings (
Customer_id   VARCHAR(10),    
 Room_Id       VARCHAR(10),   
 CheckIn_Date  DATE, 
 CheckOut_Date DATE,
 Deposit      DECIMAL(10, 2),    
 PRIMARY KEY (Customer_id, Room_id), 
    FOREIGN KEY (Customer_id) REFERENCES Customers(Custome_id),    
    FOREIGN KEY (Room_id) REFERENCES Room(Room_id)
   );
   insert into Customers(Custome_id,Full_Name ,Identity_Card ,Phone_Number ) 
   values 
('KH001', 'Nguyen Van Hung', '123456789', '0901111111'),
('KH002', 'Tran Thi Mai', '987654321', '0902222222'),
('KH003', 'Le Van Long', '111222333', '0903333333'),
('KH004', 'Pham Thi Lan', '444555666', '0904444444'),
('KH005', 'Hoang Van Dat', '777888999', '0905555555');


 insert into Room (room_id,RoomType ,Price,Capacity)
 values 
('P101', 'Standard', 500.00, 2),
('P102', 'Standard', 500.00, 2),
('P201', 'VIP', 1000.00, 4);

 insert into Bookings  (Customer_id,room_id,CheckIn_Date,Checkout_Date,Deposit )
 values 
 ('KH001', 'P101', '2023-12-01', '2023-12-05', 200.00),
('KH001', 'P201', '2023-12-10', '2023-12-12', 500.00),
('KH002', 'P102', '2023-12-05', '2023-12-08', 200.00),
('KH003', 'P201', '2023-12-15', '2023-12-20', 500.00),
('KH004', 'P101', '2023-12-20', '2023-12-25', 100.00),
('KH004', 'P102', '2023-12-25', '2023-12-28', 100.00),
('KH005', 'P201', '2023-12-28', '2024-01-02', 600.00);


UPDATE Room
SET price = 1200.00 
WHERE room_id = 'P201';


UPDATE Bookings 
SET CheckOut_Date = '2023-12-06' 
WHERE Customer_id = 'KH001' AND room_id = 'P101';


DELETE FROM Bookings
WHERE Customer_id = 'KH004' AND room_id = 'P102';


SELECT Room_Id, Price, Capacity 
FROM Room 
WHERE RoomType = 'Standard'; 


SELECT Full_Name, Phone_Number 
FROM Customers 
WHERE Phone_Number LIKE '090%';


SELECT Customer_Id, Room_Id, Deposit 
FROM Bookings 
WHERE Deposit > 400;


SELECT * FROM Customers 
WHERE Full_Name LIKE '%Van%';


SELECT * FROM Bookings 
ORDER BY CheckIn_Date ASC;


SELECT * FROM Rooms 
ORDER BY Price DESC 
LIMIT 1;

SELECT 
    Room_Id, 
    SUM(Deposit) AS TongTienCoc
FROM Bookings
GROUP BY Room_id;




