CREATE TABLE [dbo].[Company] (
    [CompanyId]    UNIQUEIDENTIFIER DEFAULT (newid()) NOT NULL,
    [CompanyName]  NVARCHAR (200)   NOT NULL,
    [CompanyCode]  NVARCHAR (50)    NOT NULL,
    [Address]      NVARCHAR (500)   NULL,
    [Phone]        NVARCHAR (20)    NULL,
    [CompanyEmail] VARCHAR (100)    NULL,
    [CreatedBy]    UNIQUEIDENTIFIER NULL,
    [UpdatedBy]    UNIQUEIDENTIFIER NULL,
    [CreatedDate]  DATETIME         DEFAULT (getdate()) NOT NULL,
    [UpdatedDate]  DATETIME         NULL,
    [IsActive]     BIT              DEFAULT ((1)) NOT NULL,
    PRIMARY KEY CLUSTERED ([CompanyId] ASC),
    UNIQUE NONCLUSTERED ([CompanyCode] ASC)
);


GO

