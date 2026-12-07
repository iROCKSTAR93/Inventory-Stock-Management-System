create Table products (
 productId INT auto_increment Primary Key,
 productName varchar(100) Not Null,
 ProductDescription varchar(255),
 categoryId INT Not Null,
 supplierId INT Not Null,
 sku varchar(50) Not Null Unique,
 reorderLevel int Not null Default 10, 
 costPrice Decimal(10,2) Not Null,
 sellingPrice Decimal(10,2) Not Null,
 createdAt datetime Not Null Default current_timestamp,
 updatedAt datetime Not Null  Default current_timestamp On update current_timestamp,
 isActive boolean Default true Not Null,
 constraint fk_product_category_key
  foreign key(categoryId) references categories(categoryId),
  constraint fk_product_supplier_key
  foreign key(supplierId) references suppliers(supplierId)
);
