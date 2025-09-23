CREATE TABLE [dbo].[UserRole] (
    [UserRoleId]  UNIQUEIDENTIFIER DEFAULT (newid()) NOT NULL,
    [UserId]      UNIQUEIDENTIFIER NOT NULL,
    [RoleId]      UNIQUEIDENTIFIER NOT NULL,
    [CreatedBy]   UNIQUEIDENTIFIER NULL,
    [UpdatedBy]   UNIQUEIDENTIFIER NULL,
    [CreatedDate] DATETIME         DEFAULT (getdate()) NOT NULL,
    [UpdatedDate] DATETIME         NULL,
    [IsActive]    BIT              DEFAULT ((1)) NOT NULL,
    PRIMARY KEY CLUSTERED ([UserRoleId] ASC),
    CONSTRAINT [FK_UserRole_Role] FOREIGN KEY ([RoleId]) REFERENCES [dbo].[Role] ([RoleId]),
    CONSTRAINT [FK_UserRole_User] FOREIGN KEY ([UserId]) REFERENCES [dbo].[User] ([UserId])
);


GO

