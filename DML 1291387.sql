/*

					SQL Project Name : Fisheries Farm Management System(FFMS)
							    Trainee Name : Mottaki Billah   
						    	  Trainee ID : 1291387       
								Batch ID : CS/PNTL-A/67/01 

 --------------------------------------------------------------------------------
Table of Contents: DML
			=> SECTION 01: INSERT DATA USING INSERT INTO KEYWORD
			=> SECTION 02: INSERT DATA THROUGH STORED PROCEDURE
				SUB SECTION => 2.1 : INSERT DATA THROUGH STORED PROCEDURE WITH AN OUTPUT PARAMETER 
				SUB SECTION => 2.2 : INSERT DATA USING SEQUENCE VALUE
			=> SECTION 03: UPDATE DELETE DATA THROUGH STORED PROCEDURE
				SUB SECTION => 3.1 : UPDATE DATA THROUGH STORED PROCEDURE
				SUB SECTION => 3.2 : DELETE DATA THROUGH STORED PROCEDURE
				SUB SECTION => 3.3 : STORED PROCEDURE WITH TRY CATCH AND RAISE ERROR
			=> SECTION 04: INSERT UPDATE DELETE DATA THROUGH VIEW
				SUB SECTION => 4.1 : INSERT DATA through view
				SUB SECTION => 4.2 : UPDATE DATA through view
				SUB SECTION => 4.3 : DELETE DATA through view
			=> SECTION 05: RETREIVE DATA USING FUNCTION(SCALAR, SIMPLE TABLE VALUED, MULTISTATEMENT TABLE VALUED)
			=> SECTION 06: TEST TRIGGER (FOR/AFTER TRIGGER ON TABLE, INSTEAD OF TRIGGER ON TABLE & VIEW)
			=> SECTION 07: QUERY
				SUB SECTION => 7.01 : SELECT FROM TABLE
				SUB SECTION => 7.02 : SELECT FROM VIEW
				SUB SECTION => 7.03 : SELECT INTO
				SUB SECTION => 7.04 : IMPLICIT JOIN WITH WHERE BY CLAUSE, ORDER BY CLAUSE
				SUB SECTION => 7.05 : INNER JOIN WITH GROUP BY CLAUSE
				SUB SECTION => 7.06 : OUTER JOIN
				SUB SECTION => 7.07 : CROSS JOIN
				SUB SECTION => 7.08 : TOP CLAUSE WITH TIES
				SUB SECTION => 7.09 : DISTINCT
				SUB SECTION => 7.10 : COMPARISON, LOGICAL(AND OR NOT) & BETWEEN OPERATOR
				SUB SECTION => 7.11 : LIKE, IN, NOT IN, OPERATOR & IS NULL CLAUSE
				SUB SECTION => 7.12 : OFFSET FETCH
				SUB SECTION => 7.13 : UNION
				SUB SECTION => 7.14 : EXCEPT INTERSECT
				SUB SECTION => 7.15 : AGGREGATE FUNCTIONS
				SUB SECTION => 7.16 : GROUP BY & HAVING CLAUSE
				SUB SECTION => 7.17 : ROLLUP & CUBE OPERATOR
				SUB SECTION => 7.18 : GROUPING SETS
				SUB SECTION => 7.19 : SUB-QUERIES (INNER, CORRELATED)
				SUB SECTION => 7.20 : EXISTS
				SUB SECTION => 7.21 : CTE
				SUB SECTION => 7.22 : BUILT IN FUNCTION
				SUB SECTION => 7.23 : CASE
				SUB SECTION => 7.24 : IIF
				SUB SECTION => 7.25 : COALESCE & ISNULL
				SUB SECTION => 7.26 : WHILE
				SUB SECTION => 7.27 : GROPING FUNCTION
				SUB SECTION => 7.28 : RANKING FUNCTION
				SUB SECTION => 7.29 : IF ELSE & PRINT
				SUB SECTION => 7.30 : TRY CATCH
				SUB SECTION => 7.31 : GOTO
				SUB SECTION => 7.32 : WAITFOR
				SUB SECTION => 7.33 : sp_helptext
				SUB SECTION => 7.34 : TRANSACTION WITH SAVE POINT
*/

USE FFMS
GO
/*
==============================  SECTION 01  ==============================
					INSERT DATA USING INSERT INTO KEYWORD
==========================================================================
*/
-- Insert sample data into the [Fish Seed Sourse] table
INSERT INTO [User Information] (farmName, pondNumber, farmLocation, userPhone, userEmail)
VALUES 
('Sunny Fish Farm', 15, 'Dhaka', '01712345678', 'contact@sunnyfarm.com'),
('Green Aqua', 10, 'Chittagong', '01887654321', 'info@greenaqua.com')
Go

SELECT * FROM [User Information]
Go

INSERT INTO [Fish Seed Sourse] VALUES 
    ('Hatchery'),
    ('Natural Sources')
GO
SELECT * FROM [Fish Seed Sourse]
GO
-- Insert sample data into the [Seed Stage] table
INSERT INTO [Seed Stage] 
VALUES 
    ('Egg', 'Fertilized eggs with developing embryos.'),
    ('Larva', 'Hatched fish relying on yolk sac for nutrition.'),
    ('Fry', 'Small fish swimming and feeding independently.'),
    ('Fingerling', 'Intermediate stage,about 10-15 cm in length, This stage is crucial for stocking in grow-out systems.'),
    ('Juvenile', 'Young fish undergoing rapid growth.'),
    ('Adult', 'Fully grown and sexually mature fish.'),
    ('Broodstock', 'Mature fish selected for breeding.')
GO
SELECT * FROM [Seed Stage]
GO
-- Insert pond layer data into the Layer table
INSERT INTO Layer 
VALUES 
    ('Surface Layer'),
    ('Middle Layer'),
    ('Bottom Layer')
GO
SELECT * FROM Layer
GO
-- Insert data for different fish culture types
INSERT INTO [Culture Type] (cultureName, cultureTypeDescription)
VALUES 
    ('Monoculture', 'Culturing a single species of fish in  water body, simplifying management but increasing disease risk.'),
    ('Polyculture', 'Culturing multiple compatible fish species in the same water body to maximize resource utilization and production.'),
    ('Composite Culture', 'Culturing multiple fish species with different feeding habits and ecological niches in the same pond to optimize productivity.'),
    ('Integrated Fish Culture', 'Combining fish farming with other agricultural or livestock practices for sustainable resource use and economic benefits.')
GO
SELECT * FROM [Culture Type]
GO
-- Insert data for different fish culture systems

   INSERT INTO [Culture System] (cultureSystemName, highestStockingQuantity, lowestStockingQuantity, cultureSystemDescription)
VALUES 
    ('Extensive Fish Culture', 2000, 500, 'Relies on natural productivity with minimal inputs and no supplemental feeding.'),
    ('Semi-Intensive Fish Culture', 5000, 2000, 'Combines natural productivity with supplemental feeding and fertilization.'),
    ('Intensive Fish Culture', 10000, 5000, 'High-input system relying on artificial feeds and controlled conditions.'),
    ('Cage Culture', 3000, 1000, 'Fish are raised in enclosures placed in natural water bodies.'),
    ('Pen Culture', 2500, 800, 'Fish are raised in pens constructed in shallow water bodies.'),
    ('Recirculating Aquaculture System (RAS)', 12000, 6000, 'Highly controlled system with water recycling and advanced filtration.'),
    ('Integrated Multi-Trophic Aquaculture (IMTA)', 4000, 1500, 'Combines species from different trophic levels for resource efficiency.'),
    ('Biofloc Technology', 8000, 4000, 'Uses microbial flocs to improve water quality and nutrition.')
GO
SELECT * FROM [Culture System]
GO
-- Insert data into Feed table
INSERT INTO Feed (feedName, nutritionValue)
VALUES 
    ('Rice bran', 'Protein: 12-14%, Fiber: 10-12%'),
    ('Wheat bran', 'Protein: 15-17%, Fiber: 10-12%'),
    ('Mustard oil cake', 'Protein: 30-35%, Fat: 7-10%'),
    ('Groundnut cake', 'Protein: 40-45%, Fat: 5-8%'),
    ('Fishmeal', 'Protein: 60-72%, Fat: 8-12%'),
    ('Pellet Feed', 'Protein: 20-40%, Fat: 5-10%'),
    ('Extruded Feed', 'Protein: 30-50%, Fat: 5-15%'),
    ('Artemia (brine shrimp)', 'Protein: 50-60%, Fat: 15-20%'),
    ('Moina', 'Protein: 40-50%, Fat: 10-15%'),
    ('Daphnia', 'Protein: 45-55%, Fat: 12-18%'),
    ('Tubifex worms', 'Protein: 55-60%, Fat: 10-15%')
GO

SELECT * FROM Feed
Go
-- Insert data into Feed Buy table

INSERT INTO [Feed Buy] (feedId, feedUnitPrice, feedQuantity, discount)
VALUES 
    (1, 25.00, 100.0, 10.00),  -- Rice Bran: 25 BDT/unit, 100 units, 50 BDT discount
    (2, 30.00, 120.0, 0.00),   -- Wheat Bran: 30 BDT/unit, 120 units, no discount
    (3, 45.00, 50.0, 20.00),   -- Mustard Oil Cake: 45 BDT/unit, 50 units, 20 BDT discount
    (4, 60.00, 60.0, 10.00),   -- Groundnut Cake: 60 BDT/unit, 60 units, 10 BDT discount
    (5, 120.00, 40.0, 0.00),   -- Fishmeal: 120 BDT/unit, 40 units, no discount
    (6, 35.00, 80.0, 15.00),   -- Pellet Feed: 35 BDT/unit, 80 units, 15 BDT discount
    (7, 80.00, 70.0, 15.00),   -- Extruded Feed: 80 BDT/unit, 70 units, 25 BDT discount
    (8, 300.00, 10.0, 5.00),   -- Artemia (Brine Shrimp): 300 BDT/unit, 10 units, 5 BDT discount
    (9, 15.00, 200.0, 0.00),   -- Moina: 15 BDT/unit, 200 units, no discount
    (10, 20.00, 150.0, 10.00), -- Daphnia: 20 BDT/unit, 150 units, 10 BDT discount
    (11, 50.00, 50.0, 0.00);   -- Tubifex Worms: 50 BDT/unit, 50 units, no discount
GO
SELECT * FROM [Feed Buy]
Go


--============== Insert data by specifying column name ============--
-- Insert data into [Fish Disease] table
INSERT INTO [Fish Disease] (diseaseName, diseaseSymptom, diseaseCause, diseaseTreatmentMethod_1, diseaseTreatmentMethod_2)
VALUES 
    ('Columnaris Disease', 'White/gray lesions, rapid gill breathing', 'Flavobacterium columnare', 'Antibiotics', 'Salt baths, improve water quality'),
    ('Vibriosis', 'Skin ulcers, hemorrhages', 'Vibrio species', 'Antibiotics', 'Maintain optimal water conditions'),
    ('Aeromonas Disease (Red sore disease)', 'Red ulcers, skin hemorrhages', 'Aeromonas hydrophila', 'Antibiotics', 'Improved water management'),
    ('Koi Herpesvirus (KHV)', 'Skin lesions, abnormal swimming behavior', 'Koi herpesvirus', 'No cure, maintain biosecurity', 'Quarantine new fish, use UV sterilization'),
    ('Spring Viremia of Carp (SVC)', 'Hemorrhagic lesions, abdominal swelling', 'Spring viremia of carp virus', 'No cure, improve biosecurity', 'Vaccination (if available), quarantine'),
    ('Ichthyophthirius (White Spot Disease)', 'White cysts on skin, fins, gills', 'Ichthyophthirius multifiliis', 'Formalin treatment', 'Copper sulfate treatment'),
    ('Gill Fluke', 'Gasping for air, pale gills', 'Trematode parasites', 'Formalin treatment', 'Copper sulfate, praziquantel'),
    ('Saprolegnia Infection', 'Cotton-like growth on wounds', 'Saprolegnia fungus', 'Potassium permanganate', 'Formalin baths'),
    ('Vitamin Deficiencies', 'Poor growth, deformities, skin lesions', 'Lack of essential vitamins', 'Feed supplementation with vitamins', 'Ensure balanced diet'),
    ('Stress', 'Reduced feeding, abnormal behavior, poor growth', 'Overcrowding, poor water quality, handling stress', 'Proper stocking density and handling', 'Improve water quality and aeration')
GO
SELECT * FROM [Fish Disease]
GO


--============== Insert data by column sequence ============--

INSERT INTO [Pond Problem] VALUES 
    ('Low Dissolved Oxygen (DO) Levels', 'Fish gasping at the surface, abnormal swimming behavior', 'Overcrowding, high organic matter, inadequate aeration', 'Increase aeration, reduce stocking density', 'Install oxygenation systems'),
    ('Algae Blooms', 'Green or brownish water, decreased visibility, low oxygen at night', 'Excessive nutrients, poor water quality', 'Reduce nutrient inputs, maintain proper stocking density', 'Use algicides, improve water circulation'),
    ('Oxygen Deficiency', 'Fish near surface, erratic swimming, lethargy', 'High organic matter, high stocking density, poor aeration', 'Increase aeration, remove excess organic matter', 'Water exchange, improve pond design'),
    ('pH Imbalance', 'Fish exhibiting stress, poor growth, lesions on skin', 'Excessive organic matter, algae bloom, acid rain', 'Apply lime to stabilize pH', 'Regularly monitor pH levels and adjust using chemicals'),
    ('Ammonia Poisoning', 'Fish gasping for air, lethargy, reduced growth', 'Excessive ammonia from fish waste, uneaten feed', 'Perform water changes, use biological filtration', 'Reduce feeding, improve aeration'),
    ('Pond Bottom Issues (Sludge Accumulation)', 'Poor water quality, reduced oxygen levels, foul smell', 'Accumulation of fish waste and organic matter', 'Regular pond cleaning and sludge removal', 'Install aeration systems to prevent sludge build-up'),
    ('High Temperature', 'Fish show signs of stress, reduced feeding', 'Hot weather, shallow water, poor water circulation', 'Increase aeration, provide shade to reduce temperature', 'Deepen the pond, or use temperature regulation systems'),
    ('Overcrowding', 'Stunted growth, aggression among fish, increased disease prevalence', 'Too many fish per unit of pond area', 'Reduce stocking density, ensure proper space for each fish', 'Monitor fish growth and adjust stocking densities accordingly'),
    ('Predation', 'Fish disappearing, visible damage on remaining fish', 'Presence of predators such as birds or other fish', 'Use netting or protective covers, implement pond barriers', 'Employ predator control measures such as scare devices'),
    ('Water Contamination and Pollution', 'Fish showing abnormal behavior, skin lesions, poor growth', 'Runoff from agricultural fields, nearby industrial waste', 'Use water filtration systems, regularly test water quality', 'Install buffer zones around ponds to reduce contamination'),
    ('Poor Growth Rates', 'Fish not reaching expected size, reduced appetite', 'Poor water quality, inadequate feed, disease', 'Improve water quality, provide balanced feed, reduce stress', 'Regular monitoring of water parameters and fish health'),
    ('Pond Leaks', 'Water level dropping, visible wet areas around the pond', 'Damaged pond liner, poor pond construction', 'Repair the pond liner, ensure proper sealing of the pond structure', 'Regularly check for leaks and perform maintenance on pond lining'),
    ('Excessive Organic Matter', 'Decomposing matter on pond bottom, poor water quality', 'Uneaten feed, fish waste, dead organisms', 'Remove organic matter from the pond bottom, improve filtration', 'Increase water exchange, reduce feeding waste'),
    ('Temperature Fluctuations', 'Fish show signs of stress, erratic behavior', 'Rapid changes in ambient or water temperature', 'Maintain stable water temperature using aeration or shading', 'Monitor temperature fluctuations and regulate using pond design'),
    ('Nutrient Imbalance', 'Poor growth, malnutrition symptoms in fish', 'Imbalanced feed, poor pond management', 'Ensure proper feeding, supplement nutrients as needed', 'Balance nutrient levels through regular testing and adjustments');
GO

SELECT * FROM [Pond Problem]
GO

INSERT INTO Buyer 
VALUES 
    ('Rahim Uddin', '01791234567', 'rahim.uddin@gmail.com', 'Dhaka, Bangladesh'),
    ('Mita Sultana', '01823456789', 'mita.sultana@yahoo.com', 'Chittagong, Bangladesh'),
    ('Faruk Hossain', '01987654321', 'faruk.hossain@gmail.com', 'Rajshahi, Bangladesh'),
    ('Sima Akter', '01784561234', 'sima.akter@outlook.com', 'Sylhet, Bangladesh'),
    ('Khaled Ahmed', '01811223344', 'khaled.ahmed@yahoo.com', 'Khulna, Bangladesh'),
    ('Amina Begum', '01776543210', 'amina.begum@gmail.com', 'Barisal, Bangladesh'),
    ('Jamil Ahmed', '01835678901', 'jamil.ahmed@icloud.com', 'Narayanganj, Bangladesh'),
    ('Shamim Hossain', '01922334455', 'shamim.hossain@outlook.com', 'Gazipur, Bangladesh'),
    ('Shahina Parveen', '01754761234', 'shahina.parveen@gmail.com', 'Rajbari, Bangladesh'),
    ('Alamgir Hossain', '01898765432', 'alamgir.hossain@yahoo.com', 'Mymensingh, Bangladesh'),
    ('Khaleda Zia', '01987654321', 'khaleda.zia@gmail.com', 'Khulna, Bangladesh'),
    ('Imran Khan', '01765432109', 'imran.khan@outlook.com', 'Rangpur, Bangladesh'),
    ('Mokbul Hossain', '01834567890', 'mokbul.hossain@gmail.com', 'Jessore, Bangladesh'),
    ('Nusrat Jahan', '01787654321', 'nusrat.jahan@yahoo.com', 'Bogra, Bangladesh'),
    ('Anwar Hossain', '01856789012', 'anwar.hossain@gmail.com', 'Comilla, Bangladesh')
GO

SELECT * FROM Buyer
GO

INSERT INTO [Employee Shift]
VALUES 
    ('Morning', '06:00 AM', '02:00PM'),
    ('Evening', '02:00PM', '10:00PM'),
    ('Night', '10:00PM', '06:00AM'),  
	('Day Shift', '09:00AM','05:00PM')
GO

SELECT * FROM [Employee Shift]
GO

INSERT INTO [Feeding Schedule] 
VALUES 
    ('Morning Feeding'),
    ('Afternoon Feeding'),
    ('Evening Feeding')
GO

SELECT * FROM [Feeding Schedule]
Go

INSERT INTO [Employee Designation] 
VALUES 
    ('Farm Manager'),
    ('Farm Worker'),
    ('Security Guard'),
    ('Accountant'),
    ('Marketing Manager')
GO

SELECT * FROM [Employee Designation] 
GO

INSERT INTO Fish (fishScientificName, fishLocalName, lowestOptimumPHlevel, highestOptimumPHlevel, lowestOptimumTemp, highestOptimumTemp, lowestOptimumDo, highestOptimumDo, lowestOptimumAmmonia, highestOptimumAmmonia, feedingRequirement)
VALUES 
('Labeo rohita', 'Rui', 6.5, 8.0, 25.0, 35.0, 4.0, 8.0, 0.02, 0.1, 'Twice daily, plant-based feed with protein supplements.'),
('Catla catla', 'Catla', 6.5, 8.0, 24.0, 30.0, 4.0, 8.0, 0.02, 0.1, 'Twice daily, plankton-based feed with protein supplements.'),
('Cirrhinus mrigala', 'Mrigel', 6.5, 8.0, 24.0, 30.0, 4.0, 8.0, 0.02, 0.1, 'Twice daily, plankton and detritus-based feed.'),
('Labeo calbasu', 'Kalbaus', 6.5, 8.0, 24.0, 30.0, 4.0, 8.0, 0.02, 0.1, 'Twice daily, plant and detritus-based feed.'),
('Labeo bata', 'Bata', 6.5, 8.0, 22.0, 30.0, 4.0, 8.0, 0.02, 0.1, 'Twice daily, small invertebrates and plant-based feed.'),
('Ctenopharyngodon idella', 'Grass Carp', 6.5, 8.0, 22.0, 30.0, 4.0, 8.0, 0.02, 0.1, 'Twice daily, aquatic plants and algae.'),
('Hypophthalmichthys molitrix', 'Silver Carp', 6.5, 8.5, 20.0, 30.0, 4.0, 8.0, 0.02, 0.1, 'Once daily, phytoplankton and plant-based feed.'),
('Aristichthys nobilis', 'Bighead Carp', 6.5, 8.5, 20.0, 30.0, 4.0, 8.0, 0.02, 0.1, 'Once daily, zooplankton-rich feed.'),
('Cyprinus carpio communis', 'Common Carp', 6.0, 8.5, 18.0, 30.0, 4.0, 7.0, 0.02, 0.1, 'Twice daily, omnivorous feed (plant and invertebrates).'),
('Cyprinus carpio specularis', 'Mirror Carp', 6.0, 8.5, 18.0, 30.0, 4.0, 7.0, 0.02, 0.1, 'Twice daily, omnivorous feed (plant and invertebrates).'),
('Pangasius hypophthalmus', 'Thai Pangas', 6.5, 8.0, 24.0, 32.0, 4.0, 8.0, 0.02, 0.1, 'Twice daily, small fish and protein-rich feed.'),
('Clarias batrachus', 'Magur', 6.5, 8.5, 22.0, 30.0, 4.0, 7.0, 0.02, 0.1, 'Twice daily, small fish and crustaceans.'),
('Heteropneustes fossilis', 'Shing', 6.5, 8.5, 22.0, 30.0, 4.0, 7.0, 0.02, 0.1, 'Twice daily, high-protein feed and small invertebrates.'),
('Clarias gariepinus', 'African Catfish', 6.5, 8.5, 22.0, 30.0, 4.0, 7.0, 0.02, 0.1, 'Twice daily, protein-rich feed and small fish.'),
('Oreochromis niloticus', 'Nile Tilapia', 6.0, 8.5, 22.0, 32.0, 4.0, 7.0, 0.02, 0.1, 'Twice daily, algae and plant-based feed.'),
('Oreochromis mossambicus', 'Mozambique Tilapia', 6.0, 8.5, 22.0, 32.0, 4.0, 7.0, 0.02, 0.1, 'Twice daily, algae and aquatic plant feed.'),
('Anabas testudineus', 'Koi', 6.5, 8.0, 22.0, 30.0, 4.0, 8.0, 0.02, 0.1, 'Twice daily, insects and plant-based feed.'),
('Notopterus chitala', 'Chital', 6.5, 8.5, 22.0, 30.0, 4.0, 8.0, 0.02, 0.1, 'Twice daily, high-protein feed.'),
('Ompok pabda', 'Pabda', 6.5, 8.5, 22.0, 30.0, 4.0, 8.0, 0.02, 0.1, 'Twice daily, small fish and invertebrates.'),
('Penaeus monodon', 'Bagda', 7.0, 8.5, 22.0, 32.0, 4.0, 8.0, 0.02, 0.1, 'Twice daily, plankton and protein-rich feed.'),
('Macrobrachium rosenbergii', 'Golda', 7.0, 8.5, 22.0, 32.0, 4.0, 8.0, 0.02, 0.1, 'Twice daily, algae and small crustaceans.');
GO

SELECT * FROM Fish
GO

INSERT INTO [Fish Seed Buy] (fishId, sourceId, stageId, unitFishPrice, unitFishWeight, Quantity)
VALUES
    (1, 2, 5, 6, 0.3, 1000),  -- Buying Rui (Labeo rohita) seeds at stage 5 (juvenile)
    
    (2, 2, 5, 7, 0.4, 500),  -- Buying Catla (Catla catla) seeds at stage 5 (juvenile)
   
    (3, 1, 5, 4, 0.35, 300),  -- Buying Mrigel (Cirrhinus mrigala) seeds at 5 (juvenile)
   
    (4, 1, 5, 7, 0.4, 350),  -- Buying Kalbaus (Labeo calbasu) seeds at stage 5 (juvenile)

    (5, 1, 4, 1.5, 0.25, 100),  -- Buying Bata (Labeo bata) seeds at stage 4 (Fingerling)
  
    (6, 1, 5, 6, 0.5, 50),  -- Buying Grass Carp (Ctenopharyngodon idella) seeds at 5 (juvenile)

    (7, 1, 4, 3, 0.4, 300),  -- Buying Silver Carp (Hypophthalmichthys molitrix) seeds at stage 4 (Fingerling)

    (8, 1, 5, 8, 0.6, 80),  -- Buying Bighead Carp (Aristichthys nobilis) seeds at stage 5 (juvenile)

    (9, 1, 5, 5, 0.45, 250), -- Buying Common Carp (Cyprinus carpio communis) seeds at stage 5 (juvenile)
  
    (10, 1, 5, 4.5, 0.5, 200), -- Buying Mirror Carp (Cyprinus carpio specularis) seeds at stage 5 (juvenile)

    (11, 1, 5, 4, 0.7, 0),      -- Buying Thai Pangas (Pangasius hypophthalmus) seeds at stage 5 (juvenile)
    
    (12, 1, 5, 10, 0.3, 0),  -- Buying Magur (Clarias batrachus) seeds at stage 5 (juvenile)

    (13, 1, 5, 9, 0.35, 450),     -- Buying Shing (Heteropneustes fossilis) seeds at stage 5 (juvenile)

    (14, 1, 4, 5.5, 0.6, 0),      -- Buying African Catfish (Clarias gariepinus) seeds at stage 4 (Fingerling)

    (15, 1, 4, 1.5, 0.35, 300),      -- Buying Nile Tilapia (Oreochromis niloticus) seeds at stage 4 (Fingerling)

    (16, 1, 4, 2.2, 0.3, 300),     -- Buying Mozambique Tilapia (Oreochromis mossambicus) seeds at stage 4 (Fingerling)
  
    (17, 1, 5, 11, 0.5, 50),     -- Buying Koi (Climbing Perch, Anabas testudineus) seeds at stage 5 (juvenile)

    (18, 1, 5, 22, 0.8, 30),      -- Buying Chital (Notopterus chitala) seeds at stage 5 (juvenile)

    (19, 1, 5, 18, 0.4, 200),     -- Buying Pabda (Ompok pabda) seeds at stage 5 (juvenile)

    (20, 1, 5, 15, 0.1, 150),     -- Buying Bagda (Black Tiger Shrimp, Penaeus monodon) seeds at stage 5 (juvenile)

    (21, 1, 5, 20, 0.15, 100)    -- Buying Golda (Freshwater Giant Prawn, Macrobrachium rosenbergii) seeds at stage 5 (juvenile)
GO

SELECT * FROM [Fish Seed Buy]
GO
-- Inserting data into the Pond table
INSERT INTO Pond (pondNo, pondArea, pondDepth, pondCapacity)
 VALUES 
    (1, 0.5, 1.5, 2000), 
    (2, 0.3, 1.6, 1000),    
    (3, 0.3, 1.4, 1000),    
	(4, 1, 1.7, 5000),     
	(5, 0.1, 1.5, 800),      
	(6, 1.2, 1.8, 3500),   
	(7, 1, 1.6, 4000), 	
	(8, 0.5, 1.7, 2000),	
	(9, 1, 1.9, 5000), 	
	(10,0.01, 2.0, 1000),
	(11, 0.5, 1.5, 2000),	
	(12, 0.6, 1.6, 2200),  	
	(13, 0.7, 1.7, 2300), 	
	(14, 0.8, 1.8, 2300),    
	(15, 0.6, 1.6, 2000)
GO

SELECT * FROM Pond
GO

INSERT INTO [Pond Preparation] (pondId,PondPreparationDate)
VALUES 
	(1, '2024-02-01'),  
    (2, '2024-02-07'), 
    (3,'2024-02-04'),  
	(4,'2024-02-07'), 
	(5,'2024-02-03'),     
	(6,'2024-02-01'),  
	(7,'2024-02-03'),  	
	(8,'2024-02-07'),  
	(9,'2024-02-01'), 
	(10,'2024-02-01'),  
	(11,'2024-02-03'),  
	(12,'2024-02-02'),  
	(13,'2024-02-09'),  
	(14,'2024-02-10'),   
	(15,'2024-02-12')	
GO

SELECT * FROM [Pond Preparation] 
GO

INSERT INTO [Pond Fish Culture] ( pondId,fishId,cultureTypeId,
cultureSystemId,stockQuantity,stockingDate)
VALUES
   
    (1, 1, 1, 3, 500, '2024-03-01'),  -- Pond 1: Rui 
   
    (2, 2, 1, 3, 300, '2024-03-02'),  -- Pond 2: Catla 
    
    (3, 3, 1, 3, 200, '2024-03-03'),  -- Pond 3: Mrigel 
    
	(4, 4, 1, 2, 350, '2024-03-05'),  -- Pond 4: Kalbaus 
    
	(5, 5, 1, 2, 100, '2024-03-01'),  -- Pond 5: Bata 
    
	(6, 1, 2, 2, 200, '2024-03-07'),  -- Pond 6: Rui
    (6, 2, 2, 2, 100, '2024-03-06'),  -- Pond 6: Catla
    (6, 3, 2, 2, 50, '2024-03-02'),  -- Pond 6: Mrigel
   
	(7, 7, 2, 3, 200, '2024-03-06'),  -- Pond 7: Silver Carp
	(7, 8, 2, 3, 80, '2024-03-01'),  -- Pond 7: Bighead Carp
	(7, 9, 2, 3, 200, '2024-03-13'),  -- Pond 7: Common Carp
    
	(8, 6, 2, 3, 50, '2024-03-01'),  -- Pond 8: Grass Carp
	(8, 7, 2, 3, 200, '2024-03-08'),  -- Pond 8: Silver Carp
	(8, 10, 2, 3,150, '2024-03-01'),  -- Pond 8: Mirror Carp
    
	(9, 15, 2, 2, 250, '2024-03-01'),  -- Pond 9: Nile Tilapia
	(9, 16, 2, 2, 250, '2024-03-04'),  -- Pond 9: Mozambique Tilapia
	(9, 3, 2, 2, 50, '2024-03-10'),  -- Pond 9: Mrigel
    
	(10, 13, 1, 8, 300, '2024-03-01'),  -- Pond 10: Shing

	(11, 8, 3, 2, 0, '2024-03-04'),  -- Pond 11: Bighead Carp
	(11, 9, 3, 2, 50, '2024-03-04'),  -- Pond 11: Common Carp
	(11, 10, 3, 2, 50, '2024-03-06'),  -- Pond 11: Mirror Carp
    
	(12, 12, 3, 3, 0, '2024-03-08'),  -- Pond 12: Magur
	(12, 13, 3, 3, 150, '2024-03-08'),  -- Pond 12: Shing
	(12, 14, 3, 3, 0, '2024-03-08'),  -- Pond 12: African Catfish
	
	(13, 21, 1, 1, 100, '2024-03-04'),  -- Pond 13: Golda
	
	(14, 20, 1, 2, 150, '2024-03-02'),  -- Pond 14: Bagda
    
	(15, 18, 2, 2, 30, '2024-03-01'),  -- Pond 15: Chital
	(15, 19, 2, 2, 200, '2024-03-04')  -- Pond 15: Pabda
GO

SELECT * FROM [Pond Fish Culture]
GO


INSERT INTO Employee (employeeName, designationId, employeePhone, employeeEmail, employeeAddress)
VALUES
    ('Mohammad Rahman', 1, '01712345678', 'mohammad.rahman@fishfarm.com', 'Dhaka, Bangladesh'),
    ('Mohammad Ali', 2, '01756789012', 'mohammad.ali@fishfarm.com', 'Barisal, Bangladesh'),
    ('Abdur Rahim', 2, '01789012345', 'abdur.rahim@fishfarm.com', 'Bogura, Bangladesh'),
    ('Mizanur Rahman', 3, '01723456780', 'mizanur.rahman@fishfarm.com', 'Narsingdi, Bangladesh'),
    ('Shamima Sultana', 4, '01745678902', 'shamima.sultana@fishfarm.com', 'Dhaka, Bangladesh'),
    ('Rabiul Islam', 5, '01756789013', 'rabiul.islam@fishfarm.com', 'Rajshahi, Bangladesh')
GO

SELECT * FROM Employee
Go
-- Sample insert statements for Employee Salary table
INSERT INTO [Employee Salary] (employeeId, designationId, shiftID, Salary)
VALUES
    (1, 1, 4, 25000.00),  
    (2, 2, 1, 12000.00), 
    (3, 2, 2, 12000.00),  
    (4, 3, 3, 10000.00),   
    (5, 4, 4, 20000.00),  
    (6, 5, 4, 16000.00)
    
GO

SELECT * FROM [Employee Salary] 
GO

-- Sample insert statements for Pond Water Quality table
INSERT INTO [Pond Water Quality] (pondId, waterPHlevel, waterTemperature, waterDO, waterAmmoniaLevel, testDate, employeeId)
VALUES
    (1, 7.5, 26, 6.5, 0.1, '2024-04-01', 3),  
    (2, 7.2, 25, 7.0, 0.2, '2024-04-02', 2),  
    (3, 7.8, 27, 6.0, 0.15, '2024-04-03', 2),  
    (4, 7.4, 25.5, 7.2, 0.12, '2024-04-04',3), 
    (5, 7.3, 26, 6.8, 0.2, '2024-04-05', 2),  
    (6, 7.6, 28, 7.1, 0.18, '2024-04-06', 3),  
    (7, 7.2, 27, 6.9, 0.25, '2024-04-07', 2), 
    (8, 7.5, 25, 7.3, 0.1, '2024-04-08', 3), 
    (9, 7.7, 26.5, 7.0, 0.12, '2024-04-09', 2), 
    (10, 7.3, 24, 6.7, 0.3, '2024-04-10', 3),  
    (11, 7.6, 25, 6.9, 0.2, '2024-04-11', 2), 
    (12, 7.5, 26, 7.1, 0.15, '2024-04-12', 3),  
    (13, 7.2, 27, 6.8, 0.2, '2024-04-13', 2),  
    (14, 7.4, 28, 7.2, 0.18, '2024-04-14', 3), 
    (15, 7.8, 29, 7.5, 0.15, '2024-04-15', 2) 
GO
SELECT * FROM	[Pond Water Quality]
GO

INSERT INTO [Fish Feeding] (pondId, feedId, scheduleId, feedingQuantity, feedingDate, employeeId)
VALUES
-- Day 1 Feeding Data
-- Pond 1
(1, 5, 1, 15.0, '2024-03-05', 2),
(1, 1, 3, 15.0, '2024-03-05', 3),
-- Pond 2
(2, 5, 1, 12.5, '2024-03-05', 2),
(2, 3, 3, 14.5, '2024-03-05', 3),
-- Pond 3
(3, 3, 1, 16.0, '2024-03-05', 2),
(3, 5, 3, 16.0, '2024-03-05', 3),
-- Pond 4
(4, 2, 1, 14.5, '2024-03-05', 2),
(4, 3, 3, 16.5, '2024-03-05', 3),
-- Pond 5
(5, 5, 1, 17.0, '2024-03-05', 2),
(5, 2, 3, 17.0, '2024-03-05', 3),
-- Pond 6
(6, 3, 1, 15.5, '2024-03-05', 2),
(6, 2, 3, 17.5, '2024-03-05', 3),
-- Pond 7
(7, 1, 1, 18.0, '2024-03-05', 2),
(7, 2, 3, 17.0, '2024-03-05', 3),
-- Pond 8
(8, 4, 1, 18.5, '2024-03-05', 2),
(8, 3, 3, 14.5, '2024-03-05', 3),
-- Pond 9
(9, 3, 1, 19.0, '2024-03-05', 2),
(9, 5, 3, 18.0, '2024-03-05', 3),
-- Pond 10
(10, 3, 1, 18.5, '2024-03-05', 2),
(10, 5, 3, 15.5, '2024-03-05', 3),
-- Pond 11
(11, 3, 1, 20.0, '2024-03-05', 2),
(11, 5, 3, 20.0, '2024-03-05', 3),
-- Pond 12
(12, 8, 1, 20.5, '2024-03-05', 2),
(12, 4, 3, 25.5, '2024-03-05', 3),
-- Pond 13
(13, 4, 1, 21.0, '2024-03-05', 2),
(13, 5, 3, 21.0, '2024-03-05', 3),
-- Pond 14
(14, 4, 1, 21.5, '2024-03-05', 2),
(14, 2, 3, 22.5, '2024-03-05', 3),
-- Pond 15
(15, 2, 1, 18.0, '2024-03-05', 2),
(15, 5, 3, 22.0, '2024-03-05', 3),

-- Day 2 Feeding Data
-- Pond 1
(1, 5, 1, 15.0, '2024-03-06', 2),
(1, 1, 3, 15.0, '2024-03-06', 3),
-- Pond 2
(2, 5, 1, 12.5, '2024-03-06', 2),
(2, 3, 3, 14.5, '2024-03-06', 3),
-- Pond 3
(3, 3, 1, 16.0, '2024-03-06', 2),
(3, 5, 3, 16.0, '2024-03-06', 3),
-- Pond 4
(4, 2, 1, 14.5, '2024-03-06', 2),
(4, 3, 3, 16.5, '2024-03-06', 3),
-- Pond 5
(5, 5, 1, 17.0, '2024-03-06', 2),
(5, 2, 3, 17.0, '2024-03-06', 3),
-- Pond 6
(6, 3, 1, 15.5, '2024-03-06', 2),
(6, 2, 3, 17.5, '2024-03-06', 3),
-- Pond 7
(7, 1, 1, 18.0, '2024-03-06', 2),
(7, 2, 3, 17.0, '2024-03-06', 3),
-- Pond 8
(8, 4, 1, 18.5, '2024-03-06', 2),
(8, 3, 3, 14.5, '2024-03-06', 3),
-- Pond 9
(9, 3, 1, 19.0, '2024-03-06', 2),
(9, 5, 3, 18.0, '2024-03-06', 3),
-- Pond 10
(10, 3, 1, 18.5, '2024-03-06', 2),
(10, 5, 3, 15.5, '2024-03-06', 3),
-- Pond 11
(11, 3, 1, 20.0, '2024-03-06', 2),
(11, 5, 3, 20.0, '2024-03-06', 3),
-- Pond 12
(12, 8, 1, 20.5, '2024-03-06', 2),
(12, 4, 3, 25.5, '2024-03-06', 3),
-- Pond 13
(13, 4, 1, 21.0, '2024-03-06', 2),
(13, 5, 3, 21.0, '2024-03-06', 3),
-- Pond 14
(14, 4, 1, 21.5, '2024-03-06', 2),
(14, 2, 3, 22.5, '2024-03-06', 3),
-- Pond 15
(15, 2, 1, 18.0, '2024-03-06', 2),
(15, 5, 3, 22.0, '2024-03-06', 3)
GO

SELECT * FROM [Fish Feeding]
GO

-- Treatment for Ichthyophthirius (White Spot Disease)
INSERT INTO [Fish Treatment] 
(fishId, diseaseId, fishDiseaseDiagnosisDate, diseaseTreatmentStartDate, diseaseTreatmentEndDate, diseaseTreatmentCost, fishMortalityRateForFishDisease, employeeId)
VALUES
(1, 6, '2024-05-01', '2024-05-01', '2024-05-06', 500.00, 0.05, 2), -- Rui
(2, 6, '2024-06-01', '2024-06-02', '2024-06-05', 400.00, 0.03, 3), -- Catla
(3, 6, '2024-05-15', '2024-05-16', '2024-05-18', 300.00, 0.02, 2) -- Mrigel
GO
-- Treatment for Aeromonas Disease (Red Sore Disease)
INSERT INTO [Fish Treatment]
(fishId, diseaseId, fishDiseaseDiagnosisDate, diseaseTreatmentStartDate, diseaseTreatmentEndDate, diseaseTreatmentCost, fishMortalityRateForFishDisease, employeeId)
VALUES
(4, 3, '2024-06-10', '2024-06-11', '2024-06-16', 600.00, 0.08, 2), -- Kalbaus
(5, 3, '2024-06-12', '2024-06-12', '2024-06-15', 450.00, 0.07, 3), -- Bata
(6, 3, '2024-06-15', '2024-06-12', '2024-06-17', 500.00, 0.06, 3) -- Grass Carp
GO
SELECT * FROM [Fish Treatment]
GO

-- Treatment for Algae Blooms in multiple ponds
INSERT INTO [Pond Treatment]
(pondId, pondProblemId, pondProblemDiagnosisDate, pondTreatmentStartDate, pondTreatmenteNDDate, pondTreatmentCost, fishMortalityRateForPondProblem, employeeId)
VALUES
(1, 2, '2024-04-01', '2024-04-02', '2024-04-07', 1000.00, 0.02, 2), -- Pond 1 treatment  by Employee 2
(3, 2, '2024-04-02', '2024-04-03', '2024-04-08', 1200.00, 0.03, 3), -- Pond 3 treatment by Employee 3
(5, 2, '2024-06-05', '2024-04-06', '2024-04-12', 1500.00, 0.01, 3) -- Pond 5 treatment  by Employee 3
GO

SELECT * FROM [Pond Treatment]
GO

-- Insert Harvest Data
INSERT INTO Harvest (pondId,fishId,harvestDate, harvestQuantity)
VALUES
-- Harvest for Pond 1, Rui
(1,1, '2024-10-01', 1500), 
-- Harvest for Pond 2, Catla
(2, 2,'2024-10-03', 900),  
-- Harvest for Pond 3, Mrigel
(3, 3,'2024-10-05', 800),  
-- Harvest for Pond 4, Kalbaus
(4, 4, '2024-10-07', 4500), 
-- Harvest for Pond 5, Bata
(5, 5, '2024-10-09', 700), 
-- Harvest for Pond 6, Rui, Catla, Mrigel (Polyculture)
(6, 1,'2024-10-11', 1200), 
(6, 2,'2024-10-11', 1500), 
(6, 3,'2024-10-11', 500),
-- Harvest for Pond 7,-- Silver Carp, Bighead Carp, Common Carp (Composite)
(7, 7, '2024-10-13', 1500), 
(7, 8, '2024-10-13', 1500),
(7, 9, '2024-10-13', 700),
-- Harvest for Pond 8, Grass Carp, Silver Carp, Mirror Carp
(8,6, '2024-10-15', 800), 
(8,7, '2024-10-15', 700), 
(8,10, '2024-10-15', 700), 
-- Harvest for Pond 9, Tilapia and Mrigel (Polyculture)
(9, 12, '2024-10-17', 2300), 
(9, 15, '2024-10-17', 2000), 
-- Harvest for Pond 10, Shing
(10,13, '2024-10-19', 600), 
-- Harvest for Pond 11, Bighead Carp, Common Carp, Mirror Carp
(11,8,'2024-10-21', 500), 
(11,9,'2024-10-21', 1000), 
(11,10,'2024-10-21', 500), 
-- Harvest for Pond 12, Magur, Shing, African Catfish
(12,12, '2024-10-23', 800), 
(12,13, '2024-10-23', 600),
(12,14, '2024-10-23', 750),
-- Harvest for Pond 13, -- Golda
(13, 21,'2024-10-25', 1600), 
-- Harvest for Pond 14, -- Bagda
(14,20, '2024-10-27', 1500), 
-- Harvest for Pond 15, Chital, Pabda
(15, 18,'2024-10-29', 500),
(15, 19,'2024-10-29', 300) 
GO

SELECT * FROM Harvest
Go

INSERT INTO [Fish Sales] (harvestId, buyerId, fishSalesQuantity, unitSalesPrice, discount)
VALUES
-- Sales for Harvest 1: Pond 1
(1, 1, 1500, 250.00, 0.05), 
-- Sales for Harvest 2: Pond 2
(2, 2, 900, 260.00, 0.03), 
-- Sales for Harvest 3: Pond 3
(3, 3, 800, 240.00, 0.00), 
-- Sales for Harvest 4: Pond 4
(4, 4, 4500, 220.00, 0.07), 
-- Sales for Harvest 5: Pond 5
(5, 5, 700, 280.00, 0.02), 
-- Sales for Harvest 6: Pond 6
(6, 6, 1200, 250.00, 0.04), 
(7, 4, 1500, 280.00, 0.04),
(8, 5, 500, 230.00, 0.04),
-- Sales for Harvest 7: Pond 7
(9, 7, 1000, 225.00, 0.05), 
(9, 5, 500, 230.00, 0.05), 
(10, 8, 1200, 260.00, 0.05), 
(10, 9, 300, 250.00, 0.05), 
(11, 7, 700, 225.00, 0.05), 
-- Sales for Harvest 8: Pond 8
(12, 6, 800, 235.00, 0.00), 
(13, 3, 700, 220.00, 0.00), 
(14, 1, 1500, 200.00, 0.00), 
(14, 5, 800, 230.00, 0.00), 

-- Sales for Harvest 9: Pond 9
(15, 7, 1300, 350.00, 0.06),
(15, 6, 1000, 380.00, 0.06),
(16, 9, 2000, 180.00, 0.06),
-- Sales for Harvest 10: Pond 10
(17, 1, 600, 450.00, 0.01),
-- Sales for Harvest 11: Pond 11
(18, 1, 500, 230.00, 0.02), 
(19, 4, 1000, 220.00, 0.02),
(20, 7, 500, 200.00, 0.02),
-- Sales for Harvest 12: Pond 12
(21, 6, 800, 300.00, 0.04), 
(22, 6, 600, 480.00, 0.04),
(23, 6, 700, 2800.00, 0.04),
-- Sales for Harvest 13: Pond 13
(24, 4, 1000, 800.00, 0.05),
(24, 10, 600, 850.00, 0.05),
-- Sales for Harvest 14: Pond 14
(25, 8, 1500, 700.00, 0.00),
-- Sales for Harvest 15: Pond 15
(26, 5, 500, 650.00, 0.06), 
(27, 9, 300, 350.00, 0.06)
GO
SELECT * FROM  [Fish Sales]
GO

/*
==============================  SECTION 02  ==============================
					INSERT DATA THROUGH STORED PROCEDURE
==========================================================================
*/
EXEC spInsertEmployee 'Korim Hossain',2,'01475823694','karim@gmail.com','Dhaka,Bangladesh'
EXEC spInsertEmployee 'Mahmudur Rahman',3, '01734567891', 'mahmudur.rahman@fishfarm.com', 'Khulna, Bangladesh'
GO
SELECT * FROM Employee
GO

--============== INSERT DATA THROUGH STORED PROCEDURE WITH AN OUTPUT PARAMETER ============--
DECLARE @fishSalesId INT
EXEC spInsertFishSales 1,1,'200.00','230.00','.02','2024-12-05',@fishSalesId OUTPUT  
PRINT 'The New Sales Id is: ' +STR(@fishSalesId)
GO


-- insert data with relation

INSERT INTO [Fish Layer] 
VALUES
--Surface Layer
	(1,2),
	(1,6),
	(1,7),
	(1,8),
	(1,15),
	(1,16),
	(1,20),
--Middle Layer
	(2,1),
	(2,2),
	(2,4),
	(2,5),
	(2,8),
	(2,9),
	(2,10),
	(2,11),
	(2,15),
	(2,16),
	(2,17),
	(2,18),
	(2,19),
	(2,21),
--Bottom Layer
	(3,3),
	(3,12),
	(3,13),
	(3,14)
GO

SELECT * FROM [Fish Layer]
GO
--============== INSERT DATA USING SEQUENCE VALUE ============--

INSERT INTO Rating (RatingId, Rate, cultureSystemId)
VALUES 
    (NEXT VALUE FOR seqNum, '5', 8),  -- Example: Excellent
    (NEXT VALUE FOR seqNum, '4.5', 3),  -- Example: Good
    (NEXT VALUE FOR seqNum, '2', 2),  -- Example: Average
    (NEXT VALUE FOR seqNum, '1', 1)  -- Example: Below Average
GO
SELECT * FROM  Rating
GO



/*
==============================  SECTION 03  ==============================
			UPDATE DELETE DATA THROUGH STORED PROCEDURE
==========================================================================
*/


--============== UPDATE DATA THROUGH STORED PROCEDURE ============--

-- STORED PROCEDURE for update Buyer Information
EXEC spUpdateBuyer 5,'01811223355','Dhaka, Bangadesh','khaled@gmail.com'
EXEC spUpdateBuyer 7,'01811223395','Chadpur, Bangadesh','jamil@gmail.com'
GO

SELECT * FROM Buyer
GO
--============== DELETE DATA THROUGH STORED PROCEDURE ============--

-- STORED PROCEDURE for Delete Employee 
EXEC spDeleteEmployee 9
GO

SELECT * FROM Employee
GO

/*
==============================  SECTION 04  ==============================
					INSERT UPDATE DELETE DATA THROUGH VIEW
==========================================================================
*/

--============== INSERT DATA through view ============--

INSERT INTO vFishTreatment(fishId,diseaseId,fishDiseaseDiagnosisDate,
 diseaseTreatmentStartDate ,diseaseTreatmentEndDate,diseaseTreatmentCost,
fishMortalityRateForFishDisease,employeeId) Values(4,2,'2024-05-01','2024-05-02','2024-05-05','1000','0.05',2)
Go
SELECT * FROM vFishTreatment
GO

--============== UPDATE DATA through view ============--
UPDATE vFishTreatment
SET diseaseTreatmentCost='1200'
WHERE fishTreatmentId=7
GO

SELECT * FROM vFishTreatment
GO
--============== DELETE DATA through view ============--
DELETE FROM vFishTreatment
WHERE fishTreatmentId=6
GO
SELECT * FROM vFishTreatment
GO

/*
==============================  SECTION 05  ==============================
						RETREIVE DATA USING FUNCTION
==========================================================================
*/

-- A Scalar Function to get Current Year Total Net Sales

SELECT dbo.fnCurrentYearFishSales() AS 'Current Year Fish Net Sales'
GO

-- A Scalar Function to get Current Year Total Feeding Cost

GO
SELECT dbo.fnCurrentYearFeedingCost() AS 'Current Year Feeding Cost'
GO

-- A Inline Table Valued Function to get monthly Fish total sales, discount & net sales using two parameter @year & @month

SELECT * from fnCurrentMonthlyFishSales(2024,12 )
GO
-- Function to get monthly sales details using two parameter @year & @month

SELECT * FROM fnFishSalesDetails(2024,12)
GO

/*
==============================  SECTION 06  ==============================
							   TEST TRIGGER
==========================================================================
*/
--============== FOR/AFTER TRIGGER ON TABLE ============--

-- EX - 01
-- INSERT DATA IN Fish Feeding TABLE and automatically update feed Quantity in feed buy table
SELECT * FROM [Fish Feeding]
SELECT * FROM [Feed Buy]
GO
INSERT INTO [Fish Feeding](feedId,feedingQuantity,feedingDate) VALUES (5, 10,'2024-5-06')


/*
==============================  SECTION 07  ==============================
								  QUERY
==========================================================================
*/


--============== 7.01 A SELECT STATEMENT TO KNOW CULTURABLE FISH LISH FROM A TABLE ============--

SELECT * FROM Fish
GO

--============== 7.02 A SELECT STATEMENT TO FISH TREATEMENT INFORMATION FROM A VIEW  ============--

SELECT * FROM vFishTreatment
GO


--============== 7.03 SELECT INTO > SAVE BUYER LIST TO A NEW TEMPORARY TABLE ============--

SELECT *  INTO #BuyerList
FROM Buyer
GO

SELECT * FROM #BuyerList
GO

--============== 7.04 IMPLICIT JOIN WITH WHERE BY CLAUSE, ORDER BY CLAUSE ============--

-- TO KNOW FISH NAME AND THEIR BUYING QUANTITY REQUIRETMENT

SELECT fishLocalName, Quantity, unitFishPrice FROM Fish, [Fish Seed Buy]
WHERE Fish.fishId=[Fish Seed Buy].fishId
ORDER BY fishLocalName ASC
GO


--============== 7.05 INNER JOIN WITH GROUP BY CLAUSE ============--

-- TO KNOW HARVESR AND THERE SALES PRICE

SELECT f.fishLocalName,h.harvestQuantity,fs.fishSalesQuantity,fs.unitSalesPrice
FROM Fish AS f
INNER JOIN Harvest AS h ON f.fishId=h.fishId
INNER JOIN [Fish Sales] fs ON h.harvestId=fs.harvestId
GO


--============== 7.06 OUTER JOIN ============--

SELECT f.fishLocalName,fd.diseaseName,fd.diseaseTreatmentMethod_1,ft.diseaseTreatmentCost
FROM Fish AS f
LEFT JOIN [Fish Treatment] AS ft ON f.fishId=ft.fishId
RIGHT JOIN [Fish Disease] AS fd ON ft.diseaseId=fd.diseaseId
GO


--============== 7.07 CROSS JOIN ============--

SELECT * FROM Employee AS e
CROSS JOIN [Employee Designation] 
GO

--============== 7.08 TOP CLAUSE WITH TIES ============--

SELECT TOP 10 WITH TIES P.pondNo,h.harvestQuantity FROM Harvest AS h
INNER JOIN Pond AS p ON h.pondId=p.pondId
ORDER BY pondNo
GO


--============== 7.09 DISTINCT ============--
SELECT DISTINCT P.pondNo,h.harvestQuantity FROM Harvest AS h
INNER JOIN Pond AS p ON h.pondId=p.pondId
ORDER BY pondNo
GO

--============== 7.10 COMPARISON, LOGICAL(AND OR NOT) & BETWEEN OPERATOR ============--

SELECT * FROM [Fish Sales] 
WHERE buyerId=5
AND salesdate BETWEEN '2024-06-01' AND '2024-12-31'
AND NOT harvestId=14
AND fishSalesQuantity>500
OR netSalesPrice>10000
GO

--============== 7.11 LIKE, IN, NOT IN, OPERATOR & IS NULL/IS NOT NULL CLAUSE ============--

SELECT * FROM Employee
WHERE employeeName LIKE '%M%'
AND designationId NOT IN(2,3)
AND employeeEmail IS NOT NULL
GO

--============== 7.12 OFFSET FETCH ============--

-- OFFSET 5 ROWS

SELECT * FROM Harvest
ORDER BY harvestId
OFFSET 5 ROWS
GO

-- OFFSET 10 ROWS AND GET NEXT 5 ROWS

SELECT * FROM Harvest
ORDER BY harvestId
OFFSET 10 ROWS
FETCH NEXT 5 ROWS ONLY
GO

--============== 7.13 UNION ============--

SELECT * FROM [Fish Sales]
WHERE harvestId IN (1,3,5)

UNION

SELECT * FROM [Fish Sales]
WHERE harvestId IN (5,8,7,9,6)
GO

--============== 7.14 EXCEPT INTERSECT ============--

-- EXCEPT
SELECT * FROM employee

EXCEPT

SELECT * FROM employee
WHERE designationId=2
GO

--INTERSECT

SELECT * FROM employee

INTERSECT

SELECT * FROM employee
WHERE designationId=2
GO

--============== 7.15 AGGREGATE FUNCTION ============--
SELECT	COUNT(*) 'Total Sales Count',
		SUM(netSalesPrice) 'Total Sales Price',
		AVG(netSalesPrice) 'Average Sale Price',
		MIN(netSalesPrice) 'MIN Sale Price',
		MAX(netSalesPrice) 'MAX Discount'
FROM [Fish Sales]
GO

--============== 7.16 AGGREGATE FUNCTION WITH GROUP BY & HAVING CLAUSE ============--

SELECT	fishSaleId,
		SUM(netSalesPrice) 'Total Sales Price',
		AVG(netSalesPrice) 'Average Sale Price',
		MIN(netSalesPrice) 'MIN Sale Price',
		MAX(netSalesPrice) 'MAX Discount'
FROM [Fish Sales]
GROUP BY (fishSaleId)
HAVING SUM(netSalesPrice)>300000
GO

--============== 7.17 ROLLUP & CUBE OPERATOR ============--

--ROLLUP
SELECT	fishSaleId, fishSalesQuantity,
		SUM(netSalesPrice) 'Total Sales Price',
		AVG(netSalesPrice) 'Average Sale Price',
		MIN(netSalesPrice) 'MIN Sale Price',
		MAX(netSalesPrice) 'MAX Discount'
FROM [Fish Sales]
GROUP BY ROLLUP (fishSaleId,fishSalesQuantity)
ORDER BY fishSalesQuantity DESC
GO

-- CUBE
SELECT	fishSaleId, fishSalesQuantity,
		SUM(netSalesPrice) 'Total Sales Price',
		AVG(netSalesPrice) 'Average Sale Price',
		MIN(netSalesPrice) 'MIN Sale Price',
		MAX(netSalesPrice) 'MAX Discount'
FROM [Fish Sales]
GROUP BY CUBE (fishSaleId,fishSalesQuantity)
ORDER BY fishSalesQuantity DESC
GO
--============== 7.18 GROUPING SETS ============--

SELECT	fishSaleId, fishSalesQuantity,
		SUM(netSalesPrice) 'Total Sales Price',
		AVG(netSalesPrice) 'Average Sale Price',
		MIN(netSalesPrice) 'MIN Sale Price',
		MAX(netSalesPrice) 'MAX Discount'
FROM [Fish Sales]
GROUP BY GROUPING SETS (fishSaleId,fishSalesQuantity)
ORDER BY fishSalesQuantity DESC
GO

--============== 7.19 SUB-QUERIES============--


--A subquery to findout BUYER who have not BUY FISH

SELECT * FROM Buyer
WHERE buyerId NOT IN (SELECT buyerId FROM [Fish Sales])
GO


--============== 7.20 EXISTS ============--

SELECT * FROM Buyer
WHERE NOT EXISTS
				(SELECT * FROM [Fish Sales]
					WHERE Buyer.buyerId=[Fish Sales].buyerId)
GO



--============== 7.21 CTE ============--

-- A CTE TO GET MAXIMUM FISH SALES

WITH MaximamFishSales
AS
(
	SELECT fishSaleId, MAX(netSalesPrice) AS MaxmumFishSales FROM [Fish Sales]
	GROUP BY fishSaleId
)
SELECT * FROM MaximamFishSales
GO



--============== 7.22 BUILT IN FUNCTION ============--

-- Get current date and time

SELECT GETDATE()
GO

-- GET STRING LENGTH

SELECT employeeId, LEN(employeeName) 'Name Length' FROM employee
GO

-- CONVERT DATA USING CAST()

SELECT fishSaleId,CAST(unitSalesPrice AS decimal(8,2))AS DecimalNumber
FROM [Fish Sales]
GO

-- CONVERT DATA USING CONVERT()

SELECT fishSaleId,CONVERT(VARCHAR,CAST(salesdate AS datetime),107) AS VarcharDate
FROM [Fish Sales]
GO

-- CONVERT DATA USING TRY_CONVERT()
SELECT TRY_CONVERT(FLOAT, fishLocalName, 1) AS ReturnNull FROM Fish
GO

-- GET DIFFERENCE OF DATES

SELECT  DATEDIFF(DAY,fishDiseaseDiagnosisDate,diseaseTreatmentEndDate) AS TratmentDay
FROM [Fish Treatment]
GO

-- GET A MONTH NAME
SELECT  DATEDIFF(MONTH,pp.PondPreparationDate,h.harvestDate) AS TratmentDay
FROM [Pond Preparation] AS pp
INNER JOIN Harvest AS h ON PP.pondId=h.pondId
GO

--============== 7.23 CASE ============--

SELECT e.employeeName,
es.Salary,

	CASE 
		WHEN (es.Salary >25000) THEN 'Great Salary'
		WHEN (es.Salary >=20000) THEN 'Good Salary'
		WHEN (es.Salary < 20000) THEN 'Poor Salary'
END AS 'Status'
FROM Employee AS e 
INNER JOIN [Employee Salary] AS es ON e.employeeId=es.employeeId
GO


--============== 7.24 IIF ============--
SELECT e.employeeName,
es.Salary,
	IIF((es.Salary >=25000),'Great Salary','Good Salary') AS 'Status'
FROM Employee AS e 
INNER JOIN [Employee Salary] AS es ON e.employeeId=es.employeeId
GO


--============== 7.25 COALESCE & ISNULL ============--

SELECT
COALESCE(feedingDate,GETDATE()) AS FeedingDate
FROM [Fish Feeding]
GO

SELECT 
ISNULL(harvestDate, GETDATE()) AS HarvestDate
FROM Harvest
GO

--============== 7.26 WHILE ============--

	DECLARE @counter int
	SET @counter = 0

	WHILE @counter < 20

	BEGIN
	  SET @counter = @counter + 1
	  INSERT INTO Rating(RatingId, Rate) VALUES((NEXT VALUE FOR [dbo].seqNum), NULL)
	END

	SELECT * FROM Rating
GO

--============== 7.27 GROPING FUNCTION ============--

SELECT 
CASE
	WHEN GROUPING(cs.cultureSystemName)=1 THEN 'ALL'
	ELSE cs.cultureSystemName
END 'Culture System Name',
CASE
	WHEN GROUPING(f.fishLocalName)=1 THEN 'ALL'
	ELSE f.fishLocalName
END 'fishLocalName'
FROM [Culture System] AS cs
INNER JOIN [Pond Fish Culture] AS pfc ON cs.cultureSystemId=pfc.cultureSystemId
INNER JOIN Fish AS f ON pfc.fishId=f.fishId
GROUP BY ROLLUP (cs.cultureSystemName,f.fishLocalName)
GO


--============== 7.28 RANKING FUNCTION ============--

SELECT 
	RANK() OVER(ORDER BY fishSaleId) AS 'Rank',
	DENSE_RANK() OVER(ORDER BY fishSaleId) AS 'Dense_Rank',
	NTILE(3) OVER(ORDER BY fishSaleId) AS 'NTILE',
	fishSaleId,
	fishSalesQuantity,
	netSalesPrice
FROM [Fish Sales]

--============== 7.29 IF ELSE & PRINT ============--
DECLARE @totalSales MONEY
SELECT @totalSales = SUM((netSalesPrice))
FROM [Fish Sales]
WHERE YEAR(salesdate) = YEAR(GETDATE())
IF @totalSales > 1000000
	BEGIN
		PRINT 'Great ! The sales is greater than target in this year !!'
	END
ELSE
	BEGIN
		PRINT 'Didn''t Reached the goal !'
	END
GO
--============== 7.30 TRY CATCH ============--
BEGIN TRY
	DELETE FROM Rating
	PRINT 'SUCCESSFULLY DELETED'
END TRY

BEGIN CATCH
		DECLARE @Error VARCHAR(200) = 'Error' + CONVERT(varchar, ERROR_NUMBER(), 1) + ' : ' + ERROR_MESSAGE()
		PRINT (@Error)
END CATCH
GO
Select * from Rating
--============== 7.31 GOTO ============--

DECLARE @HarvestQuantity INT
SET @HarvestQuantity = 0

WHILE @HarvestQuantity <= 10
	BEGIN
	   IF @HarvestQuantity = 2
		  GOTO printMsg
	   SET @HarvestQuantity =@HarvestQuantity + 1

	   	IF @HarvestQuantity = 9
		  GOTO printMsg2
	   SET @HarvestQuantity = @HarvestQuantity + 1
	END
printMsg:
   PRINT 'Harvest Quantity 2'
printMsg2:
   PRINT 'Harvest Quantity 9'
GO

--============== 7.32 WAITFOR ============--
PRINT 'Assalamo Alaikon'
WAITFOR DELAY '00:00:03'
PRINT 'GOOD LUCK'
GO

--============== 7.33 SYSTEM STORED PROCEDURE(sp_helptext) TO GET UNENCRYPTED STORED PROCEDURE SCRIPT  ============--

EXEC sp_helptext spDeleteEmployee
GO

--============== 7.34 TRANSACTION WITH SAVE POINT  ============--

SELECT * INTO #Harvest
FROM Harvest
GO

SELECT * FROM #Harvest
GO

BEGIN TRANSACTION
	DELETE FROM #Harvest WHERE harvestId = 5
	SAVE TRANSACTION tran1
		DELETE FROM #Harvest WHERE harvestId = 6
		SAVE TRANSACTION tran2
			DELETE FROM #Harvest WHERE harvestId = 7
			SAVE TRANSACTION tran3

			SELECT * FROM #Harvest

		ROLLBACK TRANSACTION tran2
		SELECT * FROM #Harvest
	ROLLBACK TRANSACTION tran1
	SELECT * FROM #Harvest
COMMIT TRANSACTION
GO

--------------------------------------------------------------------------------

