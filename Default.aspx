<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>IT Tasks Monitoring - Login</title>
    <link href="Assets/Css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="Assets/Css/Site.css" rel="stylesheet" type="text/css" />
    <style>
        .login-container {
            width: 400px;
            margin: 100px auto;
            padding: 30px;
            border: 1px solid #ccc;
            border-radius: 5px;
            background-color: #f9f9f9;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .login-title {
            text-align: center;
            font-size: 22px;
            font-weight: bold;
            color: #333;
            margin-bottom: 25px;
            font-family: Arial, sans-serif;
        }
        .login-field {
            margin-bottom: 15px;
        }
        .login-label {
            font-weight: bold;
            font-size: 13px;
            display: block;
            margin-bottom: 5px;
        }
        .login-btn {
            width: 100%;
            margin-top: 10px;
        }
        .error-msg {
            color: red;
            font-size: 12px;
            text-align: center;
            margin-top: 10px;
        }
    </style>
</head>
<body style="background-color: #e8e8e8;">
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" />
        <telerik:RadWindowManager ID="RadWindowManager1" runat="server" />

        <div class="login-container">
            <div class="login-title">
                IT Tasks Monitoring Dashboard
            </div>
            <div class="login-field">
                <label class="login-label">Employee Code</label>
                <telerik:RadTextBox ID="txtEmpCode" runat="server" Width="100%" Skin="Office2007" EmptyMessage="Enter Employee Code" />
            </div>
            <div class="login-field">
                <label class="login-label">Password</label>
                <telerik:RadTextBox ID="txtPassword" runat="server" Width="100%" Skin="Office2007" TextMode="Password" EmptyMessage="Enter Password" />
            </div>
            <div class="login-field">
                <telerik:RadButton ID="btnLogin" runat="server" Text="Login" Skin="Office2007" Width="100%"
                    OnClick="btnLogin_Click" CssClass="login-btn" />
            </div>
            <div>
                <asp:Label ID="lblMessage" runat="server" CssClass="error-msg" />
            </div>
        </div>
    </form>
</body>
</html>
