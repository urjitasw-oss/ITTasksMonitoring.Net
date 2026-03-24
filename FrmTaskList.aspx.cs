using System;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Web.UI;
using System.Web.UI.WebControls;
using Telerik.Web.UI;

public partial class FrmTaskList : System.Web.UI.Page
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
        }
    }
    #endregion

    #region Load Filter Dropdowns
    private void LoadFilterDropdowns()
    {
        // Status
        DataTable dtStatus = db.GetDataTable("SELECT StatusId, StatusName FROM ITTaskStatus WHERE IsActive = 1 ORDER BY DisplayOrder");
        ddlFilterStatus.DataSource = dtStatus;
        ddlFilterStatus.DataBind();
        ddlFilterStatus.Items.Insert(0, new RadComboBoxItem("All", ""));

        // Priority
        DataTable dtPriority = db.GetDataTable("SELECT PriorityId, PriorityName FROM ITTaskPriority WHERE IsActive = 1 ORDER BY DisplayOrder");
        ddlFilterPriority.DataSource = dtPriority;
        ddlFilterPriority.DataBind();
        ddlFilterPriority.Items.Insert(0, new RadComboBoxItem("All", ""));

        // Category
        DataTable dtCategory = db.GetDataTable("SELECT CategoryId, CategoryName FROM ITTaskCategory WHERE IsActive = 1 ORDER BY CategoryName");
        ddlFilterCategory.DataSource = dtCategory;
        ddlFilterCategory.DataBind();
        ddlFilterCategory.Items.Insert(0, new RadComboBoxItem("All", ""));

        // Department
        DataTable dtDept = db.GetDataTable("SELECT DepartmentId, DepartmentName FROM ITDepartment WHERE IsActive = 1 ORDER BY DepartmentName");
        ddlFilterDepartment.DataSource = dtDept;
        ddlFilterDepartment.DataBind();
        ddlFilterDepartment.Items.Insert(0, new RadComboBoxItem("All", ""));

        // Assigned To
        DataTable dtEmp = db.GetDataTable("SELECT EmpId, EmpName FROM ITEmployee WHERE IsActive = 1 ORDER BY EmpName");
        ddlFilterAssignedTo.DataSource = dtEmp;
        ddlFilterAssignedTo.DataBind();
        ddlFilterAssignedTo.Items.Insert(0, new RadComboBoxItem("All", ""));
    }
    #endregion

    #region Build Filter Query
    private string BuildFilterQuery()
    {
        string query = "SELECT * FROM vw_ITTaskDetails WHERE 1=1";

        if (!string.IsNullOrEmpty(ddlFilterStatus.SelectedValue))
            query += " AND StatusId = " + ddlFilterStatus.SelectedValue;

        if (!string.IsNullOrEmpty(ddlFilterPriority.SelectedValue))
            query += " AND PriorityId = " + ddlFilterPriority.SelectedValue;

        if (!string.IsNullOrEmpty(ddlFilterCategory.SelectedValue))
            query += " AND CategoryId = " + ddlFilterCategory.SelectedValue;

        if (!string.IsNullOrEmpty(ddlFilterDepartment.SelectedValue))
            query += " AND DepartmentId = " + ddlFilterDepartment.SelectedValue;

        if (!string.IsNullOrEmpty(ddlFilterAssignedTo.SelectedValue))
            query += " AND AssignedTo = " + ddlFilterAssignedTo.SelectedValue;

        if (dtFromDate.SelectedDate.HasValue)
            query += " AND StartDate >= '" + dtFromDate.SelectedDate.Value.ToString("yyyy-MM-dd") + "'";

        if (dtToDate.SelectedDate.HasValue)
            query += " AND DueDate <= '" + dtToDate.SelectedDate.Value.ToString("yyyy-MM-dd") + " 23:59:59'";

        if (!string.IsNullOrEmpty(txtSearch.Text.Trim()))
            query += " AND (TaskTitle LIKE '%" + txtSearch.Text.Trim().Replace("'", "''") + "%' OR TaskNo LIKE '%" + txtSearch.Text.Trim().Replace("'", "''") + "%')";

        query += " ORDER BY CreatedDate DESC";
        return query;
    }
    #endregion

    #region Grid Need Data Source
    protected void gvTaskList_NeedDataSource(object sender, GridNeedDataSourceEventArgs e)
    {
        string query = BuildFilterQuery();
        DataTable dt = db.GetDataTable(query);
        gvTaskList.DataSource = dt;
    }
    #endregion

    #region Grid Item Command
    protected void gvTaskList_ItemCommand(object sender, GridCommandEventArgs e)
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
    protected void gvTaskList_ItemDataBound(object sender, GridItemEventArgs e)
    {
        if (e.Item is GridDataItem)
        {
            GridDataItem item = (GridDataItem)e.Item;
            string dueStatus = item["DueStatus"].Text;
            string priority = item["PriorityName"].Text;

            // Highlight overdue tasks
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

            // Highlight priority
            if (priority == "Critical")
            {
                item["PriorityName"].ForeColor = Color.DarkRed;
                item["PriorityName"].Font.Bold = true;
            }
            else if (priority == "High")
            {
                item["PriorityName"].ForeColor = Color.OrangeRed;
                item["PriorityName"].Font.Bold = true;
            }
        }
    }
    #endregion

    #region Button Events
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        gvTaskList.Rebind();
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        ddlFilterStatus.ClearSelection();
        ddlFilterPriority.ClearSelection();
        ddlFilterCategory.ClearSelection();
        ddlFilterDepartment.ClearSelection();
        ddlFilterAssignedTo.ClearSelection();
        dtFromDate.Clear();
        dtToDate.Clear();
        txtSearch.Text = "";
        gvTaskList.Rebind();
    }

    protected void btnNewTask_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/FrmTaskEntry.aspx");
    }

    protected void btnExport_Click(object sender, EventArgs e)
    {
        gvTaskList.MasterTableView.ExportToExcel();
    }
    #endregion
}
