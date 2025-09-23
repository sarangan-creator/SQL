CREATE TABLE [dbo].[Employee] (
    [EmployeeId]  UNIQUEIDENTIFIER DEFAULT (newid()) NOT NULL,
    [CompanyId]   UNIQUEIDENTIFIER NOT NULL,
    [UserId]      UNIQUEIDENTIFIER NOT NULL,
    [FirstName]   NVARCHAR (150)   NOT NULL,
    [LastName]    NVARCHAR (150)   NOT NULL,
    [Gender]      NVARCHAR (20)    NULL,
    [DOB]         DATE             NULL,
    [JoiningDate] DATE             NOT NULL,
    [Department]  NVARCHAR (100)   NULL,
    [Designation] NVARCHAR (100)   NULL,
    [Salary]      DECIMAL (18, 2)  NULL,
    [CreatedBy]   UNIQUEIDENTIFIER NULL,
    [UpdatedBy]   UNIQUEIDENTIFIER NULL,
    [CreatedDate] DATETIME         DEFAULT (getdate()) NOT NULL,
    [UpdatedDate] DATETIME         NULL,
    [IsActive]    BIT              DEFAULT ((1)) NOT NULL,
    PRIMARY KEY CLUSTERED ([EmployeeId] ASC),
    CONSTRAINT [FK_Employee_Company] FOREIGN KEY ([CompanyId]) REFERENCES [dbo].[Company] ([CompanyId]),
    CONSTRAINT [FK_Employee_User] FOREIGN KEY ([UserId]) REFERENCES [dbo].[User] ([UserId])
);


GO

