<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FrmMyTasks.aspx.cs" MasterPageFile="~/Site.Master" Inherits="FrmMyTasks" MaintainScrollPositionOnPostback="true" %>

<asp:Content runat="server" ID="Content1" ContentPlaceHolderID="CPMain">
    <link href="Assets/Css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .page-title { font-size: 20px; font-weight: bold; font-family: Arial; color: #333; margin: 10px 0; }
        .filter-panel { border: 1px solid #ddd; padding: 10px; margin: 5px; border-radius: 5px; background-color: #f9f9f9; }
        .filter-label { font-weight: bold; font-size: 12px; padding: 5px; }
        .summary-card { border: 1px solid #ddd; border-radius: 5px; padding: 10px; margin: 5px; text-align: center; }
        .card-count { font-size: 28px; font-weight: bold; }
        .card-label { font-size: 11px; color: #666; }
    </style>

    <div class="page-title">My Tasks</div>

    <!-- Summary Cards -->
    <table width="100%" cellpadding="0" cellspacing="0">
        <tr>
            <td width="20%">
                <div class="summary-card" style="background-color: #e3f2fd;">
                    <div class="card-count" style="color: #1565c0;"><asp:Label ID="lblMyTotal" runat="server" Text="0" /></div>
                    <div class="card-label">Total</div>
                </div>
            </td>
            <td width="20%">
                <div class="summary-card" style="background-color: #e8f5e9;">
                    <div class="card-count" style="color: #2e7d32;"><asp:Label ID="lblMyNew" runat="server" Text="0" /></div>
                    <div class="card-label">New</div>
                </div>
            </td>
            <td width="20%">
                <div class="summary-card" style="background-color: #fff3e0;">
                    <div class="card-count" style="color: #e65100;"><asp:Label ID="lblMyInProgress" runat="server" Text="0" /></div>
                    <div class="card-label">In Progress</div>
                </div>
            </td>
            <td width="20%">
                <div class="summary-card" style="background-color: #f3e5f5;">
                    <div class="card-count" style="color: #6a1b9a;"><asp:Label ID="lblMyCompleted" runat="server" Text="0" /></div>
                    <div class="card-label">Completed</div>
                </div>
            </td>
            <td width="20%">
                <div class="summary-card" style="background-color: #fce4ec;">
                    <div class="card-count" style="color: #c62828;"><asp:Label ID="lblMyOverdue" runat="server" Text="0" /></div>
                    <div class="card-label">Overdue</div>
                </div>
            </td>
        </tr>
    </table>

    <!-- Filter -->
    <div class="filter-panel">
        <table cellpadding="3" cellspacing="2">
            <tr>
                <td class="filter-label">Status:</td>
                <td>
                    <telerik:RadComboBox ID="ddlFilterStatus" runat="server" Width="150px" Skin="Office2007"
                        DataTextField="StatusName" DataValueField="StatusId" EmptyMessage="All" AutoPostBack="true"
                        OnSelectedIndexChanged="ddlFilterStatus_SelectedIndexChanged" />
                </td>
                <td class="filter-label">Priority:</td>
                <td>
                    <telerik:RadComboBox ID="ddlFilterPriority" runat="server" Width="150px" Skin="Office2007"
                        DataTextField="PriorityName" DataValueField="PriorityId" EmptyMessage="All" AutoPostBack="true"
                        OnSelectedIndexChanged="ddlFilterPriority_SelectedIndexChanged" />
                </td>
                <td>
                    <telerik:RadButton ID="btnRefresh" runat="server" Text="Refresh" Skin="Office2007" OnClick="btnRefresh_Click" Width="80px" />
                </td>
            </tr>
        </table>
    </div>

    <!-- My Tasks Grid -->
    <div style="margin: 5px;">
        <telerik:RadGrid ID="gvMyTasks" runat="server" PageSize="20" Height="450px"
            AutoGenerateColumns="False" AllowSorting="true" AllowPaging="true"
            OnNeedDataSource="gvMyTasks_NeedDataSource" OnItemCommand="gvMyTasks_ItemCommand"
            OnItemDataBound="gvMyTasks_ItemDataBound"
            Skin="Office2007" RenderMode="Lightweight"
            ClientSettings-Scrolling-AllowScroll="true" ClientSettings-Scrolling-UseStaticHeaders="true">
            <ClientSettings>
                <Selecting AllowRowSelect="true" />
                <Scrolling AllowScroll="true" UseStaticHeaders="true" SaveScrollPosition="true" />
            </ClientSettings>
            <MasterTableView DataKeyNames="TaskId" AllowPaging="true" GridLines="None" Font-Size="9">
                <Columns>
                    <telerik:GridBoundColumn DataField="TaskNo" HeaderText="Task No" UniqueName="TaskNo"
                        HeaderStyle-Width="90px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="TaskTitle" HeaderText="Title" UniqueName="TaskTitle"
                        HeaderStyle-Width="250px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="CategoryName" HeaderText="Category" UniqueName="CategoryName"
                        HeaderStyle-Width="120px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="PriorityName" HeaderText="Priority" UniqueName="PriorityName"
                        HeaderStyle-Width="80px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="StatusName" HeaderText="Status" UniqueName="StatusName"
                        HeaderStyle-Width="100px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridDateTimeColumn DataField="DueDate" HeaderText="Due Date" UniqueName="DueDate"
                        DataFormatString="{0:yyyy/MM/dd}" HeaderStyle-Width="100px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="PercentComplete" HeaderText="% Done" UniqueName="PercentComplete"
                        HeaderStyle-Width="60px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="DueStatus" HeaderText="Due Status" UniqueName="DueStatus"
                        HeaderStyle-Width="90px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="AssignedByName" HeaderText="Assigned By" UniqueName="AssignedByName"
                        HeaderStyle-Width="120px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridButtonColumn CommandName="ViewTask" Text="View" ButtonType="LinkButton"
                        HeaderText="" HeaderStyle-Width="45px" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridButtonColumn CommandName="EditTask" Text="Edit" ButtonType="LinkButton"
                        HeaderText="" HeaderStyle-Width="45px" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                </Columns>
            </MasterTableView>
        </telerik:RadGrid>
    </div>
</asp:Content>
