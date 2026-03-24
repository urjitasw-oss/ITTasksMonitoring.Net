using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

/// <summary>
/// Database helper class for ADO.NET operations
/// </summary>
public class DBHelper
{
    private string connectionString;

    public DBHelper()
    {
        connectionString = ConfigurationManager.ConnectionStrings["aboraborr"].ConnectionString;
    }

    public DBHelper(string connString)
    {
        connectionString = connString;
    }

    #region GetDataTable
    public DataTable GetDataTable(string query)
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection(connectionString);
        try
        {
            con.Open();
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            da.Fill(dt);
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("DBHelper.GetDataTable Error: " + ex.Message);
        }
        finally
        {
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        return dt;
    }
    #endregion

    #region GetDataTable with Parameters
    public DataTable GetDataTable(string query, SqlParameter[] parameters)
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection(connectionString);
        try
        {
            con.Open();
            SqlCommand cmd = new SqlCommand(query, con);
            if (parameters != null)
            {
                cmd.Parameters.AddRange(parameters);
            }
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("DBHelper.GetDataTable Error: " + ex.Message);
        }
        finally
        {
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        return dt;
    }
    #endregion

    #region GetDataSet
    public DataSet GetDataSet(string query)
    {
        DataSet ds = new DataSet();
        SqlConnection con = new SqlConnection(connectionString);
        try
        {
            con.Open();
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            da.Fill(ds);
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("DBHelper.GetDataSet Error: " + ex.Message);
        }
        finally
        {
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        return ds;
    }
    #endregion

    #region GetDataSet with Parameters
    public DataSet GetDataSet(string spName, SqlParameter[] parameters)
    {
        DataSet ds = new DataSet();
        SqlConnection con = new SqlConnection(connectionString);
        try
        {
            con.Open();
            SqlCommand cmd = new SqlCommand(spName, con);
            cmd.CommandType = CommandType.StoredProcedure;
            if (parameters != null)
            {
                cmd.Parameters.AddRange(parameters);
            }
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(ds);
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("DBHelper.GetDataSet SP Error: " + ex.Message);
        }
        finally
        {
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        return ds;
    }
    #endregion

    #region ExecuteNonQuery
    public int ExecuteNonQuery(string query)
    {
        int result = 0;
        SqlConnection con = new SqlConnection(connectionString);
        try
        {
            con.Open();
            SqlCommand cmd = new SqlCommand(query, con);
            result = cmd.ExecuteNonQuery();
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("DBHelper.ExecuteNonQuery Error: " + ex.Message);
        }
        finally
        {
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        return result;
    }
    #endregion

    #region ExecuteNonQuery with Parameters
    public int ExecuteNonQuery(string query, SqlParameter[] parameters)
    {
        int result = 0;
        SqlConnection con = new SqlConnection(connectionString);
        try
        {
            con.Open();
            SqlCommand cmd = new SqlCommand(query, con);
            if (parameters != null)
            {
                cmd.Parameters.AddRange(parameters);
            }
            result = cmd.ExecuteNonQuery();
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("DBHelper.ExecuteNonQuery Error: " + ex.Message);
        }
        finally
        {
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        return result;
    }
    #endregion

    #region ExecuteNonQuery StoredProcedure
    public int ExecuteNonQuerySP(string spName, SqlParameter[] parameters)
    {
        int result = 0;
        SqlConnection con = new SqlConnection(connectionString);
        try
        {
            con.Open();
            SqlCommand cmd = new SqlCommand(spName, con);
            cmd.CommandType = CommandType.StoredProcedure;
            if (parameters != null)
            {
                cmd.Parameters.AddRange(parameters);
            }
            result = cmd.ExecuteNonQuery();
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("DBHelper.ExecuteNonQuerySP Error: " + ex.Message);
        }
        finally
        {
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        return result;
    }
    #endregion

    #region ExecuteScalar
    public object ExecuteScalar(string query)
    {
        object result = null;
        SqlConnection con = new SqlConnection(connectionString);
        try
        {
            con.Open();
            SqlCommand cmd = new SqlCommand(query, con);
            result = cmd.ExecuteScalar();
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("DBHelper.ExecuteScalar Error: " + ex.Message);
        }
        finally
        {
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        return result;
    }
    #endregion

    #region ExecuteScalar with Parameters
    public object ExecuteScalar(string query, SqlParameter[] parameters)
    {
        object result = null;
        SqlConnection con = new SqlConnection(connectionString);
        try
        {
            con.Open();
            SqlCommand cmd = new SqlCommand(query, con);
            if (parameters != null)
            {
                cmd.Parameters.AddRange(parameters);
            }
            result = cmd.ExecuteScalar();
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("DBHelper.ExecuteScalar Error: " + ex.Message);
        }
        finally
        {
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        return result;
    }
    #endregion

    #region ExecuteScalar StoredProcedure
    public object ExecuteScalarSP(string spName, SqlParameter[] parameters)
    {
        object result = null;
        SqlConnection con = new SqlConnection(connectionString);
        try
        {
            con.Open();
            SqlCommand cmd = new SqlCommand(spName, con);
            cmd.CommandType = CommandType.StoredProcedure;
            if (parameters != null)
            {
                cmd.Parameters.AddRange(parameters);
            }
            result = cmd.ExecuteScalar();
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("DBHelper.ExecuteScalarSP Error: " + ex.Message);
        }
        finally
        {
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        return result;
    }
    #endregion
}
