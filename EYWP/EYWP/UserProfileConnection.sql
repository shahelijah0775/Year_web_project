CREATE TABLE [dbo].[userProfileTbl]
(
    [uName] VARCHAR(50) NOT NULL PRIMARY KEY,
    [fName] VARCHAR(50) NOT NULL,
    [lName] VARCHAR(50) NOT NULL,
    [email] VARCHAR(255) NOT NULL,
    [gender] VARCHAR(10) NOT NULL,
    [city] VARCHAR(50) NOT NULL,
    [yearBorn] INT NOT NULL,
    [prefix] INT NOT NULL,
    [phone] INT NOT NULL,
    [writtenEssays] INT NOT NULL,
    [averageScore] DECIMAL(2) NOT NULL,
    [lastScore] DECIMAL(2) NOT NULL
)