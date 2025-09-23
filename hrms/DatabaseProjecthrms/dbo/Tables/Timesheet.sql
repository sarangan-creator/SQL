CREATE TABLE [dbo].[Timesheet] (
    [TimesheetId]     UNIQUEIDENTIFIER DEFAULT (newid()) NOT NULL,
    [EmployeeId]      UNIQUEIDENTIFIER NOT NULL,
    [ProjectId]       UNIQUEIDENTIFIER NOT NULL,
    [WorkDate]        DATE             NOT NULL,
    [HoursWorked]     DECIMAL (5, 2)   NOT NULL,
    [TaskDescription] NVARCHAR (500)   NULL,
    [CreatedBy]       UNIQUEIDENTIFIER NULL,
    [UpdatedBy]       UNIQUEIDENTIFIER NULL,
    [CreatedDate]     DATETIME         DEFAULT (getdate()) NOT NULL,
    [UpdatedDate]     DATETIME         NULL,
    [IsActive]        BIT              DEFAULT ((1)) NOT NULL,
    PRIMARY KEY CLUSTERED ([TimesheetId] ASC),
    CONSTRAINT [FK_Timesheet_Employee] FOREIGN KEY ([EmployeeId]) REFERENCES [dbo].[Employee] ([EmployeeId]),
    CONSTRAINT [FK_Timesheet_Project] FOREIGN KEY ([ProjectId]) REFERENCES [dbo].[Project] ([ProjectId])
);


GO

