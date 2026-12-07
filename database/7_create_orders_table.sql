CREATE TABLE Orders
(
    orderId INT AUTO_INCREMENT PRIMARY KEY,
    customerId INT NOT NULL,
    orderNumber VARCHAR(50) NOT NULL UNIQUE,
    orderDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    totalAmount DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    orderStatus VARCHAR(30) NOT NULL DEFAULT 'Pending',
    paymentStatus VARCHAR(30) NOT NULL DEFAULT 'Pending',
    shippingAddress VARCHAR(255),
    createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (customerId)
        REFERENCES customers(customerId),

    CONSTRAINT CHK_Orders_TotalAmount
        CHECK (TotalAmount >= 0),

    CONSTRAINT CHK_Orders_Status
        CHECK (orderStatus IN
        ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),

    CONSTRAINT CHK_Orders_PaymentStatus
        CHECK (paymentStatus IN
        ('Pending', 'Paid', 'Failed', 'Refunded'))
);