using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using Telerik.Web.UI;

public partial class FrmCategoryMaster : System.Web.UI.Page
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

        int categoryId = Convert.ToInt32(hdnCategoryId.Value);
        string userName = Session["EmpName"].ToString();

        if (categoryId == 0)
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@CategoryName", txtCategoryName.Text.Trim()),
                new SqlParameter("@Description", txtCategoryDesc.Text.Trim()),
                new SqlParameter("@IsActive", chkActive.Checked),
                new SqlParameter("@CreatedBy", userName)
            };
            db.ExecuteNonQuery("INSERT INTO ITTaskCategory (CategoryName, Description, IsActive, CreatedBy, CreatedDate) VALUES (@CategoryName, @Description, @IsActive, @CreatedBy, GETDATE())", parameters);
            lblMessage.Text = "Category added successfully.";
            lblMessage.ForeColor = System.Drawing.Color.Green;
        }
        else
        {
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@CategoryId", categoryId),
                new SqlParameter("@CategoryName", txtCategoryName.Text.Trim()),
                new SqlParameter("@Description", txtCategoryDesc.Text.Trim()),
                new SqlParameter("@IsActive", chkActive.Checked)
            };
            db.ExecuteNonQuery("UPDATE ITTaskCategory SET CategoryName = @CategoryName, Description = @Description, IsActive = @IsActive WHERE CategoryId = @CategoryId", parameters);
            lblMessage.Text = "Category updated successfully.";
            lblMessage.ForeColor = System.Drawing.Color.Green;
        }

        ClearForm();
        gvCategories.Rebind();
    }
    #endregion

    #region Clear
    protected void btnClear_Click(object sender, EventArgs e)
    {
        ClearForm();
    }

    private void ClearForm()
    {
        hdnCategoryId.Value = "0";
        txtCategoryName.Text = "";
        txtCategoryDesc.Text = "";
        chkActive.Checked = true;
    }
    #endregion

    #region Grid
    protected void gvCategories_NeedDataSource(object sender, GridNeedDataSourceEventArgs e)
    {
        DataTable dt = db.GetDataTable("SELECT * FROM ITTaskCategory ORDER BY CategoryName");
        gvCategories.DataSource = dt;
    }

    protected void gvCategories_ItemCommand(object sender, GridCommandEventArgs e)
    {
        if (e.CommandName == "EditCategory")
        {
            GridDataItem item = (GridDataItem)e.Item;
            string categoryId = item.GetDataKeyValue("CategoryId").ToString();

            SqlParameter[] parameters = new SqlParameter[] { new SqlParameter("@CategoryId", Convert.ToInt32(categoryId)) };
            DataTable dt = db.GetDataTable("SELECT * FROM ITTaskCategory WHERE CategoryId = @CategoryId", parameters);

            if (dt.Rows.Count > 0)
            {
                hdnCategoryId.Value = categoryId;
                txtCategoryName.Text = dt.Rows[0]["CategoryName"].ToString();
                txtCategoryDesc.Text = dt.Rows[0]["Description"].ToString();
                chkActive.Checked = Convert.ToBoolean(dt.Rows[0]["IsActive"]);
                lblMessage.Text = "";
            }
        }
    }
    #endregion
}
