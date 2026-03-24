using System;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Web.UI;
using Telerik.Web.UI;
using Telerik.Charting;

public partial class Dashboard : System.Web.UI.Page
{
    DBHelper db = new DBHelper();

    #region Page Load
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["EmpCode"] == null || Session["EmpName"] == null)
        {
            Session["MainMsg"] = "Session Expired";
            Response.Redirect("~/Default.aspx");
            return;
        }

        if (!IsPostBack)
        {
            LoadDashboardSummary();
            LoadCharts();
        }
    }
    #endregion

    #region Load Dashboard Summary
    private void LoadDashboardSummary()
    {
        // Total Tasks
        object totalObj = db.ExecuteScalar("SELECT COUNT(*) FROM ITTasks");
        lblTotalTasks.Text = (totalObj != null) ? totalObj.ToString() : "0";

        // New Tasks
        object newObj = db.ExecuteScalar("SELECT COUNT(*) FROM ITTasks t INNER JOIN ITTaskStatus s ON t.StatusId = s.StatusId WHERE s.StatusName = 'New'");
        lblNewTasks.Text = (newObj != null) ? newObj.ToString() : "0";

        // In Progress
        object inProgObj = db.ExecuteScalar("SELECT COUNT(*) FROM ITTasks t INNER JOIN ITTaskStatus s ON t.StatusId = s.StatusId WHERE s.StatusName = 'In Progress'");
        lblInProgress.Text = (inProgObj != null) ? inProgObj.ToString() : "0";

        // Completed
        object compObj = db.ExecuteScalar("SELECT COUNT(*) FROM ITTasks t INNER JOIN ITTaskStatus s ON t.StatusId = s.StatusId WHERE s.StatusName = 'Completed'");
        lblCompleted.Text = (compObj != null) ? compObj.ToString() : "0";

        // Overdue
        object overdueObj = db.ExecuteScalar("SELECT COUNT(*) FROM ITTasks t INNER JOIN ITTaskStatus s ON t.StatusId = s.StatusId WHERE t.DueDate < GETDATE() AND s.StatusName NOT IN ('Completed','Cancelled')");
        lblOverdue.Text = (overdueObj != null) ? overdueObj.ToString() : "0";

        // Due This Week
        object dueWeekObj = db.ExecuteScalar("SELECT COUNT(*) FROM ITTasks t INNER JOIN ITTaskStatus s ON t.StatusId = s.StatusId WHERE t.DueDate BETWEEN GETDATE() AND DATEADD(DAY, 7, GETDATE()) AND s.StatusName NOT IN ('Completed','Cancelled')");
        lblDueThisWeek.Text = (dueWeekObj != null) ? dueWeekObj.ToString() : "0";
    }
    #endregion

    #region Load Charts
    private void LoadCharts()
    {
        LoadStatusChart();
        LoadPriorityChart();
        LoadCategoryChart();
    }

    private void LoadStatusChart()
    {
        DataTable dt = db.GetDataTable("SELECT s.StatusName, COUNT(t.TaskId) AS TaskCount FROM ITTaskStatus s LEFT JOIN ITTasks t ON s.StatusId = t.StatusId GROUP BY s.StatusName, s.DisplayOrder ORDER BY s.DisplayOrder");

        RadChartStatus.Series[0].Items.Clear();
        Color[] colors = { Color.LightBlue, Color.Orange, Color.Gray, Color.Yellow, Color.Green, Color.Red, Color.Purple };

        for (int i = 0; i < dt.Rows.Count; i++)
        {
            ChartSeriesItem item = new ChartSeriesItem();
            item.YValue = Convert.ToDouble(dt.Rows[i]["TaskCount"]);
            item.Name = dt.Rows[i]["StatusName"].ToString();
            item.Label.TextBlock.Text = dt.Rows[i]["StatusName"].ToString() + " (" + dt.Rows[i]["TaskCount"].ToString() + ")";
            if (i < colors.Length)
            {
                item.Appearance.FillStyle.MainColor = colors[i];
            }
            RadChartStatus.Series[0].Items.Add(item);
        }
    }

    private void LoadPriorityChart()
    {
        DataTable dt = db.GetDataTable("SELECT p.PriorityName, COUNT(t.TaskId) AS TaskCount FROM ITTaskPriority p LEFT JOIN ITTasks t ON p.PriorityId = t.PriorityId GROUP BY p.PriorityName, p.DisplayOrder ORDER BY p.DisplayOrder");

        RadChartPriority.Series[0].Items.Clear();
        RadChartPriority.PlotArea.XAxis.Items.Clear();
        Color[] colors = { Color.Green, Color.Gold, Color.OrangeRed, Color.DarkRed };

        for (int i = 0; i < dt.Rows.Count; i++)
        {
            ChartSeriesItem item = new ChartSeriesItem();
            item.YValue = Convert.ToDouble(dt.Rows[i]["TaskCount"]);
            item.Name = dt.Rows[i]["PriorityName"].ToString();
            item.Label.TextBlock.Text = dt.Rows[i]["TaskCount"].ToString();
            if (i < colors.Length)
            {
                item.Appearance.FillStyle.MainColor = colors[i];
            }
            RadChartPriority.Series[0].Items.Add(item);

            ChartAxisItem axisItem = new ChartAxisItem();
            axisItem.TextBlock.Text = dt.Rows[i]["PriorityName"].ToString();
            RadChartPriority.PlotArea.XAxis.Items.Add(axisItem);
        }
    }

    private void LoadCategoryChart()
    {
        DataTable dt = db.GetDataTable("SELECT c.CategoryName, COUNT(t.TaskId) AS TaskCount FROM ITTaskCategory c LEFT JOIN ITTasks t ON c.CategoryId = t.CategoryId WHERE c.IsActive = 1 GROUP BY c.CategoryName ORDER BY COUNT(t.TaskId) DESC");

        RadChartCategory.Series[0].Items.Clear();
        RadChartCategory.PlotArea.XAxis.Items.Clear();

        for (int i = 0; i < dt.Rows.Count; i++)
        {
            ChartSeriesItem item = new ChartSeriesItem();
            item.YValue = Convert.ToDouble(dt.Rows[i]["TaskCount"]);
            item.Name = dt.Rows[i]["CategoryName"].ToString();
            item.Label.TextBlock.Text = dt.Rows[i]["TaskCount"].ToString();
            RadChartCategory.Series[0].Items.Add(item);

            ChartAxisItem axisItem = new ChartAxisItem();
            axisItem.TextBlock.Text = dt.Rows[i]["CategoryName"].ToString();
            RadChartCategory.PlotArea.XAxis.Items.Add(axisItem);
        }
    }
    #endregion

    #region Recent Tasks Grid
    protected void gvRecentTasks_NeedDataSource(object sender, GridNeedDataSourceEventArgs e)
    {
        DataTable dt = db.GetDataTable("SELECT TOP 50 * FROM vw_ITTaskDetails ORDER BY CreatedDate DESC");
        gvRecentTasks.DataSource = dt;
    }

    protected void gvRecentTasks_ItemCommand(object sender, GridCommandEventArgs e)
    {
        if (e.CommandName == "ViewTask")
        {
            GridDataItem item = (GridDataItem)e.Item;
            string taskId = item.GetDataKeyValue("TaskId").ToString();
            Response.Redirect("FrmTaskView.aspx?TaskId=" + taskId);
        }
    }
    #endregion

    #region Employee Task Summary Grid
    protected void gvEmployeeTaskSummary_NeedDataSource(object sender, GridNeedDataSourceEventArgs e)
    {
        DataTable dt = db.GetDataTable(
            "SELECT e.EmpName, " +
            "SUM(CASE WHEN s.StatusName = 'New' THEN 1 ELSE 0 END) AS NewTasks, " +
            "SUM(CASE WHEN s.StatusName = 'In Progress' THEN 1 ELSE 0 END) AS InProgressTasks, " +
            "SUM(CASE WHEN s.StatusName = 'Completed' THEN 1 ELSE 0 END) AS CompletedTasks, " +
            "SUM(CASE WHEN s.StatusName = 'On Hold' THEN 1 ELSE 0 END) AS OnHoldTasks, " +
            "COUNT(t.TaskId) AS TotalTasks " +
            "FROM ITEmployee e " +
            "LEFT JOIN ITTasks t ON e.EmpId = t.AssignedTo " +
            "LEFT JOIN ITTaskStatus s ON t.StatusId = s.StatusId " +
            "WHERE e.IsActive = 1 " +
            "GROUP BY e.EmpName " +
            "ORDER BY COUNT(t.TaskId) DESC");
        gvEmployeeTaskSummary.DataSource = dt;
    }
    #endregion
}
