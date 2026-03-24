-- =============================================
-- IT Tasks Monitoring Dashboard
-- Database Schema Creation Script
-- Target: SQL Server 2005+
-- =============================================

-- =============================================
-- Table: ITTaskPriority
-- =============================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='ITTaskPriority' AND xtype='U')
BEGIN
    CREATE TABLE ITTaskPriority
    (
        PriorityId      INT IDENTITY(1,1) PRIMARY KEY,
        PriorityName    VARCHAR(50) NOT NULL,
        DisplayOrder    INT DEFAULT 0,
        IsActive        BIT DEFAULT 1
    )

    INSERT INTO ITTaskPriority (PriorityName, DisplayOrder) VALUES ('Low', 1)
    INSERT INTO ITTaskPriority (PriorityName, DisplayOrder) VALUES ('Medium', 2)
    INSERT INTO ITTaskPriority (PriorityName, DisplayOrder) VALUES ('High', 3)
    INSERT INTO ITTaskPriority (PriorityName, DisplayOrder) VALUES ('Critical', 4)
END
GO

-- =============================================
-- Table: ITTaskStatus
-- =============================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='ITTaskStatus' AND xtype='U')
BEGIN
    CREATE TABLE ITTaskStatus
    (
        StatusId        INT IDENTITY(1,1) PRIMARY KEY,
        StatusName      VARCHAR(50) NOT NULL,
        DisplayOrder    INT DEFAULT 0,
        IsActive        BIT DEFAULT 1
    )

    INSERT INTO ITTaskStatus (StatusName, DisplayOrder) VALUES ('New', 1)
    INSERT INTO ITTaskStatus (StatusName, DisplayOrder) VALUES ('In Progress', 2)
    INSERT INTO ITTaskStatus (StatusName, DisplayOrder) VALUES ('On Hold', 3)
    INSERT INTO ITTaskStatus (StatusName, DisplayOrder) VALUES ('Pending Review', 4)
    INSERT INTO ITTaskStatus (StatusName, DisplayOrder) VALUES ('Completed', 5)
    INSERT INTO ITTaskStatus (StatusName, DisplayOrder) VALUES ('Cancelled', 6)
    INSERT INTO ITTaskStatus (StatusName, DisplayOrder) VALUES ('Reopened', 7)
END
GO

-- =============================================
-- Table: ITTaskCategory
-- =============================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='ITTaskCategory' AND xtype='U')
BEGIN
    CREATE TABLE ITTaskCategory
    (
        CategoryId      INT IDENTITY(1,1) PRIMARY KEY,
        CategoryName    VARCHAR(100) NOT NULL,
        Description     VARCHAR(500),
        IsActive        BIT DEFAULT 1,
        CreatedBy       VARCHAR(50),
        CreatedDate     DATETIME DEFAULT GETDATE()
    )

    INSERT INTO ITTaskCategory (CategoryName, Description) VALUES ('Software Development', 'New software development tasks')
    INSERT INTO ITTaskCategory (CategoryName, Description) VALUES ('Bug Fix', 'Bug fixing and issue resolution')
    INSERT INTO ITTaskCategory (CategoryName, Description) VALUES ('Enhancement', 'Feature enhancements and improvements')
    INSERT INTO ITTaskCategory (CategoryName, Description) VALUES ('Database', 'Database related tasks')
    INSERT INTO ITTaskCategory (CategoryName, Description) VALUES ('Network', 'Network infrastructure tasks')
    INSERT INTO ITTaskCategory (CategoryName, Description) VALUES ('Hardware', 'Hardware installation and maintenance')
    INSERT INTO ITTaskCategory (CategoryName, Description) VALUES ('Support', 'IT support and helpdesk tasks')
    INSERT INTO ITTaskCategory (CategoryName, Description) VALUES ('Testing', 'QA and testing tasks')
    INSERT INTO ITTaskCategory (CategoryName, Description) VALUES ('Deployment', 'Application deployment tasks')
    INSERT INTO ITTaskCategory (CategoryName, Description) VALUES ('Documentation', 'Documentation tasks')
END
GO

-- =============================================
-- Table: ITDepartment
-- =============================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='ITDepartment' AND xtype='U')
BEGIN
    CREATE TABLE ITDepartment
    (
        DepartmentId    INT IDENTITY(1,1) PRIMARY KEY,
        DepartmentName  VARCHAR(100) NOT NULL,
        DepartmentCode  VARCHAR(20),
        IsActive        BIT DEFAULT 1,
        CreatedBy       VARCHAR(50),
        CreatedDate     DATETIME DEFAULT GETDATE()
    )

    INSERT INTO ITDepartment (DepartmentName, DepartmentCode) VALUES ('IT Software Engineering', 'IT-SE')
    INSERT INTO ITDepartment (DepartmentName, DepartmentCode) VALUES ('IT Infrastructure', 'IT-INFRA')
    INSERT INTO ITDepartment (DepartmentName, DepartmentCode) VALUES ('IT Support', 'IT-SUP')
    INSERT INTO ITDepartment (DepartmentName, DepartmentCode) VALUES ('Quality Assurance', 'QA')
    INSERT INTO ITDepartment (DepartmentName, DepartmentCode) VALUES ('Production', 'PROD')
    INSERT INTO ITDepartment (DepartmentName, DepartmentCode) VALUES ('Administration', 'ADMIN')
END
GO

-- =============================================
-- Table: ITEmployee
-- =============================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='ITEmployee' AND xtype='U')
BEGIN
    CREATE TABLE ITEmployee
    (
        EmpId           INT IDENTITY(1,1) PRIMARY KEY,
        EmpCode         VARCHAR(20) NOT NULL,
        EmpName         VARCHAR(100) NOT NULL,
        DepartmentId    INT,
        Designation     VARCHAR(100),
        Email           VARCHAR(150),
        Phone           VARCHAR(20),
        IsActive        BIT DEFAULT 1,
        CreatedBy       VARCHAR(50),
        CreatedDate     DATETIME DEFAULT GETDATE(),
        CONSTRAINT FK_ITEmployee_Department FOREIGN KEY (DepartmentId)
            REFERENCES ITDepartment(DepartmentId)
    )
END
GO

-- =============================================
-- Table: ITTasks (Main Task Table)
-- =============================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='ITTasks' AND xtype='U')
BEGIN
    CREATE TABLE ITTasks
    (
        TaskId          INT IDENTITY(1,1) PRIMARY KEY,
        TaskNo          VARCHAR(20),
        TaskTitle       VARCHAR(500) NOT NULL,
        Description     VARCHAR(4000),
        CategoryId      INT,
        DepartmentId    INT,
        AssignedTo      INT,
        AssignedBy      INT,
        PriorityId      INT,
        StatusId        INT DEFAULT 1,
        StartDate       DATETIME,
        DueDate         DATETIME,
        CompletedDate   DATETIME,
        EstimatedHours  DECIMAL(10,2) DEFAULT 0,
        ActualHours     DECIMAL(10,2) DEFAULT 0,
        PercentComplete INT DEFAULT 0,
        Remarks         VARCHAR(2000),
        CreatedBy       VARCHAR(50),
        CreatedDate     DATETIME DEFAULT GETDATE(),
        ModifiedBy      VARCHAR(50),
        ModifiedDate    DATETIME,
        CONSTRAINT FK_ITTasks_Category FOREIGN KEY (CategoryId)
            REFERENCES ITTaskCategory(CategoryId),
        CONSTRAINT FK_ITTasks_Department FOREIGN KEY (DepartmentId)
            REFERENCES ITDepartment(DepartmentId),
        CONSTRAINT FK_ITTasks_AssignedTo FOREIGN KEY (AssignedTo)
            REFERENCES ITEmployee(EmpId),
        CONSTRAINT FK_ITTasks_AssignedBy FOREIGN KEY (AssignedBy)
            REFERENCES ITEmployee(EmpId),
        CONSTRAINT FK_ITTasks_Priority FOREIGN KEY (PriorityId)
            REFERENCES ITTaskPriority(PriorityId),
        CONSTRAINT FK_ITTasks_Status FOREIGN KEY (StatusId)
            REFERENCES ITTaskStatus(StatusId)
    )
END
GO

-- =============================================
-- Table: ITTaskComments
-- =============================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='ITTaskComments' AND xtype='U')
BEGIN
    CREATE TABLE ITTaskComments
    (
        CommentId       INT IDENTITY(1,1) PRIMARY KEY,
        TaskId          INT NOT NULL,
        Comment         VARCHAR(4000) NOT NULL,
        CommentBy       VARCHAR(50),
        CommentDate     DATETIME DEFAULT GETDATE(),
        CONSTRAINT FK_ITTaskComments_Task FOREIGN KEY (TaskId)
            REFERENCES ITTasks(TaskId)
    )
END
GO

-- =============================================
-- Table: ITTaskAttachments
-- =============================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='ITTaskAttachments' AND xtype='U')
BEGIN
    CREATE TABLE ITTaskAttachments
    (
        AttachmentId    INT IDENTITY(1,1) PRIMARY KEY,
        TaskId          INT NOT NULL,
        FileName        VARCHAR(255) NOT NULL,
        FilePath        VARCHAR(500) NOT NULL,
        FileSize        BIGINT DEFAULT 0,
        UploadedBy      VARCHAR(50),
        UploadedDate    DATETIME DEFAULT GETDATE(),
        CONSTRAINT FK_ITTaskAttachments_Task FOREIGN KEY (TaskId)
            REFERENCES ITTasks(TaskId)
    )
END
GO

-- =============================================
-- Table: ITTaskHistory (Audit Trail)
-- =============================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='ITTaskHistory' AND xtype='U')
BEGIN
    CREATE TABLE ITTaskHistory
    (
        HistoryId       INT IDENTITY(1,1) PRIMARY KEY,
        TaskId          INT NOT NULL,
        FieldName       VARCHAR(100),
        OldValue        VARCHAR(500),
        NewValue        VARCHAR(500),
        ChangedBy       VARCHAR(50),
        ChangedDate     DATETIME DEFAULT GETDATE(),
        CONSTRAINT FK_ITTaskHistory_Task FOREIGN KEY (TaskId)
            REFERENCES ITTasks(TaskId)
    )
END
GO

-- =============================================
-- Auto-generate Task Number Trigger
-- =============================================
IF EXISTS (SELECT * FROM sysobjects WHERE name='trg_ITTasks_GenerateTaskNo' AND xtype='TR')
    DROP TRIGGER trg_ITTasks_GenerateTaskNo
GO

CREATE TRIGGER trg_ITTasks_GenerateTaskNo
ON ITTasks
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON
    UPDATE ITTasks
    SET TaskNo = 'ITT-' + RIGHT('00000' + CAST(i.TaskId AS VARCHAR(5)), 5)
    FROM ITTasks t
    INNER JOIN inserted i ON t.TaskId = i.TaskId
    WHERE t.TaskNo IS NULL
END
GO

-- =============================================
-- View: vw_ITTaskDetails (Comprehensive Task View)
-- =============================================
IF EXISTS (SELECT * FROM sysobjects WHERE name='vw_ITTaskDetails' AND xtype='V')
    DROP VIEW vw_ITTaskDetails
GO

CREATE VIEW vw_ITTaskDetails
AS
SELECT
    t.TaskId,
    t.TaskNo,
    t.TaskTitle,
    t.Description,
    c.CategoryName,
    d.DepartmentName,
    e1.EmpName AS AssignedToName,
    e2.EmpName AS AssignedByName,
    p.PriorityName,
    s.StatusName,
    t.StartDate,
    t.DueDate,
    t.CompletedDate,
    t.EstimatedHours,
    t.ActualHours,
    t.PercentComplete,
    t.Remarks,
    t.CreatedBy,
    t.CreatedDate,
    t.ModifiedBy,
    t.ModifiedDate,
    t.CategoryId,
    t.DepartmentId,
    t.AssignedTo,
    t.AssignedBy,
    t.PriorityId,
    t.StatusId,
    CASE
        WHEN t.DueDate < GETDATE() AND s.StatusName NOT IN ('Completed','Cancelled') THEN 'Overdue'
        WHEN DATEDIFF(DAY, GETDATE(), t.DueDate) <= 2 AND s.StatusName NOT IN ('Completed','Cancelled') THEN 'Due Soon'
        ELSE 'On Track'
    END AS DueStatus
FROM ITTasks t
LEFT JOIN ITTaskCategory c ON t.CategoryId = c.CategoryId
LEFT JOIN ITDepartment d ON t.DepartmentId = d.DepartmentId
LEFT JOIN ITEmployee e1 ON t.AssignedTo = e1.EmpId
LEFT JOIN ITEmployee e2 ON t.AssignedBy = e2.EmpId
LEFT JOIN ITTaskPriority p ON t.PriorityId = p.PriorityId
LEFT JOIN ITTaskStatus s ON t.StatusId = s.StatusId
GO

-- =============================================
-- Stored Procedure: sp_GetTaskDashboardSummary
-- =============================================
IF EXISTS (SELECT * FROM sysobjects WHERE name='sp_GetTaskDashboardSummary' AND xtype='P')
    DROP PROCEDURE sp_GetTaskDashboardSummary
GO

CREATE PROCEDURE sp_GetTaskDashboardSummary
AS
BEGIN
    SET NOCOUNT ON

    -- Total Tasks
    SELECT COUNT(*) AS TotalTasks FROM ITTasks

    -- Tasks by Status
    SELECT s.StatusName, COUNT(t.TaskId) AS TaskCount
    FROM ITTaskStatus s
    LEFT JOIN ITTasks t ON s.StatusId = t.StatusId
    GROUP BY s.StatusName, s.DisplayOrder
    ORDER BY s.DisplayOrder

    -- Tasks by Priority
    SELECT p.PriorityName, COUNT(t.TaskId) AS TaskCount
    FROM ITTaskPriority p
    LEFT JOIN ITTasks t ON p.PriorityId = t.PriorityId
    GROUP BY p.PriorityName, p.DisplayOrder
    ORDER BY p.DisplayOrder

    -- Tasks by Category
    SELECT c.CategoryName, COUNT(t.TaskId) AS TaskCount
    FROM ITTaskCategory c
    LEFT JOIN ITTasks t ON c.CategoryId = t.CategoryId
    WHERE c.IsActive = 1
    GROUP BY c.CategoryName
    ORDER BY COUNT(t.TaskId) DESC

    -- Overdue Tasks Count
    SELECT COUNT(*) AS OverdueTasks
    FROM ITTasks t
    INNER JOIN ITTaskStatus s ON t.StatusId = s.StatusId
    WHERE t.DueDate < GETDATE()
    AND s.StatusName NOT IN ('Completed','Cancelled')

    -- Tasks Due This Week
    SELECT COUNT(*) AS DueThisWeek
    FROM ITTasks t
    INNER JOIN ITTaskStatus s ON t.StatusId = s.StatusId
    WHERE t.DueDate BETWEEN GETDATE() AND DATEADD(DAY, 7, GETDATE())
    AND s.StatusName NOT IN ('Completed','Cancelled')
END
GO

-- =============================================
-- Stored Procedure: sp_GetFilteredTasks
-- =============================================
IF EXISTS (SELECT * FROM sysobjects WHERE name='sp_GetFilteredTasks' AND xtype='P')
    DROP PROCEDURE sp_GetFilteredTasks
GO

CREATE PROCEDURE sp_GetFilteredTasks
    @StatusId       INT = NULL,
    @PriorityId     INT = NULL,
    @CategoryId     INT = NULL,
    @DepartmentId   INT = NULL,
    @AssignedTo     INT = NULL,
    @FromDate       DATETIME = NULL,
    @ToDate         DATETIME = NULL,
    @SearchText     VARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON

    SELECT * FROM vw_ITTaskDetails
    WHERE (@StatusId IS NULL OR StatusId = @StatusId)
    AND (@PriorityId IS NULL OR PriorityId = @PriorityId)
    AND (@CategoryId IS NULL OR CategoryId = @CategoryId)
    AND (@DepartmentId IS NULL OR DepartmentId = @DepartmentId)
    AND (@AssignedTo IS NULL OR AssignedTo = @AssignedTo)
    AND (@FromDate IS NULL OR StartDate >= @FromDate)
    AND (@ToDate IS NULL OR DueDate <= @ToDate)
    AND (@SearchText IS NULL OR TaskTitle LIKE '%' + @SearchText + '%' OR TaskNo LIKE '%' + @SearchText + '%')
    ORDER BY CreatedDate DESC
END
GO

-- =============================================
-- Stored Procedure: sp_InsertUpdateTask
-- =============================================
IF EXISTS (SELECT * FROM sysobjects WHERE name='sp_InsertUpdateTask' AND xtype='P')
    DROP PROCEDURE sp_InsertUpdateTask
GO

CREATE PROCEDURE sp_InsertUpdateTask
    @TaskId         INT = 0,
    @TaskTitle      VARCHAR(500),
    @Description    VARCHAR(4000) = NULL,
    @CategoryId     INT = NULL,
    @DepartmentId   INT = NULL,
    @AssignedTo     INT = NULL,
    @AssignedBy     INT = NULL,
    @PriorityId     INT = NULL,
    @StatusId       INT = 1,
    @StartDate      DATETIME = NULL,
    @DueDate        DATETIME = NULL,
    @CompletedDate  DATETIME = NULL,
    @EstimatedHours DECIMAL(10,2) = 0,
    @ActualHours    DECIMAL(10,2) = 0,
    @PercentComplete INT = 0,
    @Remarks        VARCHAR(2000) = NULL,
    @UserName       VARCHAR(50) = NULL
AS
BEGIN
    SET NOCOUNT ON

    IF @TaskId = 0
    BEGIN
        INSERT INTO ITTasks (TaskTitle, Description, CategoryId, DepartmentId, AssignedTo, AssignedBy,
            PriorityId, StatusId, StartDate, DueDate, CompletedDate, EstimatedHours, ActualHours,
            PercentComplete, Remarks, CreatedBy, CreatedDate)
        VALUES (@TaskTitle, @Description, @CategoryId, @DepartmentId, @AssignedTo, @AssignedBy,
            @PriorityId, @StatusId, @StartDate, @DueDate, @CompletedDate, @EstimatedHours, @ActualHours,
            @PercentComplete, @Remarks, @UserName, GETDATE())

        SELECT SCOPE_IDENTITY() AS TaskId
    END
    ELSE
    BEGIN
        UPDATE ITTasks SET
            TaskTitle = @TaskTitle,
            Description = @Description,
            CategoryId = @CategoryId,
            DepartmentId = @DepartmentId,
            AssignedTo = @AssignedTo,
            AssignedBy = @AssignedBy,
            PriorityId = @PriorityId,
            StatusId = @StatusId,
            StartDate = @StartDate,
            DueDate = @DueDate,
            CompletedDate = @CompletedDate,
            EstimatedHours = @EstimatedHours,
            ActualHours = @ActualHours,
            PercentComplete = @PercentComplete,
            Remarks = @Remarks,
            ModifiedBy = @UserName,
            ModifiedDate = GETDATE()
        WHERE TaskId = @TaskId

        SELECT @TaskId AS TaskId
    END
END
GO

-- =============================================
-- Stored Procedure: sp_GetTasksByEmployee
-- =============================================
IF EXISTS (SELECT * FROM sysobjects WHERE name='sp_GetTasksByEmployee' AND xtype='P')
    DROP PROCEDURE sp_GetTasksByEmployee
GO

CREATE PROCEDURE sp_GetTasksByEmployee
AS
BEGIN
    SET NOCOUNT ON

    SELECT e.EmpName,
        SUM(CASE WHEN s.StatusName = 'New' THEN 1 ELSE 0 END) AS NewTasks,
        SUM(CASE WHEN s.StatusName = 'In Progress' THEN 1 ELSE 0 END) AS InProgressTasks,
        SUM(CASE WHEN s.StatusName = 'Completed' THEN 1 ELSE 0 END) AS CompletedTasks,
        SUM(CASE WHEN s.StatusName = 'On Hold' THEN 1 ELSE 0 END) AS OnHoldTasks,
        COUNT(t.TaskId) AS TotalTasks
    FROM ITEmployee e
    LEFT JOIN ITTasks t ON e.EmpId = t.AssignedTo
    LEFT JOIN ITTaskStatus s ON t.StatusId = s.StatusId
    WHERE e.IsActive = 1
    GROUP BY e.EmpName
    ORDER BY COUNT(t.TaskId) DESC
END
GO
