using System;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Web.UI;
using Telerik.Web.UI;

public partial class FrmTaskView : System.Web.UI.Page
{
    DBHelper db = new DBHelper();
    private int taskId = 0;

    #region Page Load
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["EmpCode"] == null || Session["EmpName"] == null)
        {
            Session["MainMsg"] = "Session Expired";
            Response.Redirect("~/Default.aspx");
            return;
        }

        if (Request.QueryString["TaskId"] != null)
        {
            int.TryParse(Request.QueryString["TaskId"], out taskId);
        }

        if (taskId == 0)
        {
            Response.Redirect("~/FrmTaskList.aspx");
            return;
        }

        if (!IsPostBack)
        {
            LoadTaskDetails();
        }
    }
    #endregion

    #region Load Task Details
    private void LoadTaskDetails()
    {
        SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@TaskId", taskId) };
        DataTable dt = db.GetDataTable("SELECT * FROM vw_ITTaskDetails WHERE TaskId = @TaskId", parameters);

        if (dt.Rows.Count > 0)
        {
            DataRow dr = dt.Rows[0];

            lblTaskNo.Text = dr["TaskNo"].ToString();
            lblTaskTitle.Text = dr["TaskTitle"].ToString();
            lblDescription.Text = dr["Description"].ToString();
            lblCategory.Text = dr["CategoryName"].ToString();
            lblDepartment.Text = dr["DepartmentName"].ToString();
            lblAssignedTo.Text = dr["AssignedToName"].ToString();
            lblAssignedBy.Text = dr["AssignedByName"].ToString();

            // Status with styling
            string statusName = dr["StatusName"].ToString();
            lblStatus.Text = statusName;
            switch (statusName)
            {
                case "New":
                    lblStatus.CssClass = "status-badge status-new";
                    break;
                case "In Progress":
                    lblStatus.CssClass = "status-badge status-inprogress";
                    break;
                case "Completed":
                    lblStatus.CssClass = "status-badge status-completed";
                    break;
                case "On Hold":
                    lblStatus.CssClass = "status-badge status-onhold";
                    break;
                default:
                    lblStatus.CssClass = "status-badge";
                    break;
            }

            // Priority with styling
            string priorityName = dr["PriorityName"].ToString();
            lblPriority.Text = priorityName;
            if (priorityName == "Critical")
                lblPriority.CssClass = "priority-critical";
            else if (priorityName == "High")
                lblPriority.CssClass = "priority-high";

            // Due Status
            string dueStatus = dr["DueStatus"].ToString();
            lblDueStatus.Text = dueStatus;
            if (dueStatus == "Overdue")
                lblDueStatus.CssClass = "overdue-text";
            else if (dueStatus == "Due Soon")
                lblDueStatus.CssClass = "due-soon-text";

            // Dates
            if (dr["StartDate"] != DBNull.Value)
                lblStartDate.Text = Convert.ToDateTime(dr["StartDate"]).ToString("yyyy/MM/dd");
            if (dr["DueDate"] != DBNull.Value)
                lblDueDate.Text = Convert.ToDateTime(dr["DueDate"]).ToString("yyyy/MM/dd");
            if (dr["CompletedDate"] != DBNull.Value)
                lblCompletedDate.Text = Convert.ToDateTime(dr["CompletedDate"]).ToString("yyyy/MM/dd");

            // Hours
            lblEstimatedHours.Text = dr["EstimatedHours"].ToString();
            lblActualHours.Text = dr["ActualHours"].ToString();

            // Percent Complete with progress bar
            int percent = 0;
            if (dr["PercentComplete"] != DBNull.Value)
                percent = Convert.ToInt32(dr["PercentComplete"]);
            lblPercentComplete.Text = percent.ToString() + "%";
            progressBar.Style["width"] = percent.ToString() + "%";
            if (percent >= 75)
                progressBar.Style["background-color"] = "#4caf50";
            else if (percent >= 50)
                progressBar.Style["background-color"] = "#ff9800";
            else if (percent >= 25)
                progressBar.Style["background-color"] = "#ff5722";
            else
                progressBar.Style["background-color"] = "#f44336";

            lblRemarks.Text = dr["Remarks"].ToString();
            lblCreatedBy.Text = dr["CreatedBy"].ToString();
            if (dr["CreatedDate"] != DBNull.Value)
                lblCreatedDate.Text = Convert.ToDateTime(dr["CreatedDate"]).ToString("yyyy/MM/dd HH:mm");
            lblModifiedBy.Text = dr["ModifiedBy"].ToString();
            if (dr["ModifiedDate"] != DBNull.Value)
                lblModifiedDate.Text = Convert.ToDateTime(dr["ModifiedDate"]).ToString("yyyy/MM/dd HH:mm");
        }
    }
    #endregion

    #region Button Events
    protected void btnEdit_Click(object sender, EventArgs e)
    {
        Response.Redirect("FrmTaskEntry.aspx?TaskId=" + taskId);
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/FrmTaskList.aspx");
    }
    #endregion

    #region Add Comment
    protected void btnAddComment_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(txtComment.Text.Trim()))
            return;

        string userName = Session["EmpName"].ToString();
        SqlParameter[] parameters = new SqlParameter[]
        {
            new SqlParameter("@TaskId", taskId),
            new SqlParameter("@Comment", txtComment.Text.Trim()),
            new SqlParameter("@CommentBy", userName)
        };

        db.ExecuteNonQuery("INSERT INTO ITTaskComments (TaskId, Comment, CommentBy, CommentDate) VALUES (@TaskId, @Comment, @CommentBy, GETDATE())", parameters);
        txtComment.Text = "";
        gvComments.Rebind();
    }
    #endregion

    #region Comments Grid
    protected void gvComments_NeedDataSource(object sender, GridNeedDataSourceEventArgs e)
    {
        SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@TaskId", taskId) };
        DataTable dt = db.GetDataTable("SELECT * FROM ITTaskComments WHERE TaskId = @TaskId ORDER BY CommentDate DESC", parameters);
        gvComments.DataSource = dt;
    }
    #endregion

    #region History Grid
    protected void gvHistory_NeedDataSource(object sender, GridNeedDataSourceEventArgs e)
    {
        SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@TaskId", taskId) };
        DataTable dt = db.GetDataTable("SELECT * FROM ITTaskHistory WHERE TaskId = @TaskId ORDER BY ChangedDate DESC", parameters);
        gvHistory.DataSource = dt;
    }
    #endregion
}
