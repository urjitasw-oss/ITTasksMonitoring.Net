using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Default : System.Web.UI.Page
{
    DBHelper db = new DBHelper();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["EmpCode"] != null && Session["EmpName"] != null)
            {
                Response.Redirect("~/Dashboard.aspx");
            }
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string empCode = txtEmpCode.Text.Trim();
        string password = txtPassword.Text.Trim();

        if (string.IsNullOrEmpty(empCode) || string.IsNullOrEmpty(password))
        {
            lblMessage.Text = "Please enter Employee Code and Password.";
            return;
        }

        SqlParameter[] parameters = new SqlParameter[]
        {
            new SqlParameter("@EmpCode", empCode),
            new SqlParameter("@Password", password)
        };

        DataTable dt = db.GetDataTable(
            "SELECT EmpId, EmpCode, EmpName, Designation, DepartmentId FROM ITEmployee WHERE EmpCode = @EmpCode AND EmpCode = @Password AND IsActive = 1",
            parameters);

        if (dt.Rows.Count > 0)
        {
            Session["EmpId"] = dt.Rows[0]["EmpId"].ToString();
            Session["EmpCode"] = dt.Rows[0]["EmpCode"].ToString();
            Session["EmpName"] = dt.Rows[0]["EmpName"].ToString();
            Session["Designation"] = dt.Rows[0]["Designation"].ToString();
            Session["DepartmentId"] = dt.Rows[0]["DepartmentId"].ToString();
            Session["MyConn"] = GlobalClassCS.GetConnectionString();

            Response.Redirect("~/Dashboard.aspx");
        }
        else
        {
            lblMessage.Text = "Invalid Employee Code or Password. Please try again.";
        }
    }
}
