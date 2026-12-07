CREATE TABLE OrderItems
(
    orderItemId INT AUTO_INCREMENT PRIMARY KEY,
    orderId INT NOT NULL,
    productId INT NOT NULL,
    quantity INT NOT NULL,
    unitPrice DECIMAL(10,2) NOT NULL,
    createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT FK_OrderItems_Orders
        FOREIGN KEY (orderId)
        REFERENCES Orders(orderId),

    CONSTRAINT FK_OrderItems_Products
        FOREIGN KEY (productId)
        REFERENCES Products(productId),

    CONSTRAINT UQ_OrderItems_Order_Product
        UNIQUE (orderId, productId),

    CONSTRAINT CHK_OrderItems_Quantity
        CHECK (quantity > 0),

    CONSTRAINT CHK_OrderItems_UnitPrice
        CHECK (unitPrice >= 0)
);