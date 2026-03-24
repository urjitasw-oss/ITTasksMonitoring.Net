<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FrmTaskList.aspx.cs" MasterPageFile="~/Site.Master" Inherits="FrmTaskList" MaintainScrollPositionOnPostback="true" %>

<asp:Content runat="server" ID="Content1" ContentPlaceHolderID="CPMain">
    <link href="Assets/Css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .filter-panel { border: 1px solid #ddd; padding: 10px; margin: 5px; border-radius: 5px; background-color: #f9f9f9; }
        .filter-label { font-weight: bold; font-size: 12px; padding: 5px; }
        .page-title { font-size: 20px; font-weight: bold; font-family: Arial; color: #333; margin: 10px 0; }
    </style>

    <div class="page-title">Task List</div>

    <!-- Filter Panel -->
    <div class="filter-panel">
        <table width="100%" cellpadding="3" cellspacing="2">
            <tr>
                <td class="filter-label">From Date:</td>
                <td>
                    <telerik:RadDatePicker ID="dtFromDate" runat="server" Width="150px" Skin="Office2007">
                        <Calendar runat="server">
                            <SpecialDays>
                                <telerik:RadCalendarDay Repeatable="Today">
                                    <ItemStyle CssClass="rcToday" BackColor="Yellow" />
                                </telerik:RadCalendarDay>
                            </SpecialDays>
                        </Calendar>
                    </telerik:RadDatePicker>
                </td>
                <td class="filter-label">To Date:</td>
                <td>
                    <telerik:RadDatePicker ID="dtToDate" runat="server" Width="150px" Skin="Office2007">
                        <Calendar runat="server">
                            <SpecialDays>
                                <telerik:RadCalendarDay Repeatable="Today">
                                    <ItemStyle CssClass="rcToday" BackColor="Yellow" />
                                </telerik:RadCalendarDay>
                            </SpecialDays>
                        </Calendar>
                    </telerik:RadDatePicker>
                </td>
                <td class="filter-label">Status:</td>
                <td>
                    <telerik:RadComboBox ID="ddlFilterStatus" runat="server" Width="150px" Skin="Office2007"
                        DataTextField="StatusName" DataValueField="StatusId" EmptyMessage="All" />
                </td>
                <td class="filter-label">Priority:</td>
                <td>
                    <telerik:RadComboBox ID="ddlFilterPriority" runat="server" Width="150px" Skin="Office2007"
                        DataTextField="PriorityName" DataValueField="PriorityId" EmptyMessage="All" />
                </td>
            </tr>
            <tr>
                <td class="filter-label">Category:</td>
                <td>
                    <telerik:RadComboBox ID="ddlFilterCategory" runat="server" Width="150px" Skin="Office2007"
                        DataTextField="CategoryName" DataValueField="CategoryId" EmptyMessage="All" Filter="Contains" />
                </td>
                <td class="filter-label">Department:</td>
                <td>
                    <telerik:RadComboBox ID="ddlFilterDepartment" runat="server" Width="150px" Skin="Office2007"
                        DataTextField="DepartmentName" DataValueField="DepartmentId" EmptyMessage="All" />
                </td>
                <td class="filter-label">Assigned To:</td>
                <td>
                    <telerik:RadComboBox ID="ddlFilterAssignedTo" runat="server" Width="150px" Skin="Office2007"
                        DataTextField="EmpName" DataValueField="EmpId" EmptyMessage="All" Filter="Contains" />
                </td>
                <td class="filter-label">Search:</td>
                <td>
                    <telerik:RadTextBox ID="txtSearch" runat="server" Width="150px" Skin="Office2007" EmptyMessage="Task No / Title" />
                </td>
            </tr>
            <tr>
                <td colspan="8" style="text-align: center; padding-top: 5px;">
                    <telerik:RadButton ID="btnSearch" runat="server" Text="Search" Skin="Office2007" OnClick="btnSearch_Click" Width="90px" />
                    &nbsp;
                    <telerik:RadButton ID="btnReset" runat="server" Text="Reset" Skin="Office2007" OnClick="btnReset_Click" Width="90px" />
                    &nbsp;
                    <telerik:RadButton ID="btnNewTask" runat="server" Text="+ New Task" Skin="Office2007" OnClick="btnNewTask_Click" Width="100px" />
                    &nbsp;
                    <telerik:RadButton ID="btnExport" runat="server" Text="Export to Excel" Skin="Office2007" OnClick="btnExport_Click" Width="120px" />
                </td>
            </tr>
        </table>
    </div>

    <!-- Task Grid -->
    <div style="margin: 5px;">
        <telerik:RadGrid ID="gvTaskList" runat="server" PageSize="20" Height="500px"
            AutoGenerateColumns="False" AllowSorting="true" AllowPaging="true" AllowFilteringByColumn="true"
            OnNeedDataSource="gvTaskList_NeedDataSource" OnItemCommand="gvTaskList_ItemCommand"
            OnItemDataBound="gvTaskList_ItemDataBound"
            Skin="Office2007" ShowGroupPanel="true" RenderMode="Lightweight"
            ClientSettings-Scrolling-AllowScroll="true" ClientSettings-Scrolling-UseStaticHeaders="true">
            <ExportSettings ExportOnlyData="true" IgnorePaging="true" OpenInNewWindow="true">
                <Excel Format="Biff" />
            </ExportSettings>
            <GroupingSettings CollapseAllTooltip="Collapse all groups" ShowUnGroupButton="true" />
            <ClientSettings AllowDragToGroup="true">
                <Selecting AllowRowSelect="true" />
                <Resizing AllowColumnResize="true" AllowRowResize="true" />
                <Scrolling AllowScroll="true" UseStaticHeaders="true" SaveScrollPosition="true" FrozenColumnsCount="3" />
            </ClientSettings>
            <MasterTableView DataKeyNames="TaskId" AllowPaging="true" GridLines="None" Font-Size="9" AllowMultiColumnSorting="true">
                <Columns>
                    <telerik:GridBoundColumn DataField="TaskNo" HeaderText="Task No" UniqueName="TaskNo"
                        HeaderStyle-Width="90px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small"
                        AutoPostBackOnFilter="true" CurrentFilterFunction="Contains" />
                    <telerik:GridBoundColumn DataField="TaskTitle" HeaderText="Title" UniqueName="TaskTitle"
                        HeaderStyle-Width="220px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small"
                        AutoPostBackOnFilter="true" CurrentFilterFunction="Contains" />
                    <telerik:GridBoundColumn DataField="CategoryName" HeaderText="Category" UniqueName="CategoryName"
                        HeaderStyle-Width="130px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small"
                        AutoPostBackOnFilter="true" CurrentFilterFunction="Contains" />
                    <telerik:GridBoundColumn DataField="DepartmentName" HeaderText="Department" UniqueName="DepartmentName"
                        HeaderStyle-Width="130px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small"
                        AutoPostBackOnFilter="true" CurrentFilterFunction="Contains" />
                    <telerik:GridBoundColumn DataField="AssignedToName" HeaderText="Assigned To" UniqueName="AssignedToName"
                        HeaderStyle-Width="120px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small"
                        AutoPostBackOnFilter="true" CurrentFilterFunction="Contains" />
                    <telerik:GridBoundColumn DataField="AssignedByName" HeaderText="Assigned By" UniqueName="AssignedByName"
                        HeaderStyle-Width="120px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small"
                        AutoPostBackOnFilter="true" CurrentFilterFunction="Contains" />
                    <telerik:GridBoundColumn DataField="PriorityName" HeaderText="Priority" UniqueName="PriorityName"
                        HeaderStyle-Width="80px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small"
                        AutoPostBackOnFilter="true" CurrentFilterFunction="Contains" />
                    <telerik:GridBoundColumn DataField="StatusName" HeaderText="Status" UniqueName="StatusName"
                        HeaderStyle-Width="100px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small"
                        AutoPostBackOnFilter="true" CurrentFilterFunction="Contains" />
                    <telerik:GridDateTimeColumn DataField="StartDate" HeaderText="Start Date" UniqueName="StartDate"
                        DataFormatString="{0:yyyy/MM/dd}" HeaderStyle-Width="100px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridDateTimeColumn DataField="DueDate" HeaderText="Due Date" UniqueName="DueDate"
                        DataFormatString="{0:yyyy/MM/dd}" HeaderStyle-Width="100px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="PercentComplete" HeaderText="% Done" UniqueName="PercentComplete"
                        HeaderStyle-Width="60px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="DueStatus" HeaderText="Due Status" UniqueName="DueStatus"
                        HeaderStyle-Width="90px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridDateTimeColumn DataField="CreatedDate" HeaderText="Created" UniqueName="CreatedDate"
                        DataFormatString="{0:yyyy/MM/dd}" HeaderStyle-Width="100px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridButtonColumn CommandName="ViewTask" Text="View" ButtonType="LinkButton"
                        HeaderText="" HeaderStyle-Width="45px" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridButtonColumn CommandName="EditTask" Text="Edit" ButtonType="LinkButton"
                        HeaderText="" HeaderStyle-Width="45px" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                </Columns>
            </MasterTableView>
        </telerik:RadGrid>
    </div>
</asp:Content>
