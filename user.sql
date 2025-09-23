create table user_table
(
    Id UNIQUEIDENTIFIER  DEFAULT NEWID(),
    UserName NVARCHAR(200),
    Email VARCHAR(200),
    [PASSWORD] VARCHAR(200)
)