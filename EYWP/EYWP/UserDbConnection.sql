CREATE TABLE  [dbo].[usersTbl] 
(
    uName VARCHAR(50) PRIMARY KEY NOT NULL,
    fName VARCHAR(50) NOT NULL,
    lName VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    city VARCHAR(50) NOT NULL,
    yearBorn INT NOT NULL,
    prefix INT NOT NULL,
    phone INT NOT NULL,
    pwd VARCHAR(255) NOT NULL
)
                   