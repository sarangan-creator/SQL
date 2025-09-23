CREATE TABLE [dbo].[Project] (
    [ProjectId]   UNIQUEIDENTIFIER DEFAULT (newid()) NOT NULL,
    [CompanyId]   UNIQUEIDENTIFIER NOT NULL,
    [ProjectName] NVARCHAR (200)   NOT NULL,
    [StartDate]   DATE             NOT NULL,
    [EndDate]     DATE             NULL,
    [Status]      NVARCHAR (50)    DEFAULT ('Active') NULL,
    [CreatedBy]   UNIQUEIDENTIFIER NULL,
    [UpdatedBy]   UNIQUEIDENTIFIER NULL,
    [CreatedDate] DATETIME         DEFAULT (getdate()) NOT NULL,
    [UpdatedDate] DATETIME         NULL,
    [IsActive]    BIT              DEFAULT ((1)) NOT NULL,
    PRIMARY KEY CLUSTERED ([ProjectId] ASC),
    CONSTRAINT [FK_Project_Company] FOREIGN KEY ([CompanyId]) REFERENCES [dbo].[Company] ([CompanyId])
);


GO

