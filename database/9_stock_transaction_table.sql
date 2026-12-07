CREATE TABLE stockTransaction (
    transactionId INT AUTO_INCREMENT PRIMARY KEY,
    productId INT NOT NULL,
    transactionType ENUM('IN', 'OUT', 'ADJUSTMENT') NOT NULL,
    quantity INT NOT NULL,
    referenceType VARCHAR(50),
    referenceId INT,
    remarks VARCHAR(255),
    createdBy INT NOT NULL,
    transactionDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_stock_product
        FOREIGN KEY (productId)
        REFERENCES products(productId),

    CONSTRAINT fk_stock_user
        FOREIGN KEY (createdBy)
        REFERENCES users(user_id),

    CONSTRAINT chk_stock_quantity
        CHECK (quantity > 0)
)