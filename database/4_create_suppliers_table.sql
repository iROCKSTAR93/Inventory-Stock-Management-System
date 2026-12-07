Create Table Suppliers
(
supplierId INT auto_increment Primary Key ,
supplierName Varchar(50) Not Null,
contactPerson Varchar(50) Not Null,
email Varchar(100)  unique,
phoneNumber Varchar(20),
address varchar(255),
city Varchar(50),
country varchar(50),
postal_code Varchar(20),
isActive Boolean Not Null Default true,
createdAt datetime Not Null Default current_timestamp,
updatedAt datetime Not Null Default current_timestamp 
      on update current_timestamp
);
