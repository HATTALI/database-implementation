CREATE TABLE Department (
    DNUM        INT             PRIMARY KEY,
    DName       VARCHAR(100)    NOT NULL
);

CREATE TABLE DepartmentLocations (
    DNUM        INT             NOT NULL,
    Location    VARCHAR(100)    NOT NULL,
    PRIMARY KEY (DNUM, Location),
    FOREIGN KEY (DNUM) REFERENCES Department(DNUM)
        ON DELETE CASCADE
);

CREATE TABLE Employee (
    SSN         INT             PRIMARY KEY,
    Fname       VARCHAR(50)     NOT NULL,
    Lname       VARCHAR(50)     NOT NULL,
    BirthDate   DATE            NOT NULL,
    Gender      CHAR(1)         CHECK (Gender IN ('M','F')),
    DNUM        INT             NOT NULL,
    super_id    INT             NULL,      
    FOREIGN KEY (DNUM) REFERENCES Department(DNUM),
    FOREIGN KEY (super_id) REFERENCES Employee(SSN)
        ON DELETE SET NULL
);

ALTER TABLE Department
  ADD COLUMN ManagerSSN   INT     NOT NULL  UNIQUE,
  ADD COLUMN HireDate     DATE    NOT NULL,
  ADD FOREIGN KEY (ManagerSSN) REFERENCES Employee(SSN)
    ON DELETE RESTRICT;

CREATE TABLE Project (
    PNumber     INT             PRIMARY KEY,
    PName       VARCHAR(100)    NOT NULL,
    Location    VARCHAR(100)    NOT NULL,
    City        VARCHAR(50)     NOT NULL,
    DNUM        INT             NOT NULL,
    FOREIGN KEY (DNUM) REFERENCES Department(DNUM)
        ON DELETE CASCADE
);

CREATE TABLE WorksOn (
    SSN          INT            NOT NULL,
    PNumber      INT            NOT NULL,
    WorkingHours INT            NOT NULL CHECK (WorkingHours >= 0),
    PRIMARY KEY (SSN, PNumber),
    FOREIGN KEY (SSN) REFERENCES Employee(SSN)
        ON DELETE CASCADE,
    FOREIGN KEY (PNumber) REFERENCES Project(PNumber)
        ON DELETE CASCADE
);

CREATE TABLE Dependent (
    SSN             INT         NOT NULL,
    DependentName   VARCHAR(50) NOT NULL,
    BirthDate       DATE        NOT NULL,
    Gender          CHAR(1)     CHECK (Gender IN ('M','F')),
    PRIMARY KEY (SSN, DependentName),
    FOREIGN KEY (SSN) REFERENCES Employee(SSN)
        ON DELETE CASCADE
);
