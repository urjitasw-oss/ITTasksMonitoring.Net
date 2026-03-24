using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using Telerik.Web.UI;

public partial class FrmDepartmentMaster : System.Web.UI.Page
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
    }
    #endregion

    #region Save
    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        int deptId = Convert.ToInt32(hdnDepartmentId.Value);
        string userName = Session["EmpName"].ToString();

        if (deptId == 0)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@DepartmentName", txtDepartmentName.Text.Trim()),
                new SqlParameter("@DepartmentCode", txtDepartmentCode.Text.Trim()),
                new SqlParameter("@IsActive", chkActive.Checked),
                new SqlParameter("@CreatedBy", userName)
            };
            db.ExecuteNonQuery("INSERT INTO ITDepartment (DepartmentName, DepartmentCode, IsActive, CreatedBy, CreatedDate) VALUES (@DepartmentName, @DepartmentCode, @IsActive, @CreatedBy, GETDATE())", parameters);
            lblMessage.Text = "Department added successfully.";
            lblMessage.ForeColor = System.Drawing.Color.Green;
        }
        else
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@DepartmentId", deptId),
                new SqlParameter("@DepartmentName", txtDepartmentName.Text.Trim()),
                new SqlParameter("@DepartmentCode", txtDepartmentCode.Text.Trim()),
                new SqlParameter("@IsActive", chkActive.Checked)
            };
            db.ExecuteNonQuery("UPDATE ITDepartment SET DepartmentName = @DepartmentName, DepartmentCode = @DepartmentCode, IsActive = @IsActive WHERE DepartmentId = @DepartmentId", parameters);
            lblMessage.Text = "Department updated successfully.";
            lblMessage.ForeColor = System.Drawing.Color.Green;
        }

        ClearForm();
        gvDepartments.Rebind();
    }
    #endregion

    #region Clear
    protected void btnClear_Click(object sender, EventArgs e)
    {
        ClearForm();
    }

    private void ClearForm()
    {
        hdnDepartmentId.Value = "0";
        txtDepartmentName.Text = "";
        txtDepartmentCode.Text = "";
        chkActive.Checked = true;
    }
    #endregion

    #region Grid
    protected void gvDepartments_NeedDataSource(object sender, GridNeedDataSourceEventArgs e)
    {
        DataTable dt = db.GetDataTable("SELECT * FROM ITDepartment ORDER BY DepartmentName");
        gvDepartments.DataSource = dt;
    }

    protected void gvDepartments_ItemCommand(object sender, GridCommandEventArgs e)
    {
        if (e.CommandName == "EditDept")
        {
            GridDataItem item = (GridDataItem)e.Item;
            string deptId = item.GetDataKeyValue("DepartmentId").ToString();

            SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@DepartmentId", Convert.ToInt32(deptId)) };
            DataTable dt = db.GetDataTable("SELECT * FROM ITDepartment WHERE DepartmentId = @DepartmentId", parameters);

            if (dt.Rows.Count > 0)
            {
                hdnDepartmentId.Value = deptId;
                txtDepartmentName.Text = dt.Rows[0]["DepartmentName"].ToString();
                txtDepartmentCode.Text = dt.Rows[0]["DepartmentCode"].ToString();
                chkActive.Checked = Convert.ToBoolean(dt.Rows[0]["IsActive"]);
                lblMessage.Text = "";
            }
        }
    }
    #endregion
}
