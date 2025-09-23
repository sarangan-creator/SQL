CREATE TABLE [dbo].[LeaveRequest] (
    [LeaveId]     UNIQUEIDENTIFIER DEFAULT (newid()) NOT NULL,
    [EmployeeId]  UNIQUEIDENTIFIER NOT NULL,
    [FromDate]    DATE             NOT NULL,
    [ToDate]      DATE             NOT NULL,
    [LeaveType]   NVARCHAR (50)    NOT NULL,
    [Reason]      NVARCHAR (500)   NULL,
    [Status]      NVARCHAR (50)    DEFAULT ('Pending') NULL,
    [CreatedBy]   UNIQUEIDENTIFIER NULL,
    [UpdatedBy]   UNIQUEIDENTIFIER NULL,
    [CreatedDate] DATETIME         DEFAULT (getdate()) NOT NULL,
    [UpdatedDate] DATETIME         NULL,
    [IsActive]    BIT              DEFAULT ((1)) NOT NULL,
    PRIMARY KEY CLUSTERED ([LeaveId] ASC),
    CONSTRAINT [FK_Leave_Employee] FOREIGN KEY ([EmployeeId]) REFERENCES [dbo].[Employee] ([EmployeeId])
);


GO

