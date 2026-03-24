using System;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Web.UI;
using Telerik.Web.UI;

public partial class FrmMyTasks : System.Web.UI.Page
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
            LoadFilterDropdowns();
            LoadMyTaskSummary();
        }
    }
    #endregion

    #region Load Filter Dropdowns
    private void LoadFilterDropdowns()
    {
        DataTable dtStatus = db.GetDataTable("SELECT StatusId, StatusName FROM ITTaskStatus WHERE IsActive = 1 ORDER BY DisplayOrder");
        ddlFilterStatus.DataSource = dtStatus;
        ddlFilterStatus.DataBind();
        ddlFilterStatus.Items.Insert(0, new RadComboBoxItem("All", ""));

        DataTable dtPriority = db.GetDataTable("SELECT PriorityId, PriorityName FROM ITTaskPriority WHERE IsActive = 1 ORDER BY DisplayOrder");
        ddlFilterPriority.DataSource = dtPriority;
        ddlFilterPriority.DataBind();
        ddlFilterPriority.Items.Insert(0, new RadComboBoxItem("All", ""));
    }
    #endregion

    #region Load My Task Summary
    private void LoadMyTaskSummary()
    {
        int empId = GlobalClassCS.GetCurrentEmpId();
        if (empId == 0) return;

        SqlParameter[] pTotal = new SqlParameter[] { new SqlParameter("@EmpId", empId) };
        object total = db.ExecuteScalar("SELECT COUNT(*) FROM ITTasks WHERE AssignedTo = @EmpId", pTotal);
        lblMyTotal.Text = (total != null) ? total.ToString() : "0";

        SqlParameter[] pNew = new SqlParameter[] { new SqlParameter("@EmpId", empId) };
        object newCount = db.ExecuteScalar("SELECT COUNT(*) FROM ITTasks t INNER JOIN ITTaskStatus s ON t.StatusId = s.StatusId WHERE t.AssignedTo = @EmpId AND s.StatusName = 'New'", pNew);
        lblMyNew.Text = (newCount != null) ? newCount.ToString() : "0";

        SqlParameter[] pIP = new SqlParameter[] { new SqlParameter("@EmpId", empId) };
        object ipCount = db.ExecuteScalar("SELECT COUNT(*) FROM ITTasks t INNER JOIN ITTaskStatus s ON t.StatusId = s.StatusId WHERE t.AssignedTo = @EmpId AND s.StatusName = 'In Progress'", pIP);
        lblMyInProgress.Text = (ipCount != null) ? ipCount.ToString() : "0";

        SqlParameter[] pComp = new SqlParameter[] { new SqlParameter("@EmpId", empId) };
        object compCount = db.ExecuteScalar("SELECT COUNT(*) FROM ITTasks t INNER JOIN ITTaskStatus s ON t.StatusId = s.StatusId WHERE t.AssignedTo = @EmpId AND s.StatusName = 'Completed'", pComp);
        lblMyCompleted.Text = (compCount != null) ? compCount.ToString() : "0";

        SqlParameter[] pOD = new SqlParameter[] { new SqlParameter("@EmpId", empId) };
        object odCount = db.ExecuteScalar("SELECT COUNT(*) FROM ITTasks t INNER JOIN ITTaskStatus s ON t.StatusId = s.StatusId WHERE t.AssignedTo = @EmpId AND t.DueDate < GETDATE() AND s.StatusName NOT IN ('Completed','Cancelled')", pOD);
        lblMyOverdue.Text = (odCount != null) ? odCount.ToString() : "0";
    }
    #endregion

    #region Grid Need Data Source
    protected void gvMyTasks_NeedDataSource(object sender, GridNeedDataSourceEventArgs e)
    {
        int empId = GlobalClassCS.GetCurrentEmpId();
        string query = "SELECT * FROM vw_ITTaskDetails WHERE AssignedTo = " + empId;

        if (!string.IsNullOrEmpty(ddlFilterStatus.SelectedValue))
            query += " AND StatusId = " + ddlFilterStatus.SelectedValue;

        if (!string.IsNullOrEmpty(ddlFilterPriority.SelectedValue))
            query += " AND PriorityId = " + ddlFilterPriority.SelectedValue;

        query += " ORDER BY CreatedDate DESC";

        DataTable dt = db.GetDataTable(query);
        gvMyTasks.DataSource = dt;
    }
    #endregion

    #region Grid Item Command
    protected void gvMyTasks_ItemCommand(object sender, GridCommandEventArgs e)
    {
        if (e.CommandName == "ViewTask")
        {
            GridDataItem item = (GridDataItem)e.Item;
            string taskId = item.GetDataKeyValue("TaskId").ToString();
            Response.Redirect("FrmTaskView.aspx?TaskId=" + taskId);
        }
        else if (e.CommandName == "EditTask")
        {
            GridDataItem item = (GridDataItem)e.Item;
            string taskId = item.GetDataKeyValue("TaskId").ToString();
            Response.Redirect("FrmTaskEntry.aspx?TaskId=" + taskId);
        }
    }
    #endregion

    #region Grid Item Data Bound
    protected void gvMyTasks_ItemDataBound(object sender, GridItemEventArgs e)
    {
        if (e.Item is GridDataItem)
        {
            GridDataItem item = (GridDataItem)e.Item;
            string dueStatus = item["DueStatus"].Text;

            if (dueStatus == "Overdue")
            {
                item["DueStatus"].ForeColor = Color.Red;
                item["DueStatus"].Font.Bold = true;
            }
            else if (dueStatus == "Due Soon")
            {
                item["DueStatus"].ForeColor = Color.OrangeRed;
                item["DueStatus"].Font.Bold = true;
            }
        }
    }
    #endregion

    #region Filter Events
    protected void ddlFilterStatus_SelectedIndexChanged(object sender, RadComboBoxSelectedIndexChangedEventArgs e)
    {
        gvMyTasks.Rebind();
    }

    protected void ddlFilterPriority_SelectedIndexChanged(object sender, RadComboBoxSelectedIndexChangedEventArgs e)
    {
        gvMyTasks.Rebind();
    }

    protected void btnRefresh_Click(object sender, EventArgs e)
    {
        ddlFilterStatus.ClearSelection();
        ddlFilterPriority.ClearSelection();
        LoadMyTaskSummary();
        gvMyTasks.Rebind();
    }
    #endregion
}
