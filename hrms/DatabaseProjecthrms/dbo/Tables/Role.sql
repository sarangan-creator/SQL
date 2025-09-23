CREATE TABLE [dbo].[Role] (
    [RoleId]          UNIQUEIDENTIFIER DEFAULT (newid()) NOT NULL,
    [CompanyId]       UNIQUEIDENTIFIER NOT NULL,
    [RoleName]        NVARCHAR (100)   NOT NULL,
    [RoleDescription] NVARCHAR (500)   NULL,
    [CreatedBy]       UNIQUEIDENTIFIER NULL,
    [UpdatedBy]       UNIQUEIDENTIFIER NULL,
    [CreatedDate]     DATETIME         DEFAULT (getdate()) NOT NULL,
    [UpdatedDate]     DATETIME         NULL,
    [IsActive]        BIT              DEFAULT ((1)) NOT NULL,
    PRIMARY KEY CLUSTERED ([RoleId] ASC),
    CONSTRAINT [FK_Role_Company] FOREIGN KEY ([CompanyId]) REFERENCES [dbo].[Company] ([CompanyId])
);


GO

