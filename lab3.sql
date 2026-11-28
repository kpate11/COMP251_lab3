
-- The below is the Forward Engineering from the Modeling Tool in Workbench

/*

-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema lab3
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema lab3
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `lab3` DEFAULT CHARACTER SET utf8 ;
USE `lab3` ;

-- -----------------------------------------------------
-- Table `lab3`.`CLIENT`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lab3`.`CLIENT` (
  `clientID` INT NOT NULL AUTO_INCREMENT,
  `client_name` VARCHAR(55) NOT NULL,
  `client_address` VARCHAR(55) NOT NULL,
  `client_age` INT NOT NULL,
  PRIMARY KEY (`clientID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `lab3`.`POLICY`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lab3`.`POLICY` (
  `policyID` INT NOT NULL AUTO_INCREMENT,
  `policyType` VARCHAR(55) NOT NULL,
  `policyTerm` VARCHAR(45) NOT NULL,
  `policyLimits` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`policyID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `lab3`.`POLICY_LIST`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lab3`.`POLICY_LIST` (
  `CLIENT_clientID` INT NOT NULL,
  `POLICY_policyID` INT NOT NULL,
  INDEX `fk_CLIENT_has_POLICY_CLIENT_idx` (`POLICY_policyID` ASC) VISIBLE,
  INDEX `fk_POLICY_has_CLIENT_POLICY_idx` (`CLIENT_clientID` ASC) VISIBLE,
  PRIMARY KEY (`CLIENT_clientID`, `POLICY_policyID`),
  CONSTRAINT `fk_CLIENT_has_POLICY_CLIENT`
    FOREIGN KEY (`POLICY_policyID`)
    REFERENCES `lab3`.`POLICY` (`policyID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_POLICY_has_CLIENT_POLICY`
    FOREIGN KEY (`CLIENT_clientID`)
    REFERENCES `lab3`.`CLIENT` (`clientID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

*/

-- 1. Write the SQL command to list all clients and all the columns pertaining to a client. The intended output is below.

INSERT INTO lab3.client (client_name, client_address, client_age)
VALUES
('James Clark', '1001 Plymouth Ave', 38),
('Leah Nicole', '2401 Chicago Ave. #212', 36),
('Silas Alexander', '5012 Humboldt Lane', 22),
('Noah Charles', '501 College Ave.', 25),
('Chris Isaac', '228 e, 149th st.', 37),
('Noah Charles', '501 College Ave.', 25),
('Brittney Owens', '321 Thursday Ave.', 42),
('Kurt Douglas', '123 Mt. Glenwood', 58),
('Areta Farries', '789 Touy Ave.', 62),
('Jessica Daniel', '698 Featherstone', 47),
('Gary Moore', '698 Featherstone', 48),
('Elnora Daniel', '698 Featherstone', 61),
('Daniel Moore', '698 Featherstone', 22),
('Cheryl Pearson', '228 e, 149th st.', 67);

-- I am checking to see that everything worked and it looks like it did. 

SELECT * 
FROM lab3.client;

-- 2. Write the SQL command to change client Chris Isaac to Chris Pearson. No output for this command

UPDATE lab3.client
SET client_name = 'Chris Pearson'
WHERE clientID = 5;

-- I am checking to see that everything worked and it looks like it did. 

SELECT * 
FROM lab3.client;

-- 3. Write the SQL command to display all policies that have a policy type of 'Home'.

SELECT * 
FROM lab3.policy
WHERE policyType = 'Home';

-- I think I am supposed to insert the data into policy first.

INSERT INTO lab3.policy (policyType, policyTerm, policyLimits)
VALUES
('Home', 'yearly', 100000),
('Home', 'yearly', 250000),
('Home', 'yearly', 500000),
('Home', 'yearly', 1000000),
('Home', '6-month', 100000),
('Home', '6-month', 250000),
('Home', '6-month', 500000),
('Home', '6-month', 1000000),
('Car', 'yearly', 60000),
('Car', 'yearly', 120000),
('Car', '6-month', 60000),
('Car', '6-month', 120000);

SELECT * 
FROM lab3.policy
WHERE policyType = 'Home';

-- I am also inserting the policy_list data

INSERT INTO lab3.policy_list (CLIENT_clientID, POLICY_policyID)
VALUES
(2, 1),
(9, 1),
(13, 1),
(2, 4),
(5, 4),
(8, 5),
(14, 6),
(11, 7),
(1, 8),
(3, 8),
(7, 9),
(1, 10),
(3, 10),
(7, 10),
(10, 10),
(6, 11),
(4, 12);

-- 4. Write the SQL command to display all columns for policies that have yearly terms

SELECT * 
FROM lab3.policy
WHERE policyTerm = 'yearly';

-- 5. 5. Write the SQL command that displays the client name, address, and age sorted
-- by age in descending order in the figure below

SELECT client_name, client_address, client_age
FROM lab3.client
ORDER BY client_age DESC;

-- 6. Write the SQL command that calculates the average age of all clients

SELECT AVG(client_age) AS Average_Age
FROM lab3.client;

-- 7. Write the SQL command that lists the name and age of clients who are between the ages of 22 and 40

SELECT client_name, client_age
FROM lab3.client
WHERE client_age BETWEEN 22 AND 40; 

-- 8. Write the SQL command that lists all home policies that have a policy limit less than or equal to $250,000.
SELECT *
FROM lab3.policy
WHERE policylimits <= 250000
	AND policyType = 'Home';

-- 9. Write the SQL command that lists the client's name and address for all addresses that contain 'Featherstone' and order by age in ascending order.

SELECT client_name, client_address
FROM lab3.client
WHERE client_address LIKE '%Featherstone%'
ORDER BY client_age ASC;

-- 10. Write the SQL command that lists the name, address, and age of clients who are age 35 and above and whose address contains the number 8

SELECT client_name, client_address, client_age
FROM lab3.client
WHERE client_age >= 35
  AND client_address LIKE '%8%';

-- 11.  Write the SQL command that returns the total # of policies offered
SELECT COUNT(policyID) AS Total_Count
FROM lab3.policy;

-- 12.  Write the SQL command that returns the policy type and the total count of policies by type
SELECT policyType, COUNT(policyID) as 'Count of Policies'
FROM lab3.policy
group by policyType;



-- 13. Write the SQL command that returns the youngest and oldest client
SELECT MIN(client_age) AS 'Youngest Client',
       MAX(client_age) AS 'Oldest Client'
FROM lab3.client;

-- 14. Write the SQL command that lists all clients that have a home insurance policy
SELECT  c.*, pl.*
FROM lab3.client c
JOIN lab3.policy_list pl ON c.clientID = pl.CLIENT_clientID
JOIN lab3.policy p ON pl.POLICY_policyID = p.policyID
WHERE p.policyType = 'Home'
ORDER BY C.CLIENTID;

-- 15. Write the SQL command that lists all of the instances of a policy where the client ID is equal to #2
SELECT pl.CLIENT_clientID, p.*
FROM lab3.policy_list pl
JOIN lab3.policy p ON pl.POLICY_policyID = p.policyID
WHERE pl.CLIENT_clientID = 2;

-- 16. EC  - List all clients along with their respective policies.
SELECT *
FROM lab3.client c
JOIN lab3.policy_list pl ON c.clientID = pl.CLIENT_clientID
JOIN lab3.policy p ON pl.POLICY_policyID = p.policyID
ORDER BY clientID;













