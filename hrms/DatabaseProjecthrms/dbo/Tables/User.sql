CREATE TABLE [dbo].[User] (
    [UserId]       UNIQUEIDENTIFIER DEFAULT (newid()) NOT NULL,
    [CompanyId]    UNIQUEIDENTIFIER NOT NULL,
    [UserName]     NVARCHAR (150)   NOT NULL,
    [Email]        NVARCHAR (200)   NOT NULL,
    [PasswordHash] NVARCHAR (500)   NOT NULL,
    [Role]         NVARCHAR (50)    NOT NULL,
    [CreatedBy]    UNIQUEIDENTIFIER NULL,
    [UpdatedBy]    UNIQUEIDENTIFIER NULL,
    [CreatedDate]  DATETIME         DEFAULT (getdate()) NOT NULL,
    [UpdatedDate]  DATETIME         NULL,
    [IsActive]     BIT              DEFAULT ((1)) NOT NULL,
    PRIMARY KEY CLUSTERED ([UserId] ASC),
    CONSTRAINT [FK_User_Company] FOREIGN KEY ([CompanyId]) REFERENCES [dbo].[Company] ([CompanyId]),
    UNIQUE NONCLUSTERED ([Email] ASC)
);


GO

