-- ============================================
-- BRICKS
-- ============================================
CREATE TABLE Bricks (
    Id UNIQUEIDENTIFIER NOT NULL DEFAULT NEWID() PRIMARY KEY,
    UniversalId NVARCHAR(100) NOT NULL,
    Name NVARCHAR(255) NOT NULL,
    PictureLink NVARCHAR(500) NULL
);

-- ============================================
-- ALTERNATE BRICKS (link between two bricks)
-- ============================================
CREATE TABLE AlternateBricks (
    BrickA UNIQUEIDENTIFIER NOT NULL,
    BrickB UNIQUEIDENTIFIER NOT NULL,
    PRIMARY KEY (BrickA, BrickB),
    FOREIGN KEY (BrickA) REFERENCES Bricks(Id),
    FOREIGN KEY (BrickB) REFERENCES Bricks(Id)
);

-- ============================================
-- COLORS
-- ============================================
CREATE TABLE Colors (
    Id UNIQUEIDENTIFIER NOT NULL DEFAULT NEWID() PRIMARY KEY,
    Code NVARCHAR(50) NOT NULL,
    Name NVARCHAR(255) NOT NULL
);

-- ============================================
-- SETS
-- ============================================
CREATE TABLE Sets (
    Id UNIQUEIDENTIFIER NOT NULL DEFAULT NEWID() PRIMARY KEY,
    UniversalId NVARCHAR(100) NOT NULL,
    Year INT NOT NULL,
    PictureLink NVARCHAR(500) NULL,
    HasInstruction BIT NOT NULL DEFAULT 0
);

-- ============================================
-- USERS
-- ============================================
CREATE TABLE Users (
    Id UNIQUEIDENTIFIER NOT NULL DEFAULT NEWID() PRIMARY KEY,
    Name NVARCHAR(255) NOT NULL
);

-- ============================================
-- PART AMOUNTS (merged setParts + collectionParts)
-- ============================================
-- SourceType = 'SET' or 'USER'
-- SourceId = SetId or UserId depending on SourceType
-- This allows representing:
--   • bricks of a set
--   • bricks owned by a user
-- with the same structure
-- ============================================
CREATE TABLE PartAmounts (
    Id UNIQUEIDENTIFIER NOT NULL DEFAULT NEWID() PRIMARY KEY,
    SourceType NVARCHAR(10) NOT NULL CHECK (SourceType IN ('SET', 'USER')),
    SourceId UNIQUEIDENTIFIER NOT NULL,
    BrickId UNIQUEIDENTIFIER NOT NULL,
    ColorId UNIQUEIDENTIFIER NOT NULL,
    Amount INT NOT NULL,

    FOREIGN KEY (BrickId) REFERENCES Bricks(Id),
    FOREIGN KEY (ColorId) REFERENCES Colors(Id)
);

-- Optional indexes for performance
CREATE INDEX IX_PartAmounts_Source ON PartAmounts(SourceType, SourceId);

-- ============================================
-- USER SETS (favorites or ownership)
-- ============================================
CREATE TABLE UserSets (
    UserId UNIQUEIDENTIFIER NOT NULL,
    SetId UNIQUEIDENTIFIER NOT NULL,
    PRIMARY KEY (UserId, SetId),
    FOREIGN KEY (UserId) REFERENCES Users(Id),
    FOREIGN KEY (SetId) REFERENCES Sets(Id)
);

-- ============================================
-- GROUPS
-- ============================================
CREATE TABLE Groups (
    Id UNIQUEIDENTIFIER NOT NULL DEFAULT NEWID() PRIMARY KEY,
    Name NVARCHAR(255) NOT NULL
);

-- ============================================
-- SETS-GROUPS (link between sets and groups)
-- ============================================
CREATE TABLE SetsGroups (
    GroupId UNIQUEIDENTIFIER NOT NULL,
    SetId UNIQUEIDENTIFIER NOT NULL,
    PRIMARY KEY (GroupId, SetId),
    FOREIGN KEY (GroupId) REFERENCES Groups(Id),
    FOREIGN KEY (SetId) REFERENCES Sets(Id)
);
