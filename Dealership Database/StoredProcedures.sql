-- Alina Imam Ali 
-- Course: PROG1198 
-- Lab 5 
-- 2025-04-14

CREATE OR ALTER PROCEDURE usp_CarSelectByID
    @CarID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        carID,
        carVIN,
        carMake,
        carModel,
        carYear,
        carListPrice
    FROM Car
    WHERE carID = @CarID;
END
GO


CREATE OR ALTER PROCEDURE usp_UpdateCar
    @carID INT,
    @carVIN VARCHAR(17),
    @carMake VARCHAR(100),
    @carModel VARCHAR(100),
    @carYear INT,
    @carListPrice DECIMAL(8,2)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE Car
    SET
        carVIN = @carVIN,
        carMake = @carMake,
        carModel = @carModel,
        carYear = @carYear,
        carListPrice = @carListPrice
    WHERE carID = @carID;
END
GO


CREATE OR ALTER PROCEDURE usp_SelectCarsByFilters
    @carMake VARCHAR(100) = '',
    @MinPrice DECIMAL(8,2) = NULL,
    @MaxPrice DECIMAL(8,2) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        carID,
        carVIN,
        carMake,
        carModel,
        carYear,
        carListPrice
    FROM Car
    WHERE
        (@carMake = ''
         OR carMake LIKE '%' + @carMake + '%')
    AND
        (@MinPrice IS NULL
         OR carListPrice >= @MinPrice)
    AND
        (@MaxPrice IS NULL
         OR carListPrice <= @MaxPrice);
END
GO
