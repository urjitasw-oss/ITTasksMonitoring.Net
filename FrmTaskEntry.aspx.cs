using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using Telerik.Web.UI;

public partial class FrmTaskEntry : System.Web.UI.Page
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
            LoadDropdowns();

            string taskId = Request.QueryString["TaskId"];
            if (!string.IsNullOrEmpty(taskId) && taskId != "0")
            {
                hdnTaskId.Value = taskId;
                lblFormTitle.Text = "Edit Task";
                LoadTaskDetails(Convert.ToInt32(taskId));
                pnlComments.Visible = true;
            }
            else
            {
                dtStartDate.SelectedDate = DateTime.Now;
                if (ddlStatus.Items.Count > 0)
                    ddlStatus.SelectedIndex = 0;
            }
        }
    }
    #endregion

    #region Load Dropdowns
    private void LoadDropdowns()
    {
        // Status
        DataTable dtStatus = db.GetDataTable("SELECT StatusId, StatusName FROM ITTaskStatus WHERE IsActive = 1 ORDER BY DisplayOrder");
        ddlStatus.DataSource = dtStatus;
        ddlStatus.DataBind();
        ddlStatus.Items.Insert(0, new RadComboBoxItem("-- Select --", ""));

        // Category
        DataTable dtCategory = db.GetDataTable("SELECT CategoryId, CategoryName FROM ITTaskCategory WHERE IsActive = 1 ORDER BY CategoryName");
        ddlCategory.DataSource = dtCategory;
        ddlCategory.DataBind();
        ddlCategory.Items.Insert(0, new RadComboBoxItem("-- Select --", ""));

        // Department
        DataTable dtDept = db.GetDataTable("SELECT DepartmentId, DepartmentName FROM ITDepartment WHERE IsActive = 1 ORDER BY DepartmentName");
        ddlDepartment.DataSource = dtDept;
        ddlDepartment.DataBind();
        ddlDepartment.Items.Insert(0, new RadComboBoxItem("-- Select --", ""));

        // Priority
        DataTable dtPriority = db.GetDataTable("SELECT PriorityId, PriorityName FROM ITTaskPriority WHERE IsActive = 1 ORDER BY DisplayOrder");
        ddlPriority.DataSource = dtPriority;
        ddlPriority.DataBind();
        ddlPriority.Items.Insert(0, new RadComboBoxItem("-- Select --", ""));

        // Assigned To (Employees)
        DataTable dtEmp = db.GetDataTable("SELECT EmpId, EmpName FROM ITEmployee WHERE IsActive = 1 ORDER BY EmpName");
        ddlAssignedTo.DataSource = dtEmp;
        ddlAssignedTo.DataBind();
        ddlAssignedTo.Items.Insert(0, new RadComboBoxItem("-- Select --", ""));
    }
    #endregion

    #region Load Task Details
    private void LoadTaskDetails(int taskId)
    {
        SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@TaskId", taskId) };
        DataTable dt = db.GetDataTable("SELECT * FROM ITTasks WHERE TaskId = @TaskId", parameters);

        if (dt.Rows.Count > 0)
        {
            DataRow dr = dt.Rows[0];
            txtTaskNo.Text = dr["TaskNo"].ToString();
            txtTaskTitle.Text = dr["TaskTitle"].ToString();
            txtDescription.Text = dr["Description"].ToString();

            if (dr["CategoryId"] != DBNull.Value)
                ddlCategory.SelectedValue = dr["CategoryId"].ToString();
            if (dr["DepartmentId"] != DBNull.Value)
                ddlDepartment.SelectedValue = dr["DepartmentId"].ToString();
            if (dr["PriorityId"] != DBNull.Value)
                ddlPriority.SelectedValue = dr["PriorityId"].ToString();
            if (dr["StatusId"] != DBNull.Value)
                ddlStatus.SelectedValue = dr["StatusId"].ToString();
            if (dr["AssignedTo"] != DBNull.Value)
                ddlAssignedTo.SelectedValue = dr["AssignedTo"].ToString();

            if (dr["StartDate"] != DBNull.Value)
                dtStartDate.SelectedDate = Convert.ToDateTime(dr["StartDate"]);
            if (dr["DueDate"] != DBNull.Value)
                dtDueDate.SelectedDate = Convert.ToDateTime(dr["DueDate"]);
            if (dr["CompletedDate"] != DBNull.Value)
                dtCompletedDate.SelectedDate = Convert.ToDateTime(dr["CompletedDate"]);

            if (dr["EstimatedHours"] != DBNull.Value)
                txtEstimatedHours.Value = Convert.ToDouble(dr["EstimatedHours"]);
            if (dr["ActualHours"] != DBNull.Value)
                txtActualHours.Value = Convert.ToDouble(dr["ActualHours"]);
            if (dr["PercentComplete"] != DBNull.Value)
                sliderPercent.Value = Convert.ToDecimal(dr["PercentComplete"]);

            txtRemarks.Text = dr["Remarks"].ToString();
        }
    }
    #endregion

    #region Save Button Click
    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid)
            return;

        int taskId = Convert.ToInt32(hdnTaskId.Value);
        string userName = Session["EmpName"].ToString();

        SqlParameter[] parameters = new SqlParameter[]
        {
            new SqlParameter("@TaskId", taskId),
            new SqlParameter("@TaskTitle", txtTaskTitle.Text.Trim()),
            new SqlParameter("@Description", txtDescription.Text.Trim()),
            new SqlParameter("@CategoryId", string.IsNullOrEmpty(ddlCategory.SelectedValue) ? (object)DBNull.Value : Convert.ToInt32(ddlCategory.SelectedValue)),
            new SqlParameter("@DepartmentId", string.IsNullOrEmpty(ddlDepartment.SelectedValue) ? (object)DBNull.Value : Convert.ToInt32(ddlDepartment.SelectedValue)),
            new SqlParameter("@AssignedTo", string.IsNullOrEmpty(ddlAssignedTo.SelectedValue) ? (object)DBNull.Value : Convert.ToInt32(ddlAssignedTo.SelectedValue)),
            new SqlParameter("@AssignedBy", Session["EmpId"] != null ? Convert.ToInt32(Session["EmpId"]) : (object)DBNull.Value),
            new SqlParameter("@PriorityId", string.IsNullOrEmpty(ddlPriority.SelectedValue) ? (object)DBNull.Value : Convert.ToInt32(ddlPriority.SelectedValue)),
            new SqlParameter("@StatusId", string.IsNullOrEmpty(ddlStatus.SelectedValue) ? (object)DBNull.Value : Convert.ToInt32(ddlStatus.SelectedValue)),
            new SqlParameter("@StartDate", dtStartDate.SelectedDate.HasValue ? (object)dtStartDate.SelectedDate.Value : DBNull.Value),
            new SqlParameter("@DueDate", dtDueDate.SelectedDate.HasValue ? (object)dtDueDate.SelectedDate.Value : DBNull.Value),
            new SqlParameter("@CompletedDate", dtCompletedDate.SelectedDate.HasValue ? (object)dtCompletedDate.SelectedDate.Value : DBNull.Value),
            new SqlParameter("@EstimatedHours", txtEstimatedHours.Value.HasValue ? (object)txtEstimatedHours.Value.Value : 0),
            new SqlParameter("@ActualHours", txtActualHours.Value.HasValue ? (object)txtActualHours.Value.Value : 0),
            new SqlParameter("@PercentComplete", (int)sliderPercent.Value),
            new SqlParameter("@Remarks", txtRemarks.Text.Trim()),
            new SqlParameter("@UserName", userName)
        };

        DataTable result = db.GetDataTable("EXEC sp_InsertUpdateTask @TaskId, @TaskTitle, @Description, @CategoryId, @DepartmentId, @AssignedTo, @AssignedBy, @PriorityId, @StatusId, @StartDate, @DueDate, @CompletedDate, @EstimatedHours, @ActualHours, @PercentComplete, @Remarks, @UserName", parameters);

        if (result.Rows.Count > 0)
        {
            string newTaskId = result.Rows[0]["TaskId"].ToString();
            if (taskId == 0)
            {
                lblMessage.Text = "Task created successfully. Task ID: " + newTaskId;
                lblMessage.ForeColor = System.Drawing.Color.Green;
                hdnTaskId.Value = newTaskId;
                pnlComments.Visible = true;

                // Reload to show task number
                LoadTaskDetails(Convert.ToInt32(newTaskId));
                lblFormTitle.Text = "Edit Task";
            }
            else
            {
                lblMessage.Text = "Task updated successfully.";
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
        }
        else
        {
            lblMessage.Text = "Error saving task. Please try again.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
        }
    }
    #endregion

    #region Clear Button Click
    protected void btnClear_Click(object sender, EventArgs e)
    {
        hdnTaskId.Value = "0";
        txtTaskNo.Text = "";
        txtTaskTitle.Text = "";
        txtDescription.Text = "";
        ddlCategory.ClearSelection();
        ddlDepartment.ClearSelection();
        ddlPriority.ClearSelection();
        ddlStatus.SelectedIndex = 0;
        ddlAssignedTo.ClearSelection();
        dtStartDate.SelectedDate = DateTime.Now;
        dtDueDate.Clear();
        dtCompletedDate.Clear();
        txtEstimatedHours.Value = null;
        txtActualHours.Value = null;
        sliderPercent.Value = 0;
        txtRemarks.Text = "";
        lblMessage.Text = "";
        lblFormTitle.Text = "New Task Entry";
        pnlComments.Visible = false;
    }
    #endregion

    #region Back Button Click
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

        int taskId = Convert.ToInt32(hdnTaskId.Value);
        if (taskId == 0) return;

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
        int taskId = Convert.ToInt32(hdnTaskId.Value);
        if (taskId > 0)
        {
            SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@TaskId", taskId) };
            DataTable dt = db.GetDataTable("SELECT * FROM ITTaskComments WHERE TaskId = @TaskId ORDER BY CommentDate DESC", parameters);
            gvComments.DataSource = dt;
        }
        else
        {
            gvComments.DataSource = new DataTable();
        }
    }
    #endregion
}
