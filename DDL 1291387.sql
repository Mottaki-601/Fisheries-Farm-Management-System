
/*
--------------------------------------------------------------------------------
					SQL Project Name : Fisheries Farm Management System(FFMS)
							    Trainee Name : Mottaki Billah   
						    	  Trainee ID : 1291387       
								Batch ID : CS/PNTL-A/67/01 

 --------------------------------------------------------------------------------

Table of Contents: DDL
			=> SECTION 01: Created a Database [FFMS]
			=> SECTION 02: Created Appropriate Tables with column definition related to the project
			=> SECTION 03: ALTER, DROP AND MODIFY TABLES & COLUMNS
			=> SECTION 04: CREATE CLUSTERED AND NONCLUSTERED INDEX
			=> SECTION 05: CREATE SEQUENCE & ALTER SEQUENCE
			=> SECTION 06: CREATE A VIEW & ALTER VIEW
			=> SECTION 07: CREATE STORED PROCEDURE & ALTER STORED PROCEDURE
			=> SECTION 08: CREATE FUNCTION(SCALAR, SIMPLE TABLE VALUED, MULTISTATEMENT TABLE VALUED) & ALTER FUNCTION
			=> SECTION 09: CREATE TRIGGER (FOR/AFTER TRIGGER)
			=> SECTION 10: CREATE TRIGGER (INSTEAD OF TRIGGER)
*/


/*
==============================  SECTION 01  ==============================
	   CHECK DATABASE EXISTANCE & CREATE DATABASE WITH ATTRIBUTES
==========================================================================
*/

USE master
GO

IF DB_ID('FFMS') IS NOT NULL
DROP DATABASE FFMS
GO

CREATE DATABASE FFMS
ON
(
	name = 'ffms_data',
	filename = 'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\ffms_data.mdf',
	size = 10MB,
	maxsize = 100MB,
	filegrowth = 5%
)
LOG ON
(
	name = 'ffms_log',
	filename = 'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\ffms_log.ldf',
	size = 8MB,
	maxsize = 50MB,
	filegrowth = 5MB
)
GO

USE FFMS
GO


/*
==============================  SECTION 02  ==============================
		         Created Appropriate Tables with column definition related to the project
==========================================================================
*/

--============== Table with IDENTITY, PRIMARY KEY & nullability CONSTRAINT... ============--

-- USE SCHEMA

CREATE TABLE [User Information]
(
	userId INT IDENTITY PRIMARY KEY,
	farmName varchar(50) NOT NULL,
	pondNumber INT NOT NULL,
	farmLocation varchar(50),
	userPhone VARCHAR(15) NOT NULL UNIQUE CHECK(userPhone LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'),
	userEmail VARCHAR(30)
)
Go

CREATE TABLE [Fish Seed Sourse]
(
	sourceId INT IDENTITY PRIMARY KEY,
	sourceName VARCHAR(30) NOT NULL
)
GO

CREATE TABLE [Seed Stage]
(
	stageId INT IDENTITY PRIMARY KEY,
	stageName VARCHAR(20) NOT NULL,
	StageDescription VARCHAR(200) NULL
)
GO

CREATE TABLE Layer
(
	layerid INT IDENTITY PRIMARY KEY,
	layerName VARCHAR(20) NOT NULL
)
GO

CREATE TABLE [Culture Type]
(
	cultureTypeId INT IDENTITY PRIMARY KEY,
	cultureName VARCHAR(30) NOT NULL,
	cultureTypeDescription VARCHAR(200) NULL
)
GO

CREATE TABLE [Culture System]
(
	cultureSystemId INT IDENTITY PRIMARY KEY,
	cultureSystemName VARCHAR(50) NOT NULL,
	highestStockingQuantity int NOT NULL,
	lowestStockingQuantity int Not null,
	cultureSystemDescription VARCHAR(200) NULL
)
GO

CREATE TABLE Feed
(
	feedId INT IDENTITY PRIMARY KEY,
	feedName VARCHAR(30) NOT NULL,
	nutritionValue VARCHAR(40) NOT NULL
)
GO
CREATE TABLE [Feed Buy]
(
	feedBuyId INT IDENTITY PRIMARY KEY,
	feedId INT REFERENCES FEED(feedId),
	feedUnitPrice Money NOT NULL,--unit kg
	feedQuantity Float NOT NULL,
	totalfeedPrice AS (feedUnitPrice*feedQuantity),
	discount MONEY DEFAULT 0.00 CHECK(discount >= 0.00),
	netFeedPrice As ((feedUnitPrice*feedQuantity)*((1-(discount/100)))),
)
GO


CREATE TABLE [Fish Disease]
(
	diseaseId INT IDENTITY PRIMARY KEY,
	diseaseName VARCHAR(40) NOT NULL,
	diseaseSymptom VARCHAR(200) NOT NULL,
	diseaseCause VARCHAR(200) NOT NULL,
	diseaseTreatmentMethod_1 VARCHAR(200) NOT NULL,
	diseaseTreatmentMethod_2 VARCHAR(200) NULL	
)
GO

CREATE TABLE [Pond Problem]
(
	pondProblemId INT IDENTITY PRIMARY KEY,
	pondProblemName VARCHAR(40) NOT NULL,
	pondProblemSymptom VARCHAR(200) NOT NULL,
	pondProblemCause VARCHAR(200) NOT NULL,
	pondTreatmentMethod_1 VARCHAR(200) NOT NULL,
	pondTreatmentMethod_2 VARCHAR(200) NULL	
)
GO

CREATE TABLE Buyer
(
	buyerId INT IDENTITY PRIMARY KEY,
	buyerName VARCHAR(40) NOT NULL,
	buyerPhone VARCHAR(15) NOT NULL,
	buyerEmail VARCHAR(30) NULL,
)
GO

CREATE TABLE [Employee Shift]
(
	shiftID INT IDENTITY PRIMARY KEY,
	shiftName VARCHAR(20) NOT NULL,
	shiftStartTime TIME NOT NULL,
	shiftEndTime TIME NOT NULL
)
GO

CREATE TABLE [Feeding Schedule]
(
	scheduleId INT IDENTITY PRIMARY KEY,
	scheduleName VARCHAR(20) NOT NULL,
)
GO

CREATE TABLE [Employee Designation]
(
	designationId INT IDENTITY PRIMARY KEY,
	designationName VARCHAR(40) NOT NULL
)
GO
CREATE TABLE Fish
(
	fishId INT IDENTITY PRIMARY KEY,
	fishScientificName VARCHAR(30) NOT NULL,
	fishLocalName VARCHAR (30) NOT NULL,
	lowestOptimumPHlevel FLOAT NOT NULL,
	highestOptimumPHlevel FLOAT NOT NULL,
	lowestOptimumTemp FLOAT NOT NULL,
	highestOptimumTemp FLOAT NOT NULL,
	lowestOptimumDo FLOAT NOT NULL,
	highestOptimumDo FLOAT NOT NULL,
	lowestOptimumAmmonia FLOAT NOT NULL,
	highestOptimumAmmonia FLOAT NOT NULL,
	feedingRequirement VARCHAR(100) NOT NULL
)
GO


--============== Table with PRIMARY KEY & FOREIGN KEY & DEFAULT CONSTRAINT... ============--


CREATE TABLE [Fish Seed Buy]
(
	fishBuyId INT IDENTITY PRIMARY KEY,
	fishId INT REFERENCES Fish(fishId),
	sourceId INT REFERENCES [Fish Seed Sourse](sourceId),
	stageId INT REFERENCES [Seed Stage](stageId),
	unitFishPrice MONEY NOT NULL,
	unitFishWeight FLOAT NOT NULL,
	Quantity INT DEFAULT 0,
	totalFishPrice AS (unitFishPrice*Quantity),
	totalFishWeight AS (unitFishWeight*Quantity)
)
GO

--============== Table with CHECK CONSTRAINT & set CONSTRAINT name ============--
CREATE TABLE Pond
(
	pondId INT IDENTITY PRIMARY KEY,
	pondNo INT NOT NULL,
	pondArea FLOAT NOT NULL CHECK(pondArea>0),
	pondDepth FLOAT NOT NULL CHECK(pondDepth>0),
	pondCapacity int not null CHECK(pondCapacity>0)
)
GO

CREATE TABLE [Pond Preparation]
(
	pondPreparationId INT IDENTITY PRIMARY KEY,
	pondId INT REFERENCES Pond(pondId),
	PondPreparationDate DATE DEFAULT 'NA'
)
GO


CREATE TABLE [Pond Fish Culture]
(
	pondId INT REFERENCES Pond(pondId),
	fishCultureId INT IDENTITY PRIMARY KEY,
	fishId INT REFERENCES Fish(fishId),
	cultureTypeId INT REFERENCES [Culture Type](cultureTypeId),
	cultureSystemId INT REFERENCES [Culture System](cultureSystemId),
	stockQuantity INT DEFAULT 0, 
	stockingDate DATE DEFAULT 'NA',
)
GO

CREATE TABLE Employee
(
	employeeId INT IDENTITY PRIMARY KEY,
	employeeName VARCHAR(30) NOT NULL,
	designationId INT REFERENCES [Employee Designation],
	employeePhone VARCHAR(15) NOT NULL UNIQUE CHECK(employeePhone LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'),
	employeeEmail VARCHAR(30) UNIQUE CONSTRAINT ck_emailCheck CHECK (employeeEmail LIKE '%@%'),
	employeeAddress VARCHAR(80) NULL,
)
GO

CREATE TABLE [Employee Salary]
(
	salaryId INT IDENTITY PRIMARY KEY,
	employeeId INT REFERENCES Employee(employeeId),
	designationId INT REFERENCES [Employee Designation](designationId),
	shiftID INT REFERENCES [Employee Shift](shiftID),
	Salary Money Check(Salary>0),
)
GO

CREATE TABLE [Pond Water Quality]
(
	waterId INT IDENTITY PRIMARY KEY,
	pondId INT REFERENCES Pond(pondId),
	waterPHlevel FLOAT CHECK(waterPHlevel>0),
	waterTemperature FLOAT DEFAULT 25,
	waterDO FLOAT CHECK(waterDO>0),
	waterAmmoniaLevel FLOAT,
	testDate DATE NOT NULL,
	employeeId INT REFERENCES Employee(employeeId)
)
GO

CREATE TABLE [Fish Feeding]
(
	feedingId INT IDENTITY PRIMARY KEY,
	pondId INT REFERENCES Pond(pondId),
	feedId INT REFERENCES Feed(feedId),
	scheduleId INT REFERENCES [Feeding Schedule](scheduleId),
	feedingQuantity FLOAT DEFAULT 0,
	feedingDate Date NOT NULL,
	employeeId INT REFERENCES Employee(employeeId)
)
GO

--============== Table with composite PRIMARY KEY ============--

CREATE TABLE [Fish Layer]
(
	layerid INT REFERENCES Layer(layerid),
	fishId INT REFERENCES Fish(fishId)
	PRIMARY KEY (layerid,fishId)
)
GO

CREATE TABLE [Fish Treatment]
(
	fishTreatmentId INT IDENTITY PRIMARY KEY,
	fishId INT REFERENCES Fish(fishId),
	diseaseId INT REFERENCES [Fish Disease](diseaseId),
	fishDiseaseDiagnosisDate DATE NOT NULL,
	diseaseTreatmentStartDate DATE DEFAULT GETDATE(),
	diseaseTreatmentEndDate DATE NOT NULL,
	diseaseTreatmentCost Money Check(diseaseTreatmentCost>=0),
	fishMortalityRateForFishDisease FLOAT DEFAULT 0,
	employeeId INT REFERENCES Employee(employeeId)
)
GO 

CREATE TABLE [Pond Treatment]
(
	pondTreatmentId INT IDENTITY PRIMARY KEY,
	pondId INT REFERENCES Pond(pondId),
	pondProblemId INT REFERENCES [Pond Problem](pondProblemId),
	pondProblemDiagnosisDate DATE NOT NULL,
	pondTreatmentStartDate DATE DEFAULT GETDATE(),
	pondTreatmenteNDDate DATE NOT NULL,
	pondTreatmentCost Money Check(pondTreatmentCost>=0),
	fishMortalityRateForPondProblem FLOAT DEFAULT 0,
	employeeId INT REFERENCES Employee(employeeId)
)
GO

CREATE TABLE Harvest
(
	harvestId INT IDENTITY PRIMARY KEY,
	pondId INT REFERENCES Pond(pondId),
	fishId INT REFERENCES Fish(fishId),
	harvestDate DATE NOT NULL,
	harvestQuantity FLOAT DEFAULT 0
)
GO

CREATE TABLE [Fish Sales]
(
    fishSaleId INT IDENTITY PRIMARY KEY,
    harvestId INT REFERENCES Harvest(harvestId),
    buyerId INT REFERENCES Buyer(buyerId),
    fishSalesQuantity FLOAT NOT NULL CHECK(fishSalesQuantity > 0),
    unitSalesPrice MONEY NOT NULL CHECK(unitSalesPrice > 0),
    totalPrice AS (unitSalesPrice * fishSalesQuantity),
    discount MONEY DEFAULT 0.00 CHECK(discount >= 0.00),
    netSalesPrice AS ((unitSalesPrice * fishSalesQuantity) * (1-discount)),
    salesdate DATE DEFAULT GETDATE()
)
GO


CREATE TABLE Rating
(
	RatingId INT ,
	Rate VARCHAR(5) NULL,
	cultureSystemId INT REFERENCES [Culture System]
)
GO
--============== CREATE A SCHEMA ============--
CREATE SCHEMA ffm
GO
--============== USE SCHEMA IN A TABLE ============--
CREATE TABLE ffm.RatingInfo
(
	RatingId int,
	Rating VARCHAR(5),
	Comment VARCHAR(50)
)
Go

/*
==============================  SECTION 03  ==============================
		          ALTER, DROP AND MODIFY TABLES & COLUMNS
==========================================================================
*/

--============== ALTER TABLE SCHEMA AND TRANSFER TO [DBO] ============--

ALTER SCHEMA dbo TRANSFER ffm.RatingInfo
Go


--============== Update column definition ============--

ALTER TABLE Fish
ALTER COLUMN fishScientificName VARCHAR(40)  NULL
GO

--============== ADD column with DEFAULT CONSTRAINT ============--
ALTER TABLE Buyer
ADD buyerAddress VARCHAR(40) NULL
GO

--============== ADD CHECK CONSTRAINT with defining name ============--

ALTER TABLE Buyer
ADD CONSTRAINT CK_buyerPhone CHECK(buyerPhone LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'),
CONSTRAINT CK_buyerEmail CHECK(buyerEmail LIKE '%@%' )
GO

--============== DROP COLUMN ============--
ALTER TABLE RatingInfo
DROP COLUMN Comment
Go


--============== DROP TABLE ============--
IF OBJECT_ID('RatingInfo') IS NOT NULL
DROP TABLE RatingInfo
GO

--============== DROP SCHEMA ============--
DROP SCHEMA ffm
GO

/*
==============================  SECTION 04  ==============================
		          CREATE CLUSTERED AND NONCLUSTERED INDEX
==========================================================================
*/

-- Clustered Index
CREATE CLUSTERED INDEX IX_Rating
ON Rating
(
	ratingId
)
GO

-- Nonclustered Index
CREATE  NONCLUSTERED INDEX IX_Fish
ON Fish
(
	fishLocalName 
)
GO

/*
==============================  SECTION 05  ==============================
							 CREATE SEQUENCE
==========================================================================
*/
CREATE SEQUENCE seqNum
	AS INT
	START WITH 1
	INCREMENT BY 1
	MINVALUE 0
	MAXVALUE 100
	CYCLE
	CACHE 20
GO

--============== ALTER SEQUENCE ============--

ALTER SEQUENCE seqNum
	MAXVALUE 200
	CYCLE
	CACHE 10
GO

/*
==============================  SECTION 06  ==============================
							  CREATE A VIEW
==========================================================================
*/
CREATE VIEW vFishOptimumDO
As
Select fishLocalName,lowestOptimumDo, highestOptimumDo,feedingRequirement from Fish
Go

CREATE VIEW vFishFeedingRequirement
As
Select f.fishLocalName,f.feedingRequirement,pfc.stockingDate,pfc.stockQuantity
from Fish AS f 
Join [Pond Fish Culture] AS pfc ON f.fishId=pfc.fishId
Go

CREATE VIEW vFishTreatment
AS
SELECT * FROM [Fish Treatment]
GO


-- VIEW WITH ENCRYPTION, SCHEMABINDING & WITH CHECK OPTION
-- A VIEW to get total Profit

CREATE VIEW vTotalProfit
WITH SCHEMABINDING, ENCRYPTION
As
Select  p.pondNo ,(SUM(fs.netSalesPrice)-(SUM(pt.pondTreatmentCost)+SUM(ft.diseaseTreatmentCost)+
SUM(fsb.totalFishPrice)+ SUM(ff.feedingQuantity*[Feed Buy].feedUnitPrice)+
(SUM(es.Salary)*12))) AS 'Total Profit'
from dbo.[Fish Sales] AS fs
Join dbo.Harvest AS h On fs.harvestId=h.harvestId
Join dbo.Pond AS p ON h.pondId=p.pondId
Join dbo.[Pond Treatment] AS pt ON p.pondId=pt.pondid
Join dbo.[Fish Feeding]  AS ff ON pt.pondId=ff.pondId
JOIN dbo.[FEED BUY]  ON ff.feedId=[Feed Buy].feedId
join dbo.[Fish Treatment] AS ft On h.fishId=ft.fishId
Join dbo.[Fish Seed Buy]  AS fsb On ft.fishId=fsb.fishId
join [dbo].[Fish] ON fsb.fishId=[Fish].fishId
join [dbo].[Employee Salary] AS es On ff.employeeId=es.employeeId
Group By p.pondNo
Go

--============== ALTER VIEW ============--
ALTER VIEW vFishOptimumDO
AS
Select fishScientificName,fishLocalName,lowestOptimumDo, highestOptimumDo 
from Fish
Go
/*
==============================  SECTION 07  ==============================
							 STORED PROCEDURE
==========================================================================
*/
--============== STORED PROCEDURE for insert data using parameter ============--
CREATE PROC spInsertEmployee		
							@employeeName VARCHAR(30),
							@designationId INT,
							@employeePhone VARCHAR(15),
							@employeeEmail VARCHAR(30),
							@employeeAddress VARCHAR(80)
AS
BEGIN
	INSERT INTO Employee (employeeName,designationId ,employeePhone ,employeeEmail,employeeAddress )
	VALUES (@employeeName,@designationId ,@employeePhone ,@employeeEmail,@employeeAddress )
END
GO


--============== STORED PROCEDURE for insert data with OUTPUT parameter ============--

CREATE PROC spInsertFishSales						
							@harvestId INT,
							@buyerId INT,
							@fishSalesQuantity FLOAT,
							@unitSalesPrice MONEY,
							@discount MONEY,
							@salesdate DATE,
							@Id INT OUTPUT
AS
BEGIN
	INSERT INTO [Fish Sales](harvestId,buyerId,fishSalesQuantity,unitSalesPrice,discount,salesdate)
	VALUES (@harvestId,@buyerId,@fishSalesQuantity,@unitSalesPrice,@discount,@salesdate)
	SELECT @Id=IDENT_CURRENT('[Fish Sales]')
END

GO
--============== STORED PROCEDURE for UPDATE data ============--
CREATE PROC spUpdateBuyer	
						@BuyerId INT,
						@BuyerPhone	VARCHAR(15),
						@BuyerAddress VARCHAR(50)
AS
BEGIN
	UPDATE Buyer
	SET
	buyerPhone=@BuyerPhone,
	buyerAddress=@BuyerAddress
	WHERE buyerId=@BuyerId
END
GO

--============== STORED PROCEDURE for DELETE Table data ============--
CREATE PROC spDeleteEmployee
							@employeeId int
AS
BEGIN
	DELETE FROM Employee
	WHERE employeeId=@employeeId
END
GO

--============== ALTER STORED PROCEDURE ============--
  ALTER PROC spUpdateBuyer	
						@BuyerId INT,
						@BuyerPhone	VARCHAR(15),
						@BuyerAddress VARCHAR(40),
						@BuyerEmail VARCHAR(30)
AS
BEGIN
	UPDATE Buyer
	SET
	buyerPhone=@BuyerPhone,
	buyerAddress=@BuyerAddress,
	buyerEmail=@BuyerEmail
	WHERE buyerId=@BuyerId
END
GO               

/*
==============================  SECTION 08  ==============================
								 FUNCTION
==========================================================================
*/

--============== A SCALAR FUNCTION ============--
-- A Scalar Function to get Current Year Total Net Fish Sales
CREATE FUNCTION fnCurrentYearFishSales()
RETURNS MONEY
AS
BEGIN
	DECLARE @totalSales MONEY
	SELECT @totalSales=SUM(netSalesPrice) 
	FROM  [Fish Sales]
	Where YEAR([Fish Sales].salesdate)=YEAR(GETDATE())
	RETURN @totalSales
END
GO

-- A Scalar Function to get Current Year Total Feeding Cost

CREATE FUNCTION fnCurrentYearFeedingCost()
RETURNS MONEY
AS
BEGIN
	DECLARE @totalFeedingCost MONEY
	SELECT @totalFeedingCost=SUM(ff.feedingQuantity*fb.feedUnitPrice)
	FROM [Fish Feeding] AS ff 
	Join [Feed Buy] AS fb ON ff.feedId=fb.feedId
	Where YEAR(ff.feedingDate)=YEAR(GETDATE())
	RETURN @totalFeedingCost
END
GO
--============== A SIMPLE TABLE VALUED FUNCTION ============--
-- A Inline Table Valued Function to get monthly Fish total sales, discount & net sales using two parameter @year & @month

CREATE FUNCTION fnCurrentMonthlyFishSales(@year INT, @month INT)
RETURNS TABLE
AS
RETURN
(
	SELECT 
	SUM(fishSalesQuantity) AS 'Total Sales Quantity',
	SUM(totalPrice) AS 'Total Price',
	SUM(netSalesPrice) AS 'Net net Sales Price'
	FROM  [Fish Sales]
	Where YEAR([Fish Sales].salesdate)=@year AND MONTH([Fish Sales].salesdate)=@month
)
GO

--============== A MULTISTATEMENT TABLE VALUED FUNCTION ============--

-- Function to get monthly sales details using two parameter @year & @month
CREATE FUNCTION fnFishSalesDetails (@year INT, @month INT)
RETURNS @FishSalesDetails TABLE
(
		fishSaleId INT,
		fishSalesQuantity FLOAT,
		totalPrice MONEY,
		netSalesPrice MONEY
)
AS
BEGIN
	INSERT INTO @FishSalesDetails
	SELECT 
	fishSaleId,
	SUM(fishSalesQuantity),
	SUM(totalPrice),
	SUM(netSalesPrice)
	FROM  [Fish Sales]
	Where YEAR([Fish Sales].salesdate)=@year AND MONTH([Fish Sales].salesdate)=@month
	GROUP BY fishSaleId
	RETURN
END
GO


--============== ALTER FUNCTION ============--
ALTER FUNCTION fnCurrentMonthlyFishSales(@year INT, @month INT)
RETURNS TABLE
AS
RETURN
(
	SELECT 
	SUM(fishSalesQuantity) AS 'Total Sales Quantity',
	SUM(totalPrice) AS 'Total Price',
	SUM(discount) AS 'Total Discount',
	SUM(netSalesPrice) AS 'Net net Sales Price'
	FROM  [Fish Sales]
	Where YEAR([Fish Sales].salesdate)=@year AND MONTH([Fish Sales].salesdate)=@month
)
GO

/*
==============================  SECTION 09  ==============================
							FOR/AFTER TRIGGER
==========================================================================
*/

-- Create trigger on [Fish Feeding] table and update feed Quantity in feed buy table

CREATE TRIGGER trFishFeeding
ON [Fish Feeding]
FOR INSERT
AS
BEGIN
	DECLARE @i INT --FOR FEED ID
	DECLARE @q FLOAT --FOR FEEDING QUANTITY
	SELECT @i=feedId,@q=feedingQuantity from inserted
	UPDATE  [Feed Buy] SET feedQuantity=feedQuantity-@q
	Where feedID=@i
	PRINT 'Feed Quantity Update by Feeding Quantity'
END
GO

--============== AN AFTER/FOR TRIGGER FOR INSERT, UPDATE, DELETE ============--

-- Create trigger on Layer table For update and Delate with Rollback Transaction
CREATE TRIGGER trLayerUpdateDetale
ON Layer
FOR UPDATE,DELETE
AS
BEGIN
	PRINT 'Update or Delate Not Possible!!!'
	ROLLBACK TRANSACTION
END
GO

/*
==============================  SECTION 10  ==============================
							INSTEAD OF TRIGGER
==========================================================================
*/

--============== AN INSTEAD OF TRIGGER ON VIEW ============--

CREATE TRIGGER trVFishOptimumDO
ON vFishOptimumDO
INSTEAD OF INSERT
AS
BEGIN
    BEGIN TRY
        INSERT INTO Fish (fishLocalName, lowestOptimumDo, highestOptimumDo)
        SELECT fishLocalName, lowestOptimumDo, highestOptimumDo FROM inserted;
    END TRY
    BEGIN CATCH
        PRINT 'Error Occured for Inserting Data Into trVFishOptimumDO';
        ROLLBACK TRANSACTION
    END CATCH
END
GO

--============== ALTER TRIGGER ============--
ALTER TRIGGER trVFishOptimumDO
ON vFishOptimumDO
INSTEAD OF INSERT
AS
BEGIN
	INSERT INTO Fish (fishScientificName,fishLocalName,lowestOptimumDo, highestOptimumDo)
	Select fishScientificName,fishLocalName,lowestOptimumDo, highestOptimumDo from inserted
END
GO

