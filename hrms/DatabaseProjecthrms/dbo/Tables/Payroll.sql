CREATE TABLE [dbo].[Payroll] (
    [PayrollId]   UNIQUEIDENTIFIER DEFAULT (newid()) NOT NULL,
    [EmployeeId]  UNIQUEIDENTIFIER NOT NULL,
    [Month]       INT              NOT NULL,
    [Year]        INT              NOT NULL,
    [BasicSalary] DECIMAL (18, 2)  NOT NULL,
    [Allowances]  DECIMAL (18, 2)  DEFAULT ((0)) NULL,
    [Deductions]  DECIMAL (18, 2)  DEFAULT ((0)) NULL,
    [NetSalary]   AS               (([BasicSalary]+[Allowances])-[Deductions]) PERSISTED,
    [PaymentDate] DATE             NULL,
    [Status]      NVARCHAR (50)    DEFAULT ('Pending') NULL,
    [CreatedBy]   UNIQUEIDENTIFIER NULL,
    [UpdatedBy]   UNIQUEIDENTIFIER NULL,
    [CreatedDate] DATETIME         DEFAULT (getdate()) NOT NULL,
    [UpdatedDate] DATETIME         NULL,
    [IsActive]    BIT              DEFAULT ((1)) NOT NULL,
    PRIMARY KEY CLUSTERED ([PayrollId] ASC),
    CONSTRAINT [FK_Payroll_Employee] FOREIGN KEY ([EmployeeId]) REFERENCES [dbo].[Employee] ([EmployeeId])
);


GO

