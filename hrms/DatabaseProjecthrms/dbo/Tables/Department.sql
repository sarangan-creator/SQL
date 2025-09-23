CREATE TABLE [dbo].[Department] (
    [DepartmentId]   UNIQUEIDENTIFIER DEFAULT (newid()) NOT NULL,
    [CompanyId]      UNIQUEIDENTIFIER NOT NULL,
    [DepartmentName] NVARCHAR (150)   NOT NULL,
    [DepartmentCode] NVARCHAR (50)    NOT NULL,
    [CreatedBy]      UNIQUEIDENTIFIER NULL,
    [UpdatedBy]      UNIQUEIDENTIFIER NULL,
    [CreatedDate]    DATETIME         DEFAULT (getdate()) NOT NULL,
    [UpdatedDate]    DATETIME         NULL,
    [IsActive]       BIT              DEFAULT ((1)) NOT NULL,
    PRIMARY KEY CLUSTERED ([DepartmentId] ASC),
    CONSTRAINT [FK_Department_Company] FOREIGN KEY ([CompanyId]) REFERENCES [dbo].[Company] ([CompanyId]),
    UNIQUE NONCLUSTERED ([DepartmentCode] ASC)
);


GO

