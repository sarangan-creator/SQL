CREATE TABLE [dbo].[Attendance] (
    [AttendanceId]   UNIQUEIDENTIFIER DEFAULT (newid()) NOT NULL,
    [EmployeeId]     UNIQUEIDENTIFIER NOT NULL,
    [AttendanceDate] DATE             NOT NULL,
    [CheckInTime]    DATETIME         NULL,
    [CheckOutTime]   DATETIME         NULL,
    [Status]         NVARCHAR (50)    NOT NULL,
    [CreatedBy]      UNIQUEIDENTIFIER NULL,
    [UpdatedBy]      UNIQUEIDENTIFIER NULL,
    [CreatedDate]    DATETIME         DEFAULT (getdate()) NOT NULL,
    [UpdatedDate]    DATETIME         NULL,
    [IsActive]       BIT              DEFAULT ((1)) NOT NULL,
    PRIMARY KEY CLUSTERED ([AttendanceId] ASC),
    CONSTRAINT [FK_Attendance_Employee] FOREIGN KEY ([EmployeeId]) REFERENCES [dbo].[Employee] ([EmployeeId])
);


GO

