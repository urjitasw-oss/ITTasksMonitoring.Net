<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FrmEmployeeMaster.aspx.cs" MasterPageFile="~/Site.Master" Inherits="FrmEmployeeMaster" MaintainScrollPositionOnPostback="true" %>

<asp:Content runat="server" ID="Content1" ContentPlaceHolderID="CPMain">
    <link href="Assets/Css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .page-title { font-size: 20px; font-weight: bold; font-family: Arial; color: #333; margin: 10px 0; }
        .form-container { border: 1px solid #ddd; padding: 15px; margin: 5px; border-radius: 5px; }
        .field-label { font-weight: bold; font-size: 12px; padding: 8px 5px; }
    </style>

    <div class="page-title">Employee Master</div>

    <div class="form-container">
        <asp:HiddenField ID="hdnEmpId" runat="server" Value="0" />
        <table width="100%" cellpadding="5" cellspacing="2">
            <tr>
                <td class="field-label" width="15%">Employee Code:<span style="color:red;">*</span></td>
                <td width="35%">
                    <telerik:RadTextBox ID="txtEmpCode" runat="server" Width="200px" Skin="Office2007" MaxLength="20" EmptyMessage="Enter Employee Code" />
                    <asp:RequiredFieldValidator ID="rfvEmpCode" runat="server" ControlToValidate="txtEmpCode"
                        ErrorMessage="Employee Code is required" Display="Dynamic" ForeColor="Red" Font-Size="11px" ValidationGroup="EmpEntry" />
                </td>
                <td class="field-label" width="15%">Employee Name:<span style="color:red;">*</span></td>
                <td width="35%">
                    <telerik:RadTextBox ID="txtEmpName" runat="server" Width="200px" Skin="Office2007" MaxLength="100" EmptyMessage="Enter Employee Name" />
                    <asp:RequiredFieldValidator ID="rfvEmpName" runat="server" ControlToValidate="txtEmpName"
                        ErrorMessage="Employee Name is required" Display="Dynamic" ForeColor="Red" Font-Size="11px" ValidationGroup="EmpEntry" />
                </td>
            </tr>
            <tr>
                <td class="field-label">Department:</td>
                <td>
                    <telerik:RadComboBox ID="ddlDepartment" runat="server" Width="200px" Skin="Office2007"
                        DataTextField="DepartmentName" DataValueField="DepartmentId" EmptyMessage="Select Department" Filter="Contains" />
                </td>
                <td class="field-label">Designation:</td>
                <td>
                    <telerik:RadTextBox ID="txtDesignation" runat="server" Width="200px" Skin="Office2007" MaxLength="100" EmptyMessage="Enter Designation" />
                </td>
            </tr>
            <tr>
                <td class="field-label">Email:</td>
                <td>
                    <telerik:RadTextBox ID="txtEmail" runat="server" Width="200px" Skin="Office2007" MaxLength="150" EmptyMessage="Enter Email" />
                </td>
                <td class="field-label">Phone:</td>
                <td>
                    <telerik:RadTextBox ID="txtPhone" runat="server" Width="200px" Skin="Office2007" MaxLength="20" EmptyMessage="Enter Phone" />
                </td>
            </tr>
            <tr>
                <td class="field-label">Active:</td>
                <td>
                    <asp:CheckBox ID="chkActive" runat="server" Checked="true" />
                </td>
                <td colspan="2"></td>
            </tr>
            <tr>
                <td colspan="4" style="text-align: center; padding-top: 10px;">
                    <telerik:RadButton ID="btnSave" runat="server" Text="Save" Skin="Office2007" OnClick="btnSave_Click" Width="90px" ValidationGroup="EmpEntry" />
                    &nbsp;
                    <telerik:RadButton ID="btnClear" runat="server" Text="Clear" Skin="Office2007" OnClick="btnClear_Click" Width="90px" CausesValidation="false" />
                </td>
            </tr>
            <tr>
                <td colspan="4" style="text-align: center;">
                    <asp:Label ID="lblMessage" runat="server" Font-Size="12px" />
                </td>
            </tr>
        </table>
    </div>

    <div style="margin: 10px 5px;">
        <telerik:RadGrid ID="gvEmployees" runat="server" PageSize="15" Height="400px"
            AutoGenerateColumns="False" AllowSorting="true" AllowPaging="true" AllowFilteringByColumn="true"
            OnNeedDataSource="gvEmployees_NeedDataSource" OnItemCommand="gvEmployees_ItemCommand"
            Skin="Office2007" RenderMode="Lightweight"
            ClientSettings-Scrolling-AllowScroll="true" ClientSettings-Scrolling-UseStaticHeaders="true">
            <ClientSettings>
                <Selecting AllowRowSelect="true" />
                <Scrolling AllowScroll="true" UseStaticHeaders="true" />
            </ClientSettings>
            <MasterTableView DataKeyNames="EmpId" AllowPaging="true" GridLines="None" Font-Size="9">
                <Columns>
                    <telerik:GridBoundColumn DataField="EmpCode" HeaderText="Code" UniqueName="EmpCode"
                        HeaderStyle-Width="80px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small"
                        AutoPostBackOnFilter="true" CurrentFilterFunction="Contains" />
                    <telerik:GridBoundColumn DataField="EmpName" HeaderText="Employee Name" UniqueName="EmpName"
                        HeaderStyle-Width="180px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small"
                        AutoPostBackOnFilter="true" CurrentFilterFunction="Contains" />
                    <telerik:GridBoundColumn DataField="DepartmentName" HeaderText="Department" UniqueName="DepartmentName"
                        HeaderStyle-Width="150px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="Designation" HeaderText="Designation" UniqueName="Designation"
                        HeaderStyle-Width="130px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="Email" HeaderText="Email" UniqueName="Email"
                        HeaderStyle-Width="180px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="Phone" HeaderText="Phone" UniqueName="Phone"
                        HeaderStyle-Width="100px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridCheckBoxColumn DataField="IsActive" HeaderText="Active" UniqueName="IsActive"
                        HeaderStyle-Width="60px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ReadOnly="true" />
                    <telerik:GridButtonColumn CommandName="EditEmp" Text="Edit" ButtonType="LinkButton"
                        HeaderText="" HeaderStyle-Width="45px" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                </Columns>
            </MasterTableView>
        </telerik:RadGrid>
    </div>
</asp:Content>
