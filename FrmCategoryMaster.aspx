<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FrmCategoryMaster.aspx.cs" MasterPageFile="~/Site.Master" Inherits="FrmCategoryMaster" MaintainScrollPositionOnPostback="true" %>

<asp:Content runat="server" ID="Content1" ContentPlaceHolderID="CPMain">
    <link href="Assets/Css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .page-title { font-size: 20px; font-weight: bold; font-family: Arial; color: #333; margin: 10px 0; }
        .form-container { border: 1px solid #ddd; padding: 15px; margin: 5px; border-radius: 5px; }
        .field-label { font-weight: bold; font-size: 12px; padding: 8px 5px; }
    </style>

    <div class="page-title">Category Master</div>

    <div class="form-container">
        <asp:HiddenField ID="hdnCategoryId" runat="server" Value="0" />
        <table cellpadding="5" cellspacing="2">
            <tr>
                <td class="field-label">Category Name:<span style="color:red;">*</span></td>
                <td>
                    <telerik:RadTextBox ID="txtCategoryName" runat="server" Width="300px" Skin="Office2007" MaxLength="100" EmptyMessage="Enter Category Name" />
                    <asp:RequiredFieldValidator ID="rfvCategoryName" runat="server" ControlToValidate="txtCategoryName"
                        ErrorMessage="Category Name is required" Display="Dynamic" ForeColor="Red" Font-Size="11px" ValidationGroup="CategoryEntry" />
                </td>
            </tr>
            <tr>
                <td class="field-label">Description:</td>
                <td>
                    <telerik:RadTextBox ID="txtCategoryDesc" runat="server" Width="300px" Skin="Office2007" MaxLength="500" TextMode="MultiLine" Rows="2" />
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
                    <telerik:RadButton ID="btnSave" runat="server" Text="Save" Skin="Office2007" OnClick="btnSave_Click" Width="90px" ValidationGroup="CategoryEntry" />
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
        <telerik:RadGrid ID="gvCategories" runat="server" PageSize="15" Height="400px"
            AutoGenerateColumns="False" AllowSorting="true" AllowPaging="true"
            OnNeedDataSource="gvCategories_NeedDataSource" OnItemCommand="gvCategories_ItemCommand"
            Skin="Office2007" RenderMode="Lightweight"
            ClientSettings-Scrolling-AllowScroll="true" ClientSettings-Scrolling-UseStaticHeaders="true">
            <ClientSettings>
                <Selecting AllowRowSelect="true" />
                <Scrolling AllowScroll="true" UseStaticHeaders="true" />
            </ClientSettings>
            <MasterTableView DataKeyNames="CategoryId" AllowPaging="true" GridLines="None" Font-Size="9">
                <Columns>
                    <telerik:GridBoundColumn DataField="CategoryId" HeaderText="ID" UniqueName="CategoryId"
                        HeaderStyle-Width="60px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="CategoryName" HeaderText="Category Name" UniqueName="CategoryName"
                        HeaderStyle-Width="200px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="Description" HeaderText="Description" UniqueName="Description"
                        HeaderStyle-Width="300px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridCheckBoxColumn DataField="IsActive" HeaderText="Active" UniqueName="IsActive"
                        HeaderStyle-Width="70px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ReadOnly="true" />
                    <telerik:GridButtonColumn CommandName="EditCategory" Text="Edit" ButtonType="LinkButton"
                        HeaderText="" HeaderStyle-Width="45px" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                </Columns>
            </MasterTableView>
        </telerik:RadGrid>
    </div>
</asp:Content>
