create database finalmodule;
use finalmodule;

CREATE TABLE PriceSticker (
    VehicleID INT PRIMARY KEY,
    ListPrice DECIMAL(10, 2),
    Model VARCHAR(100),
    DateOfManufacture DATE,
    PlaceOfManufacture VARCHAR(100),
    NumberOfCylinders INT,
    NumberOfDoors INT,
    Weight DECIMAL(8, 2),
    Capacity INT,
    DateOfDelivery DATE,
    MileageAtDelivery INT
);

CREATE TABLE VehicleOptions (
    VehicleID INT,
    Options VARCHAR(200),
    Color VARCHAR(50),
    FOREIGN KEY (VehicleID) REFERENCES PriceSticker(VehicleID)
);

CREATE TABLE CustomerData (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Address VARCHAR(200),
    PhoneNumber VARCHAR(15),
    EmailAddress VARCHAR(100)
);

CREATE TABLE LicenseTaxInsuranceDocuments (
    DocumentID INT PRIMARY KEY,
    VehicleID INT,
    CustomerID INT,
    LicensePlateInformation VARCHAR(20),
    SalesTaxAndLicenseFee DECIMAL(8, 2),
    InsuranceProof VARCHAR(200),
    FOREIGN KEY (VehicleID) REFERENCES PriceSticker(VehicleID),
    FOREIGN KEY (CustomerID) REFERENCES CustomerData(CustomerID)
);

CREATE TABLE BillOfSale (
    BillOfSaleID INT PRIMARY KEY,
    CustomerID INT,
    SalespersonName VARCHAR(100),
    VehicleID INT,
    Mileage INT,
    Specifications VARCHAR(200),
    LicenseInformation VARCHAR(100),
    InsuranceInformation VARCHAR(200),
    Price DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES CustomerData(CustomerID),
    FOREIGN KEY (VehicleID) REFERENCES PriceSticker(VehicleID)
);

CREATE TABLE Salesperson (
    SalespersonID INT PRIMARY KEY,
    SalespersonName VARCHAR(100) NOT NULL
);

INSERT INTO Salesperson VALUES
(11, 'Salesperson X'),
(12, 'Salesperson Y'),
(13, 'Salesperson Z'),
(14, 'Salesperson A'),
(15, 'Salesperson B');

CREATE TABLE SalespersonPerformanceReport (
    ReportID INT PRIMARY KEY,
    SalespersonID INT,
    MonthYear DATE,
    TotalSalesValue DECIMAL(12, 2),
    TotalCommissionEarned DECIMAL(10, 2),
    FOREIGN KEY (SalespersonID)
        REFERENCES Salesperson(SalespersonID)
);

CREATE TABLE CustomerSatisfactionSurvey (
    SurveyID INT PRIMARY KEY,
    CustomerID INT,
    VehicleID INT,
    OpinionOfTheCar VARCHAR(500),
    OpinionOfTheDealership VARCHAR(500),
    OpinionOfTheSalesperson VARCHAR(500),
    OtherFeedbackComments VARCHAR(1000),
    FOREIGN KEY (CustomerID) REFERENCES CustomerData(CustomerID),
    FOREIGN KEY (VehicleID) REFERENCES PriceSticker(VehicleID)
);



INSERT INTO PriceSticker (VehicleID, ListPrice, Model, DateOfManufacture, PlaceOfManufacture, NumberOfCylinders, NumberOfDoors, Weight, Capacity, DateOfDelivery, MileageAtDelivery)
VALUES
(11, 18500.00, 'Compact Car A', '2023-01-10', 'City X', 4, 4, 1200.25, 5, '2023-02-01', 150),
(12, 28500.00, 'SUV B', '2023-03-20', 'City Y', 6, 5, 1900.50, 7, '2023-04-10', 400),
(13, 19500.00, 'Sedan C', '2023-05-12', 'City Z', 4, 4, 1400.75, 5, '2023-06-05', 250),
(14, 32000.00, 'Truck D', '2023-04-05', 'City A', 8, 2, 2800.00, 3, '2023-04-20', 300),
(15, 23000.00, 'SUV E', '2023-02-10', 'City B', 6, 2, 1800.00, 2, '2023-03-01', 200);


INSERT INTO CustomerData (CustomerID, FirstName, LastName, Address, PhoneNumber, EmailAddress)
VALUES
(11, 'Sarah', 'Johnson', '789 Elm Rd, City Z', '555-555-5555', 'sarah.johnson@email.com'),
(12, 'Michael', 'Smith', '456 Oak Ave, City Y', '555-987-6543', 'michael.smith@email.com'),
(13, 'Emily', 'Williams', '123 Main St, City X', '555-123-4567', 'emily.williams@email.com'),
(14, 'James', 'Brown', '456 Pine Blvd, City A', '555-222-3333', 'james.brown@email.com'),
(15, 'Olivia', 'Lee', '753 Maple Street, City C', '555-444-9999', 'olivia.lee@email.com');

INSERT INTO LicenseTaxInsuranceDocuments (DocumentID, VehicleID, CustomerID, LicensePlateInformation, SalesTaxAndLicenseFee, InsuranceProof)
VALUES
(11, 11, 11, 'ABC 456', 250.00, '/path/to/insurance_proof_11.pdf'),
(12, 12, 12, 'XYZ 789', 400.00, '/path/to/insurance_proof_12.pdf'),
(13, 13, 13, 'PQR 456', 180.00, '/path/to/insurance_proof_13.pdf'),
(14, 14, 14, 'MNO 789', 350.00, '/path/to/insurance_proof_14.pdf'),
(15, 15, 15, 'DEF 123', 220.00, '/path/to/insurance_proof_15.pdf');


INSERT INTO BillOfSale (BillOfSaleID, CustomerID, SalespersonName, VehicleID, Mileage, Specifications, LicenseInformation, InsuranceInformation, Price)
VALUES
(11, 11, 'Salesperson X', 11, 200, 'Compact Car, Automatic Transmission', 'ABC 456', 'Proof Included', 17000.00),
(12, 12, 'Salesperson Y', 12, 600, 'SUV, 4WD', 'XYZ 789', 'Proof Included', 28000.00),
(13, 13, 'Salesperson Z', 13, 300, 'Sedan, Sunroof', 'PQR 456', 'Proof Included', 19000.00),
(14, 14, 'Salesperson A', 14, 400, 'Truck, Extended Cab', 'MNO 789', 'Proof Included', 31000.00),
(15, 15, 'Salesperson B', 15, 100, 'SUV, Sports Package', 'DEF 123', 'Proof Included', 23000.00);

INSERT INTO SalespersonPerformanceReport (SalespersonID, ReportID, MonthYear, TotalSalesValue, TotalCommissionEarned)
VALUES
(11, 101, '2023-02-01', 95000.00, 3800.00),
(12, 102, '2023-04-01', 135000.00, 5400.00),
(13, 103, '2023-06-01', 178000.00, 7120.00),
(14, 104, '2023-04-01', 125000.00, 5000.00),
(15, 105, '2023-03-01', 145000.00, 5800.00);

INSERT INTO CustomerSatisfactionSurvey (SurveyID, CustomerID, VehicleID, OpinionOfTheCar, OpinionOfTheDealership, OpinionOfTheSalesperson, OtherFeedbackComments)
VALUES
(11, 11, 11, 'The car is great! Smooth drive and good mileage.', 'The dealership provided excellent service and support.', 'The salesperson was knowledgeable and helpful.', 'No additional comments.'),
(12, 12, 12, 'The SUV is spacious and comfortable for my family.', 'The dealership staff was friendly and accommodating.', 'The salesperson understood my requirements and recommended the perfect SUV.', 'Overall, a great experience.'),
(13, 13, 13, 'I love the sedan! It has all the features I wanted.', 'The dealership provided a hassle-free buying experience.', 'The salesperson was patient and answered all my questions.', 'I am satisfied with the purchase.'),
(14, 14, 14, 'The truck is powerful and meets my work requirements.', 'The dealership had a wide range of trucks to choose from.', 'The salesperson negotiated a good deal for me.', 'I am happy with my decision.'),
(15, 15, 15, 'The SUV with the sports package is a fun ride!', 'The dealership provided a smooth buying process.', 'The salesperson was friendly and not pushy.', 'I had a positive experience with the dealership.');

-- 8.1 
CREATE VIEW CustomerInfoView AS
SELECT
    CustomerID,
    FirstName,
    LastName,
    Address
FROM CustomerData;
select * from CustomerInfoView;

-- 8.2 
CREATE VIEW CustomerWithSUV AS
SELECT c.FirstName, c.LastName, c.Address, s.OpinionOfTheCar
FROM CustomerData c
INNER JOIN BillOfSale b ON c.CustomerID = b.CustomerID
INNER JOIN PriceSticker p ON b.VehicleID = p.VehicleID
INNER JOIN CustomerSatisfactionSurvey s ON c.CustomerID = s.CustomerID AND p.VehicleID = s.VehicleID
WHERE p.Model LIKE '%SUV%';

select * from CustomerWithSUV;

-- 8.3
CREATE TABLE PriceStickerAudit (
    AuditID INT PRIMARY KEY AUTO_INCREMENT,
    VehicleID INT,
    OldListPrice DECIMAL(10, 2),
    NewListPrice DECIMAL(10, 2),
    UpdatedBy VARCHAR(100),
    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER PriceSticker_Audit_Trigger
AFTER UPDATE ON PriceSticker
FOR EACH ROW
BEGIN
    IF NEW.ListPrice <> OLD.ListPrice THEN
        INSERT INTO PriceStickerAudit (VehicleID, OldListPrice, NewListPrice, UpdatedBy)
        VALUES (NEW.VehicleID, OLD.ListPrice, NEW.ListPrice, 'User123'); 
    END IF;
END;
//
DELIMITER ;

-- Suppose we want to update the ListPrice of VehicleID = 11 from 18500.00 to 18000.00
UPDATE PriceSticker
SET ListPrice = 18000.00
WHERE VehicleID = 11;

SELECT * FROM PriceStickerAudit;











