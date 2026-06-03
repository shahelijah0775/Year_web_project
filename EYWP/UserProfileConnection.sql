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
INSERT INTO [dbo].[userProfileTbl] (uName, fName, lName, email, gender, city, yearBorn, prefix, phone, writtenEssays, averageScore, lastScore) VALUES ('user12344321', 'Ilya', 'Zhuchenko', 'zhuchenko.ilya.v@gmail.com', 'male', 'Herzliya', 1988, 055, 5555555, 0, 0.00, 0.00);