/* Session 08: SQL Server SELECT, XML, and XML Schema Collections */

------------------------------------------------------------
-- Basic SELECT examples (no FROM)
------------------------------------------------------------
Select LEFT('International',5) as [First 5 Characters];
Select Right('International',7) as [Last 7 Characters];
select (7 + 5) as [Sum of 7 and 5];

------------------------------------------------------------
-- Sample table queries (AdventureWorks reference)
------------------------------------------------------------
USE AdventureWorks2022;
GO

select * from HumanResources.Employee;

select locationid, costrate from Production.Location;

select [Name], countryregioncode from Sales.SalesTerritory;

select [Name] + ' :' + [countryregioncode] + ' -->' + [group] 
as [Country Region and Code]
from Sales.SalesTerritory;

------------------------------------------------------------
-- Database setup
------------------------------------------------------------
USE Cust_db_adse2509;
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Person')
BEGIN
    EXEC('CREATE SCHEMA Person');
END
GO

------------------------------------------------------------
-- Table with XML column
------------------------------------------------------------
IF NOT EXISTS (
    SELECT 1 FROM sys.tables t
    JOIN sys.schemas s ON t.schema_id = s.schema_id
    WHERE t.name = 'PhoneBilling' AND s.name = 'Person'
)
BEGIN
    CREATE TABLE Person.PhoneBilling
    (
        Bill_ID int PRIMARY KEY,
        MobileNumber bigint UNIQUE,
        CallDetails XML
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM Person.PhoneBilling WHERE Bill_ID = 100)
BEGIN
    INSERT INTO Person.PhoneBilling
    VALUES
    (100, 9833276605, 
    '<info>
        <call>Local</call>
        <duration>45 Minutes</duration>
        <charges>200</charges>
    </info>');
END

SELECT calldetails FROM Person.PhoneBilling;

------------------------------------------------------------
-- XML variable example
------------------------------------------------------------
DECLARE @xmlVar XML;
SET @xmlVar = '<Employee name="Ciku"/>';
SELECT @xmlVar AS [Contents of xml variable "@xmlVar"];

------------------------------------------------------------
-- XML SCHEMA COLLECTION
------------------------------------------------------------
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.xml_schema_collections 
    WHERE name = 'CricketSchemaCollection'
)
BEGIN
    EXEC('
    CREATE XML SCHEMA COLLECTION CricketSchemaCollection
    AS N''
    <xsd:schema xmlns:xsd="http://www.w3.org/2001/XMLSchema">
      <xsd:element name="MatchDetails">
        <xsd:complexType>
          <xsd:sequence>
            <xsd:element name="Team" minOccurs="0" maxOccurs="unbounded">
              <xsd:complexType>
                <xsd:attribute name="country" type="xsd:string" />
                <xsd:attribute name="score" type="xsd:string" />
              </xsd:complexType>
            </xsd:element>
          </xsd:sequence>
        </xsd:complexType>
      </xsd:element>
    </xsd:schema>''
    ');
END
GO

------------------------------------------------------------
-- Table using typed XML
------------------------------------------------------------
IF NOT EXISTS (
    SELECT 1 FROM sys.tables WHERE name = 'CricketTeam'
)
BEGIN
    CREATE TABLE CricketTeam
    (
        TeamID INT IDENTITY NOT NULL,
        TeamInfo XML(CricketSchemaCollection)
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM CricketTeam WHERE TeamID = 1)
BEGIN
    INSERT INTO CricketTeam (TeamInfo)
    VALUES
    (
    '<MatchDetails>
        <Team country="Australia" score="355"></Team>
        <Team country="Zimbabwe" score="475"></Team>
        <Team country="England" score="200"></Team>
    </MatchDetails>'
    );
END

------------------------------------------------------------
-- XML queries
------------------------------------------------------------
DECLARE @team XML(CricketSchemaCollection);
SET @team = '<MatchDetails><Team country="Australia"></Team></MatchDetails>';
SELECT @team AS Team;

-- Check existence
SELECT TeamID
FROM CricketTeam
WHERE TeamInfo.exist('/MatchDetails/Team') = 1;

-- Query XML nodes
SELECT TeamInfo.query('/MatchDetails/Team') AS info
FROM CricketTeam;

-- Extract attribute value
SELECT TeamInfo.value('(/MatchDetails/Team/@score)[1]', 'varchar(20)') AS Score
FROM CricketTeam
WHERE TeamID = 1;