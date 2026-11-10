/*
    College Event Management System - database setup
    Run this script against the database attached by this project.
    It creates only the tables required by this application when they do not exist.
*/
IF OBJECT_ID('dbo.Students', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Students
    (
        StudentId NVARCHAR(50) NOT NULL PRIMARY KEY,
        FullName NVARCHAR(100) NOT NULL,
        Username NVARCHAR(50) NOT NULL UNIQUE,
        Email NVARCHAR(254) NOT NULL UNIQUE,
        Phone NVARCHAR(20) NOT NULL,
        DateOfBirth DATE NOT NULL,
        Gender NVARCHAR(30) NOT NULL,
        Department NVARCHAR(100) NOT NULL,
        Address NVARCHAR(500) NOT NULL,
        Password NVARCHAR(200) NOT NULL,
        CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
    );
END;
GO

-- Add any application columns that may be missing from an older Students table.
-- New columns stay nullable so existing student rows are not lost during setup.
IF COL_LENGTH('dbo.Students', 'StudentId') IS NULL ALTER TABLE dbo.Students ADD StudentId NVARCHAR(50) NULL;
IF COL_LENGTH('dbo.Students', 'FullName') IS NULL ALTER TABLE dbo.Students ADD FullName NVARCHAR(100) NULL;
IF COL_LENGTH('dbo.Students', 'Username') IS NULL ALTER TABLE dbo.Students ADD Username NVARCHAR(50) NULL;
IF COL_LENGTH('dbo.Students', 'Email') IS NULL ALTER TABLE dbo.Students ADD Email NVARCHAR(254) NULL;
IF COL_LENGTH('dbo.Students', 'Phone') IS NULL ALTER TABLE dbo.Students ADD Phone NVARCHAR(20) NULL;
IF COL_LENGTH('dbo.Students', 'DateOfBirth') IS NULL ALTER TABLE dbo.Students ADD DateOfBirth DATE NULL;
IF COL_LENGTH('dbo.Students', 'Gender') IS NULL ALTER TABLE dbo.Students ADD Gender NVARCHAR(30) NULL;
IF COL_LENGTH('dbo.Students', 'Department') IS NULL ALTER TABLE dbo.Students ADD Department NVARCHAR(100) NULL;
IF COL_LENGTH('dbo.Students', 'Address') IS NULL ALTER TABLE dbo.Students ADD Address NVARCHAR(500) NULL;
IF COL_LENGTH('dbo.Students', 'CreatedAt') IS NULL ALTER TABLE dbo.Students ADD CreatedAt DATETIME NULL CONSTRAINT DF_Students_CreatedAt DEFAULT GETDATE();
GO

-- Make room for the salted password hash format in older project databases.
IF COL_LENGTH('dbo.Students', 'Password') IS NULL
    ALTER TABLE dbo.Students ADD Password NVARCHAR(200) NULL;
ELSE
    ALTER TABLE dbo.Students ALTER COLUMN Password NVARCHAR(200) NULL;
GO

IF OBJECT_ID('dbo.CE_Ideas', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.CE_Ideas
    (
        IdeaId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        Title NVARCHAR(150) NOT NULL,
        Category NVARCHAR(50) NOT NULL,
        ShortDescription NVARCHAR(300) NOT NULL,
        Description NVARCHAR(MAX) NOT NULL,
        SubmittedByEmail NVARCHAR(254) NOT NULL,
        SubmittedByName NVARCHAR(100) NOT NULL,
        Status NVARCHAR(20) NOT NULL DEFAULT 'Pending',
        CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
        CONSTRAINT CK_CE_Ideas_Status CHECK (Status IN ('Pending', 'Approved', 'Rejected'))
    );
    CREATE INDEX IX_CE_Ideas_Status_CreatedAt ON dbo.CE_Ideas(Status, CreatedAt DESC);
END;
GO

IF OBJECT_ID('dbo.CE_IdeaVotes', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.CE_IdeaVotes
    (
        VoteId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        IdeaId INT NOT NULL,
        StudentEmail NVARCHAR(254) NOT NULL,
        CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
        CONSTRAINT FK_CE_IdeaVotes_Ideas FOREIGN KEY (IdeaId)
            REFERENCES dbo.CE_Ideas(IdeaId) ON DELETE CASCADE,
        CONSTRAINT UQ_CE_IdeaVotes_Idea_Student UNIQUE (IdeaId, StudentEmail)
    );
END;
GO

IF OBJECT_ID('dbo.CE_Comments', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.CE_Comments
    (
        CommentId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        IdeaId INT NOT NULL,
        StudentEmail NVARCHAR(254) NOT NULL,
        StudentName NVARCHAR(100) NOT NULL,
        CommentText NVARCHAR(1000) NOT NULL,
        CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
        CONSTRAINT FK_CE_Comments_Ideas FOREIGN KEY (IdeaId)
            REFERENCES dbo.CE_Ideas(IdeaId) ON DELETE CASCADE
    );
END;
GO

-- Optional sample data is intentionally not inserted. Students can register through the website.

GO

IF OBJECT_ID('dbo.CE_Notifications', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.CE_Notifications
    (
        NotificationId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        StudentEmail NVARCHAR(254) NOT NULL,
        Title NVARCHAR(150) NOT NULL,
        Message NVARCHAR(1000) NOT NULL,
        IsRead BIT NOT NULL DEFAULT 0,
        CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
    );
    CREATE INDEX IX_CE_Notifications_StudentEmail_CreatedAt
        ON dbo.CE_Notifications(StudentEmail, CreatedAt DESC);
END;
GO
