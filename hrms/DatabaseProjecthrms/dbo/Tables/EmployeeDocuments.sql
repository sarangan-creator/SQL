CREATE TABLE [dbo].[EmployeeDocuments] (
    [DocumentId]   UNIQUEIDENTIFIER DEFAULT (newid()) NOT NULL,
    [EmployeeId]   UNIQUEIDENTIFIER NOT NULL,
    [DocumentType] NVARCHAR (100)   NOT NULL,
    [DocumentPath] NVARCHAR (500)   NOT NULL,
    [CreatedBy]    UNIQUEIDENTIFIER NULL,
    [UpdatedBy]    UNIQUEIDENTIFIER NULL,
    [CreatedDate]  DATETIME         DEFAULT (getdate()) NOT NULL,
    [UpdatedDate]  DATETIME         NULL,
    [IsActive]     BIT              DEFAULT ((1)) NOT NULL,
    [CompanyId]    UNIQUEIDENTIFIER NULL,
    PRIMARY KEY CLUSTERED ([DocumentId] ASC),
    CONSTRAINT [FK_EmployeeDocuments_Employee] FOREIGN KEY ([EmployeeId]) REFERENCES [dbo].[Employee] ([EmployeeId])
);


GO

