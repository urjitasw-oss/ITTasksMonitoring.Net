using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using Telerik.Web.UI;

public partial class FrmEmployeeMaster : System.Web.UI.Page
{
    DBHelper db = new DBHelper();

    #region Page Load
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["EmpCode"] == null || Session["EmpName"] == null)
        {
            Response.Redirect("~/Default.aspx");
            return;
        }

        if (!IsPostBack)
        {
            LoadDepartments();
        }
    }
    #endregion

    #region Load Departments
    private void LoadDepartments()
    {
        DataTable dt = db.GetDataTable("SELECT DepartmentId, DepartmentName FROM ITDepartment WHERE IsActive = 1 ORDER BY DepartmentName");
        ddlDepartment.DataSource = dt;
        ddlDepartment.DataBind();
        ddlDepartment.Items.Insert(0, new RadComboBoxItem("-- Select --", ""));
    }
    #endregion

    #region Save
    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        int empId = Convert.ToInt32(hdnEmpId.Value);
        string userName = Session["EmpName"].ToString();

        if (empId == 0)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@EmpCode", txtEmpCode.Text.Trim()),
                new SqlParameter("@EmpName", txtEmpName.Text.Trim()),
                new SqlParameter("@DepartmentId", string.IsNullOrEmpty(ddlDepartment.SelectedValue) ? (object)DBNull.Value : Convert.ToInt32(ddlDepartment.SelectedValue)),
                new SqlParameter("@Designation", txtDesignation.Text.Trim()),
                new SqlParameter("@Email", txtEmail.Text.Trim()),
                new SqlParameter("@Phone", txtPhone.Text.Trim()),
                new SqlParameter("@IsActive", chkActive.Checked),
                new SqlParameter("@CreatedBy", userName)
            };
            db.ExecuteNonQuery("INSERT INTO ITEmployee (EmpCode, EmpName, DepartmentId, Designation, Email, Phone, IsActive, CreatedBy, CreatedDate) VALUES (@EmpCode, @EmpName, @DepartmentId, @Designation, @Email, @Phone, @IsActive, @CreatedBy, GETDATE())", parameters);
            lblMessage.Text = "Employee added successfully.";
            lblMessage.ForeColor = System.Drawing.Color.Green;
        }
        else
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@EmpId", empId),
                new SqlParameter("@EmpCode", txtEmpCode.Text.Trim()),
                new SqlParameter("@EmpName", txtEmpName.Text.Trim()),
                new SqlParameter("@DepartmentId", string.IsNullOrEmpty(ddlDepartment.SelectedValue) ? (object)DBNull.Value : Convert.ToInt32(ddlDepartment.SelectedValue)),
                new SqlParameter("@Designation", txtDesignation.Text.Trim()),
                new SqlParameter("@Email", txtEmail.Text.Trim()),
                new SqlParameter("@Phone", txtPhone.Text.Trim()),
                new SqlParameter("@IsActive", chkActive.Checked)
            };
            db.ExecuteNonQuery("UPDATE ITEmployee SET EmpCode = @EmpCode, EmpName = @EmpName, DepartmentId = @DepartmentId, Designation = @Designation, Email = @Email, Phone = @Phone, IsActive = @IsActive WHERE EmpId = @EmpId", parameters);
            lblMessage.Text = "Employee updated successfully.";
            lblMessage.ForeColor = System.Drawing.Color.Green;
        }

        ClearForm();
        gvEmployees.Rebind();
    }
    #endregion

    #region Clear
    protected void btnClear_Click(object sender, EventArgs e)
    {
        ClearForm();
    }

    private void ClearForm()
    {
        hdnEmpId.Value = "0";
        txtEmpCode.Text = "";
        txtEmpName.Text = "";
        ddlDepartment.ClearSelection();
        txtDesignation.Text = "";
        txtEmail.Text = "";
        txtPhone.Text = "";
        chkActive.Checked = true;
    }
    #endregion

    #region Grid
    protected void gvEmployees_NeedDataSource(object sender, GridNeedDataSourceEventArgs e)
    {
        DataTable dt = db.GetDataTable("SELECT e.*, d.DepartmentName FROM ITEmployee e LEFT JOIN ITDepartment d ON e.DepartmentId = d.DepartmentId ORDER BY e.EmpName");
        gvEmployees.DataSource = dt;
    }

    protected void gvEmployees_ItemCommand(object sender, GridCommandEventArgs e)
    {
        if (e.CommandName == "EditEmp")
        {
            GridDataItem item = (GridDataItem)e.Item;
            string empId = item.GetDataKeyValue("EmpId").ToString();

            SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@EmpId", Convert.ToInt32(empId)) };
            DataTable dt = db.GetDataTable("SELECT * FROM ITEmployee WHERE EmpId = @EmpId", parameters);

            if (dt.Rows.Count > 0)
            {
                hdnEmpId.Value = empId;
                txtEmpCode.Text = dt.Rows[0]["EmpCode"].ToString();
                txtEmpName.Text = dt.Rows[0]["EmpName"].ToString();
                if (dt.Rows[0]["DepartmentId"] != DBNull.Value)
                    ddlDepartment.SelectedValue = dt.Rows[0]["DepartmentId"].ToString();
                txtDesignation.Text = dt.Rows[0]["Designation"].ToString();
                txtEmail.Text = dt.Rows[0]["Email"].ToString();
                txtPhone.Text = dt.Rows[0]["Phone"].ToString();
                chkActive.Checked = Convert.ToBoolean(dt.Rows[0]["IsActive"]);
                lblMessage.Text = "";
            }
        }
    }
    #endregion
}
