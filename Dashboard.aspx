<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" MasterPageFile="~/Site.Master" Inherits="Dashboard" MaintainScrollPositionOnPostback="true" %>

<asp:Content runat="server" ID="Content1" ContentPlaceHolderID="CPMain">
    <link href="Assets/Css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .dashboard-title { font-size: 20px; font-weight: bold; font-family: Arial; color: #333; margin: 10px 0; }
        .summary-panel { border: 1px solid #ddd; border-radius: 5px; padding: 15px; margin: 5px; text-align: center; min-height: 100px; }
        .summary-count { font-size: 36px; font-weight: bold; }
        .summary-label { font-size: 13px; color: #666; margin-top: 5px; }
        .panel-total { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: #fff; }
        .panel-inprogress { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); color: #fff; }
        .panel-completed { background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); color: #fff; }
        .panel-overdue { background: linear-gradient(135deg, #fa709a 0%, #fee140 100%); color: #fff; }
        .panel-new { background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%); color: #333; }
        .panel-dueweek { background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%); color: #333; }
        .chart-container { border: 1px solid #ddd; border-radius: 5px; padding: 10px; margin: 10px 5px; }
        .chart-title { font-size: 14px; font-weight: bold; color: #333; margin-bottom: 10px; text-align: center; }
        .section-title { font-size: 16px; font-weight: bold; color: #444; margin: 15px 0 10px 5px; border-bottom: 2px solid #667eea; padding-bottom: 5px; }
    </style>

    <div class="dashboard-title">IT Tasks Monitoring - Dashboard</div>

    <!-- Summary Cards -->
    <table width="100%" cellpadding="0" cellspacing="0">
        <tr>
            <td width="16.6%">
                <div class="summary-panel panel-total">
                    <div class="summary-count"><asp:Label ID="lblTotalTasks" runat="server" Text="0" /></div>
                    <div class="summary-label">Total Tasks</div>
                </div>
            </td>
            <td width="16.6%">
                <div class="summary-panel panel-new">
                    <div class="summary-count"><asp:Label ID="lblNewTasks" runat="server" Text="0" /></div>
                    <div class="summary-label">New Tasks</div>
                </div>
            </td>
            <td width="16.6%">
                <div class="summary-panel panel-inprogress">
                    <div class="summary-count"><asp:Label ID="lblInProgress" runat="server" Text="0" /></div>
                    <div class="summary-label">In Progress</div>
                </div>
            </td>
            <td width="16.6%">
                <div class="summary-panel panel-completed">
                    <div class="summary-count"><asp:Label ID="lblCompleted" runat="server" Text="0" /></div>
                    <div class="summary-label">Completed</div>
                </div>
            </td>
            <td width="16.6%">
                <div class="summary-panel panel-overdue">
                    <div class="summary-count"><asp:Label ID="lblOverdue" runat="server" Text="0" /></div>
                    <div class="summary-label">Overdue</div>
                </div>
            </td>
            <td width="16.6%">
                <div class="summary-panel panel-dueweek">
                    <div class="summary-count"><asp:Label ID="lblDueThisWeek" runat="server" Text="0" /></div>
                    <div class="summary-label">Due This Week</div>
                </div>
            </td>
        </tr>
    </table>

    <!-- Charts Section -->
    <table width="100%" cellpadding="0" cellspacing="0">
        <tr>
            <td width="50%" valign="top">
                <div class="chart-container">
                    <div class="chart-title">Tasks by Status</div>
                    <telerik:RadChart ID="RadChartStatus" runat="server" Width="100%" Height="300px"
                        Skin="Office2007" AutoLayout="true" AutoTextWrap="true">
                        <Series>
                            <telerik:ChartSeries Name="Status" Type="Pie">
                                <Appearance>
                                    <FillStyle MainColor="Blue" />
                                </Appearance>
                            </telerik:ChartSeries>
                        </Series>
                        <ChartTitle>
                            <TextBlock Text="Tasks by Status" />
                        </ChartTitle>
                        <Legend>
                            <Appearance Visible="true" Position="Right" />
                        </Legend>
                    </telerik:RadChart>
                </div>
            </td>
            <td width="50%" valign="top">
                <div class="chart-container">
                    <div class="chart-title">Tasks by Priority</div>
                    <telerik:RadChart ID="RadChartPriority" runat="server" Width="100%" Height="300px"
                        Skin="Office2007" AutoLayout="true" AutoTextWrap="true">
                        <Series>
                            <telerik:ChartSeries Name="Priority" Type="Bar">
                                <Appearance>
                                    <FillStyle MainColor="Green" />
                                </Appearance>
                            </telerik:ChartSeries>
                        </Series>
                        <ChartTitle>
                            <TextBlock Text="Tasks by Priority" />
                        </ChartTitle>
                    </telerik:RadChart>
                </div>
            </td>
        </tr>
        <tr>
            <td colspan="2" valign="top">
                <div class="chart-container">
                    <div class="chart-title">Tasks by Category</div>
                    <telerik:RadChart ID="RadChartCategory" runat="server" Width="100%" Height="300px"
                        Skin="Office2007" AutoLayout="true" AutoTextWrap="true">
                        <Series>
                            <telerik:ChartSeries Name="Category" Type="Bar">
                                <Appearance>
                                    <FillStyle MainColor="Orange" />
                                </Appearance>
                            </telerik:ChartSeries>
                        </Series>
                        <ChartTitle>
                            <TextBlock Text="Tasks by Category" />
                        </ChartTitle>
                    </telerik:RadChart>
                </div>
            </td>
        </tr>
    </table>

    <!-- Recent Tasks Grid -->
    <div class="section-title">Recent Tasks</div>
    <div style="margin: 5px;">
        <telerik:RadGrid ID="gvRecentTasks" runat="server" PageSize="10" Height="350px"
            AutoGenerateColumns="False" AllowSorting="true" AllowPaging="true"
            OnNeedDataSource="gvRecentTasks_NeedDataSource" OnItemCommand="gvRecentTasks_ItemCommand"
            Skin="Office2007" ShowGroupPanel="false" RenderMode="Lightweight"
            ClientSettings-Scrolling-AllowScroll="true" ClientSettings-Scrolling-UseStaticHeaders="true">
            <ClientSettings>
                <Selecting AllowRowSelect="true" />
                <Scrolling AllowScroll="true" UseStaticHeaders="true" SaveScrollPosition="true" />
            </ClientSettings>
            <MasterTableView DataKeyNames="TaskId" AllowPaging="true" GridLines="None" Font-Size="9">
                <Columns>
                    <telerik:GridBoundColumn DataField="TaskNo" HeaderText="Task No" UniqueName="TaskNo"
                        HeaderStyle-Width="80px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" ReadOnly="true" />
                    <telerik:GridBoundColumn DataField="TaskTitle" HeaderText="Title" UniqueName="TaskTitle"
                        HeaderStyle-Width="200px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" ReadOnly="true" />
                    <telerik:GridBoundColumn DataField="CategoryName" HeaderText="Category" UniqueName="CategoryName"
                        HeaderStyle-Width="120px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" ReadOnly="true" />
                    <telerik:GridBoundColumn DataField="AssignedToName" HeaderText="Assigned To" UniqueName="AssignedToName"
                        HeaderStyle-Width="120px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" ReadOnly="true" />
                    <telerik:GridBoundColumn DataField="PriorityName" HeaderText="Priority" UniqueName="PriorityName"
                        HeaderStyle-Width="80px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" ReadOnly="true" />
                    <telerik:GridBoundColumn DataField="StatusName" HeaderText="Status" UniqueName="StatusName"
                        HeaderStyle-Width="100px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" ReadOnly="true" />
                    <telerik:GridDateTimeColumn DataField="DueDate" HeaderText="Due Date" UniqueName="DueDate"
                        DataFormatString="{0:yyyy/MM/dd}" HeaderStyle-Width="100px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" ReadOnly="true" />
                    <telerik:GridBoundColumn DataField="DueStatus" HeaderText="Due Status" UniqueName="DueStatus"
                        HeaderStyle-Width="90px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" ReadOnly="true" />
                    <telerik:GridBoundColumn DataField="PercentComplete" HeaderText="% Complete" UniqueName="PercentComplete"
                        HeaderStyle-Width="80px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" ReadOnly="true" />
                    <telerik:GridButtonColumn CommandName="ViewTask" Text="View" ButtonType="LinkButton"
                        HeaderText="Action" HeaderStyle-Width="60px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                </Columns>
            </MasterTableView>
        </telerik:RadGrid>
    </div>

    <!-- Employee Task Summary Grid -->
    <div class="section-title">Task Summary by Employee</div>
    <div style="margin: 5px;">
        <telerik:RadGrid ID="gvEmployeeTaskSummary" runat="server" PageSize="10" Height="250px"
            AutoGenerateColumns="False" AllowSorting="true" AllowPaging="true"
            OnNeedDataSource="gvEmployeeTaskSummary_NeedDataSource"
            Skin="Office2007" RenderMode="Lightweight"
            ClientSettings-Scrolling-AllowScroll="true" ClientSettings-Scrolling-UseStaticHeaders="true">
            <ClientSettings>
                <Scrolling AllowScroll="true" UseStaticHeaders="true" SaveScrollPosition="true" />
            </ClientSettings>
            <MasterTableView AllowPaging="true" GridLines="None" Font-Size="9">
                <Columns>
                    <telerik:GridBoundColumn DataField="EmpName" HeaderText="Employee Name" UniqueName="EmpName"
                        HeaderStyle-Width="180px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="NewTasks" HeaderText="New" UniqueName="NewTasks"
                        HeaderStyle-Width="80px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="InProgressTasks" HeaderText="In Progress" UniqueName="InProgressTasks"
                        HeaderStyle-Width="80px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="CompletedTasks" HeaderText="Completed" UniqueName="CompletedTasks"
                        HeaderStyle-Width="80px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="OnHoldTasks" HeaderText="On Hold" UniqueName="OnHoldTasks"
                        HeaderStyle-Width="80px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="TotalTasks" HeaderText="Total" UniqueName="TotalTasks"
                        HeaderStyle-Width="80px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                </Columns>
            </MasterTableView>
        </telerik:RadGrid>
    </div>
</asp:Content>
