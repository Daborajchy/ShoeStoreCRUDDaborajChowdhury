CREATE TABLE product (
                            Product_ID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                            Product_Name VARCHAR(50) NOT NULL,
                            Product_Description VARCHAR(280) NOT NULL,
                            Product_Color VARCHAR(50) NOT NULL,
                            Product_Size decimal(10,2) NOT NULL,
                            Product_Price decimal(10,2) NOT NULL
);