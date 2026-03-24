using System;
using System.Web;
using System.Web.UI;

public partial class SiteMaster : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["EmpCode"] != null && Session["EmpName"] != null)
            {
                lblUserName.Text = "Welcome, " + Session["EmpName"].ToString();
            }
            else
            {
                Response.Redirect("~/Default.aspx");
            }
        }
    }

    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("~/Default.aspx");
    }

    protected void RadMenu1_ItemClick(object sender, Telerik.Web.UI.RadMenuEventArgs e)
    {
        // Menu item click handling if needed
    }
}
