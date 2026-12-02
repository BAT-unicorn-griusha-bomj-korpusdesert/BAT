-- Users
CREATE TABLE
    (
        Users (
            Id INT PRIMARY KEY IDENTITY (1, 1),
            Name VARCHAR(255) NOT NULL,
            Email VARCHAR(255) NOT NULL unique,
            Phone VARCHAR(20) NULL unique,
            Birthdate DATE NOT NULL,
            Alergies VARCHAR(255) NULL
        )
    );

-- Products
CREATE TABLE
    Products (
        Id INT PRIMARY KEY IDENTITY (1, 1),
        Name VARCHAR(255) NOT NULL,
        Price  NOT NULL,
        ImageUrl VARCHAR(255) not null,
        Volume int NOT NULL,
        Description VARCHAR(500) NULL,
        Stock INT NOT NULL default 0,
        Ingredients VARCHAR(500) NULL,
        Weight INT NOT NULL,
        Callories INT NOT NULL
    );

-- one more table
CREATE TABLE
    Sales (
        Id INT PRIMARY KEY IDENTITY (1, 1),
        ProductId INT NOT NULL REFERENCES Products(Id),
        StartDate DATE NOT NULL,
        EndDate DATE NOT NULL,
        Discount INT NOT NULL CHECK (Discount BETWEEN 0 AND 100)
    );