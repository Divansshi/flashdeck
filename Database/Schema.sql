-- FlashDeck database schema (SQL Server)
-- Run on an empty database, then run SeedData.sql.

CREATE TABLE Users (
    UserId        INT IDENTITY(1,1) PRIMARY KEY,
    Username      NVARCHAR(50)  NOT NULL UNIQUE,
    Email         NVARCHAR(100) NOT NULL UNIQUE,
    PasswordHash  NVARCHAR(200) NOT NULL,
    Salt          NVARCHAR(100) NOT NULL,
    Role          NVARCHAR(10)  NOT NULL DEFAULT 'User',
    FullName      NVARCHAR(100) NULL,
    DateOfBirth   DATE          NULL,
    Country       NVARCHAR(50)  NULL,
    ProfilePic    NVARCHAR(200) NULL,
    IsActive      BIT           NOT NULL DEFAULT 1,
    FailedLogins  INT           NOT NULL DEFAULT 0,
    LockedUntil   DATETIME      NULL,
    LastLoginAt   DATETIME      NULL,
    CreatedAt     DATETIME      NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Decks (
    DeckId            INT IDENTITY(1,1) PRIMARY KEY,
    OwnerId           INT           NOT NULL REFERENCES Users(UserId),
    Title             NVARCHAR(100) NOT NULL,
    Description       NVARCHAR(500) NULL,
    Tags              NVARCHAR(200) NULL,
    Status            NVARCHAR(10)  NOT NULL DEFAULT 'Private',  -- Private, Pending, Approved, Rejected
    CopiedFromDeckId  INT           NULL,
    CoverColour       NVARCHAR(7)   NULL,
    CreatedAt         DATETIME      NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Cards (
    CardId    INT IDENTITY(1,1) PRIMARY KEY,
    DeckId    INT            NOT NULL REFERENCES Decks(DeckId) ON DELETE CASCADE,
    Question  NVARCHAR(500)  NOT NULL,
    Answer    NVARCHAR(1000) NOT NULL,
    Position  INT            NOT NULL DEFAULT 0
);

CREATE TABLE ShareLinks (
    ShareId    INT IDENTITY(1,1) PRIMARY KEY,
    DeckId     INT              NOT NULL REFERENCES Decks(DeckId) ON DELETE CASCADE,
    Token      UNIQUEIDENTIFIER NOT NULL DEFAULT NEWID(),
    IsActive   BIT              NOT NULL DEFAULT 1,
    CreatedAt  DATETIME         NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Threads (
    ThreadId   INT IDENTITY(1,1) PRIMARY KEY,
    DeckId     INT            NOT NULL REFERENCES Decks(DeckId) ON DELETE CASCADE,
    UserId     INT            NOT NULL REFERENCES Users(UserId),
    Title      NVARCHAR(150)  NOT NULL,
    Body       NVARCHAR(2000) NOT NULL,
    IsHidden   BIT            NOT NULL DEFAULT 0,
    CreatedAt  DATETIME       NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Comments (
    CommentId  INT IDENTITY(1,1) PRIMARY KEY,
    ThreadId   INT            NOT NULL REFERENCES Threads(ThreadId) ON DELETE CASCADE,
    UserId     INT            NOT NULL REFERENCES Users(UserId),
    Body       NVARCHAR(1000) NOT NULL,
    IsHidden   BIT            NOT NULL DEFAULT 0,
    CreatedAt  DATETIME       NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Upvotes (
    DeckId  INT NOT NULL REFERENCES Decks(DeckId) ON DELETE CASCADE,
    UserId  INT NOT NULL REFERENCES Users(UserId),
    PRIMARY KEY (DeckId, UserId)
);
