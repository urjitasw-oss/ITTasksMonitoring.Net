<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FrmDepartmentMaster.aspx.cs" MasterPageFile="~/Site.Master" Inherits="FrmDepartmentMaster" MaintainScrollPositionOnPostback="true" %>

<asp:Content runat="server" ID="Content1" ContentPlaceHolderID="CPMain">
    <link href="Assets/Css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .page-title { font-size: 20px; font-weight: bold; font-family: Arial; color: #333; margin: 10px 0; }
        .form-container { border: 1px solid #ddd; padding: 15px; margin: 5px; border-radius: 5px; }
        .field-label { font-weight: bold; font-size: 12px; padding: 8px 5px; }
    </style>

    <div class="page-title">Department Master</div>

    <div class="form-container">
        <asp:HiddenField ID="hdnDepartmentId" runat="server" Value="0" />
        <table cellpadding="5" cellspacing="2">
            <tr>
                <td class="field-label">Department Name:<span style="color:red;">*</span></td>
                <td>
                    <telerik:RadTextBox ID="txtDepartmentName" runat="server" Width="300px" Skin="Office2007" MaxLength="100" EmptyMessage="Enter Department Name" />
                    <asp:RequiredFieldValidator ID="rfvDeptName" runat="server" ControlToValidate="txtDepartmentName"
                        ErrorMessage="Department Name is required" Display="Dynamic" ForeColor="Red" Font-Size="11px" ValidationGroup="DeptEntry" />
                </td>
            </tr>
            <tr>
                <td class="field-label">Department Code:</td>
                <td>
                    <telerik:RadTextBox ID="txtDepartmentCode" runat="server" Width="150px" Skin="Office2007" MaxLength="20" EmptyMessage="Enter Code" />
                </td>
            </tr>
            <tr>
                <td class="field-label">Active:</td>
                <td>
                    <asp:CheckBox ID="chkActive" runat="server" Checked="true" />
                </td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center; padding-top: 10px;">
                    <telerik:RadButton ID="btnSave" runat="server" Text="Save" Skin="Office2007" OnClick="btnSave_Click" Width="90px" ValidationGroup="DeptEntry" />
                    &nbsp;
                    <telerik:RadButton ID="btnClear" runat="server" Text="Clear" Skin="Office2007" OnClick="btnClear_Click" Width="90px" CausesValidation="false" />
                </td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center;">
                    <asp:Label ID="lblMessage" runat="server" Font-Size="12px" />
                </td>
            </tr>
        </table>
    </div>

    <div style="margin: 10px 5px;">
        <telerik:RadGrid ID="gvDepartments" runat="server" PageSize="15" Height="400px"
            AutoGenerateColumns="False" AllowSorting="true" AllowPaging="true"
            OnNeedDataSource="gvDepartments_NeedDataSource" OnItemCommand="gvDepartments_ItemCommand"
            Skin="Office2007" RenderMode="Lightweight"
            ClientSettings-Scrolling-AllowScroll="true" ClientSettings-Scrolling-UseStaticHeaders="true">
            <ClientSettings>
                <Selecting AllowRowSelect="true" />
                <Scrolling AllowScroll="true" UseStaticHeaders="true" />
            </ClientSettings>
            <MasterTableView DataKeyNames="DepartmentId" AllowPaging="true" GridLines="None" Font-Size="9">
                <Columns>
                    <telerik:GridBoundColumn DataField="DepartmentId" HeaderText="ID" UniqueName="DepartmentId"
                        HeaderStyle-Width="60px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="DepartmentName" HeaderText="Department Name" UniqueName="DepartmentName"
                        HeaderStyle-Width="250px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="DepartmentCode" HeaderText="Code" UniqueName="DepartmentCode"
                        HeaderStyle-Width="100px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridCheckBoxColumn DataField="IsActive" HeaderText="Active" UniqueName="IsActive"
                        HeaderStyle-Width="70px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ReadOnly="true" />
                    <telerik:GridButtonColumn CommandName="EditDept" Text="Edit" ButtonType="LinkButton"
                        HeaderText="" HeaderStyle-Width="45px" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                </Columns>
            </MasterTableView>
        </telerik:RadGrid>
    </div>
</asp:Content>
