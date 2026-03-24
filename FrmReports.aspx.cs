using System;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Web.UI;
using Telerik.Web.UI;
using Telerik.Charting;

public partial class FrmReports : System.Web.UI.Page
{
    DBHelper db = new DBHelper();
    private static DataTable reportData;

    #region Page Load
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["EmpCode"] == null || Session["EmpName"] == null)
        {
            Response.Redirect("~/Default.aspx");
            return;
        }
    }
    #endregion

    #region Report Type Changed
    protected void ddlReportType_SelectedIndexChanged(object sender, RadComboBoxSelectedIndexChangedEventArgs e)
    {
        GenerateReport();
    }
    #endregion

    #region Generate Report
    protected void btnGenerate_Click(object sender, EventArgs e)
    {
        GenerateReport();
    }

    private void GenerateReport()
    {
        string reportType = ddlReportType.SelectedValue;
        if (string.IsNullOrEmpty(reportType))
        {
            pnlChart.Visible = false;
            pnlGrid.Visible = false;
            return;
        }

        string query = "";
        string title = "";

        switch (reportType)
        {
            case "ByStatus":
                query = "SELECT s.StatusName AS [Status], COUNT(t.TaskId) AS [Task Count] FROM ITTaskStatus s LEFT JOIN ITTasks t ON s.StatusId = t.StatusId GROUP BY s.StatusName, s.DisplayOrder ORDER BY s.DisplayOrder";
                title = "Task Summary by Status";
                break;

            case "ByPriority":
                query = "SELECT p.PriorityName AS [Priority], COUNT(t.TaskId) AS [Task Count] FROM ITTaskPriority p LEFT JOIN ITTasks t ON p.PriorityId = t.PriorityId GROUP BY p.PriorityName, p.DisplayOrder ORDER BY p.DisplayOrder";
                title = "Task Summary by Priority";
                break;

            case "ByCategory":
                query = "SELECT c.CategoryName AS [Category], COUNT(t.TaskId) AS [Task Count] FROM ITTaskCategory c LEFT JOIN ITTasks t ON c.CategoryId = t.CategoryId WHERE c.IsActive = 1 GROUP BY c.CategoryName ORDER BY COUNT(t.TaskId) DESC";
                title = "Task Summary by Category";
                break;

            case "ByDepartment":
                query = "SELECT d.DepartmentName AS [Department], COUNT(t.TaskId) AS [Task Count] FROM ITDepartment d LEFT JOIN ITTasks t ON d.DepartmentId = t.DepartmentId WHERE d.IsActive = 1 GROUP BY d.DepartmentName ORDER BY COUNT(t.TaskId) DESC";
                title = "Task Summary by Department";
                break;

            case "ByEmployee":
                query = "SELECT e.EmpName AS [Employee], " +
                        "SUM(CASE WHEN s.StatusName = 'New' THEN 1 ELSE 0 END) AS [New], " +
                        "SUM(CASE WHEN s.StatusName = 'In Progress' THEN 1 ELSE 0 END) AS [In Progress], " +
                        "SUM(CASE WHEN s.StatusName = 'Completed' THEN 1 ELSE 0 END) AS [Completed], " +
                        "SUM(CASE WHEN s.StatusName = 'On Hold' THEN 1 ELSE 0 END) AS [On Hold], " +
                        "COUNT(t.TaskId) AS [Total] " +
                        "FROM ITEmployee e LEFT JOIN ITTasks t ON e.EmpId = t.AssignedTo LEFT JOIN ITTaskStatus s ON t.StatusId = s.StatusId " +
                        "WHERE e.IsActive = 1 GROUP BY e.EmpName ORDER BY COUNT(t.TaskId) DESC";
                title = "Task Summary by Employee";
                break;

            case "Overdue":
                query = "SELECT TaskNo AS [Task No], TaskTitle AS [Title], CategoryName AS [Category], AssignedToName AS [Assigned To], " +
                        "PriorityName AS [Priority], StatusName AS [Status], CONVERT(VARCHAR(10), DueDate, 120) AS [Due Date], " +
                        "DATEDIFF(DAY, DueDate, GETDATE()) AS [Days Overdue] " +
                        "FROM vw_ITTaskDetails WHERE DueDate < GETDATE() AND StatusName NOT IN ('Completed','Cancelled') ORDER BY DueDate";
                title = "Overdue Tasks Report";
                break;

            case "DueThisWeek":
                query = "SELECT TaskNo AS [Task No], TaskTitle AS [Title], CategoryName AS [Category], AssignedToName AS [Assigned To], " +
                        "PriorityName AS [Priority], StatusName AS [Status], CONVERT(VARCHAR(10), DueDate, 120) AS [Due Date], PercentComplete AS [% Complete] " +
                        "FROM vw_ITTaskDetails WHERE DueDate BETWEEN GETDATE() AND DATEADD(DAY, 7, GETDATE()) AND StatusName NOT IN ('Completed','Cancelled') ORDER BY DueDate";
                title = "Tasks Due This Week";
                break;

            case "Completed":
                query = "SELECT TaskNo AS [Task No], TaskTitle AS [Title], CategoryName AS [Category], AssignedToName AS [Assigned To], " +
                        "CONVERT(VARCHAR(10), StartDate, 120) AS [Start Date], CONVERT(VARCHAR(10), CompletedDate, 120) AS [Completed Date], " +
                        "EstimatedHours AS [Est. Hours], ActualHours AS [Actual Hours] " +
                        "FROM vw_ITTaskDetails WHERE StatusName = 'Completed'";

                if (dtFromDate.SelectedDate.HasValue)
                    query += " AND CompletedDate >= '" + dtFromDate.SelectedDate.Value.ToString("yyyy-MM-dd") + "'";
                if (dtToDate.SelectedDate.HasValue)
                    query += " AND CompletedDate <= '" + dtToDate.SelectedDate.Value.ToString("yyyy-MM-dd") + " 23:59:59'";

                query += " ORDER BY CompletedDate DESC";
                title = "Completed Tasks Report";
                break;
        }

        reportData = db.GetDataTable(query);

        // Show chart for summary reports
        if (reportType == "ByStatus" || reportType == "ByPriority" || reportType == "ByCategory" || reportType == "ByDepartment")
        {
            pnlChart.Visible = true;
            lblChartTitle.Text = title;
            LoadChart(reportData);
        }
        else
        {
            pnlChart.Visible = false;
        }

        // Show grid
        pnlGrid.Visible = true;
        lblGridTitle.Text = title;
        gvReport.DataSource = reportData;
        gvReport.DataBind();
    }
    #endregion

    #region Load Chart
    private void LoadChart(DataTable dt)
    {
        RadChartReport.Series[0].Items.Clear();
        RadChartReport.PlotArea.XAxis.Items.Clear();

        if (dt.Columns.Count >= 2)
        {
            string labelCol = dt.Columns[0].ColumnName;
            string valueCol = dt.Columns[1].ColumnName;

            for (int i = 0; i < dt.Rows.Count; i++)
            {
                ChartSeriesItem item = new ChartSeriesItem();
                double val = 0;
                double.TryParse(dt.Rows[i][valueCol].ToString(), out val);
                item.YValue = val;
                item.Name = dt.Rows[i][labelCol].ToString();
                item.Label.TextBlock.Text = val.ToString();
                RadChartReport.Series[0].Items.Add(item);

                ChartAxisItem axisItem = new ChartAxisItem();
                axisItem.TextBlock.Text = dt.Rows[i][labelCol].ToString();
                RadChartReport.PlotArea.XAxis.Items.Add(axisItem);
            }
        }

        RadChartReport.ChartTitle.TextBlock.Text = lblChartTitle.Text;
    }
    #endregion

    #region Grid Need Data Source
    protected void gvReport_NeedDataSource(object sender, GridNeedDataSourceEventArgs e)
    {
        if (reportData != null)
        {
            gvReport.DataSource = reportData;
        }
        else
        {
            gvReport.DataSource = new DataTable();
        }
    }
    #endregion

    #region Export
    protected void btnExport_Click(object sender, EventArgs e)
    {
        if (reportData != null && reportData.Rows.Count > 0)
        {
            gvReport.MasterTableView.ExportToExcel();
        }
    }
    #endregion
}
