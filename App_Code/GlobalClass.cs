using System;
using System.Configuration;
using System.Web;

/// <summary>
/// Global class for shared properties and utility methods
/// </summary>
public static class GlobalClassCS
{
    public static string DBConn = string.Empty;

    public static string GetConnectionString()
    {
        return ConfigurationManager.ConnectionStrings["aboraborr"].ConnectionString;
    }

    public static string GetCurrentUser()
    {
        if (HttpContext.Current.Session["EmpName"] != null)
            return HttpContext.Current.Session["EmpName"].ToString();
        return string.Empty;
    }

    public static string GetCurrentEmpCode()
    {
        if (HttpContext.Current.Session["EmpCode"] != null)
            return HttpContext.Current.Session["EmpCode"].ToString();
        return string.Empty;
    }

    public static int GetCurrentEmpId()
    {
        if (HttpContext.Current.Session["EmpId"] != null)
        {
            int empId = 0;
            int.TryParse(HttpContext.Current.Session["EmpId"].ToString(), out empId);
            return empId;
        }
        return 0;
    }
}
