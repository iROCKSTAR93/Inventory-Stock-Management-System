Create Table categories (
 categoryId INT auto_increment,
 categoryName VARCHAR(50) Not Null Unique,
 categoryDescription VARCHAR(255),
 isActive boolean Default true,
 createdAt datetime Default Current_timestamp,
 updatedAt datetime Default Current_timestamp 
       On update Current_timestamp,
 Primary Key (categoryId)       
);