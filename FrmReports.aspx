<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FrmReports.aspx.cs" MasterPageFile="~/Site.Master" Inherits="FrmReports" MaintainScrollPositionOnPostback="true" %>

<asp:Content runat="server" ID="Content1" ContentPlaceHolderID="CPMain">
    <link href="Assets/Css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .page-title { font-size: 20px; font-weight: bold; font-family: Arial; color: #333; margin: 10px 0; }
        .filter-panel { border: 1px solid #ddd; padding: 10px; margin: 5px; border-radius: 5px; background-color: #f9f9f9; }
        .filter-label { font-weight: bold; font-size: 12px; padding: 5px; }
        .report-section { border: 1px solid #ddd; padding: 10px; margin: 10px 5px; border-radius: 5px; }
        .section-title { font-size: 14px; font-weight: bold; color: #444; margin-bottom: 10px; border-bottom: 2px solid #667eea; padding-bottom: 5px; }
    </style>

    <div class="page-title">IT Tasks Reports</div>

    <!-- Filter Panel -->
    <div class="filter-panel">
        <table cellpadding="3" cellspacing="2">
            <tr>
                <td class="filter-label">Report Type:</td>
                <td>
                    <telerik:RadComboBox ID="ddlReportType" runat="server" Width="250px" Skin="Office2007" AutoPostBack="true"
                        OnSelectedIndexChanged="ddlReportType_SelectedIndexChanged">
                        <Items>
                            <telerik:RadComboBoxItem Text="-- Select Report --" Value="" />
                            <telerik:RadComboBoxItem Text="Task Summary by Status" Value="ByStatus" />
                            <telerik:RadComboBoxItem Text="Task Summary by Priority" Value="ByPriority" />
                            <telerik:RadComboBoxItem Text="Task Summary by Category" Value="ByCategory" />
                            <telerik:RadComboBoxItem Text="Task Summary by Department" Value="ByDepartment" />
                            <telerik:RadComboBoxItem Text="Task Summary by Employee" Value="ByEmployee" />
                            <telerik:RadComboBoxItem Text="Overdue Tasks Report" Value="Overdue" />
                            <telerik:RadComboBoxItem Text="Tasks Due This Week" Value="DueThisWeek" />
                            <telerik:RadComboBoxItem Text="Completed Tasks Report" Value="Completed" />
                        </Items>
                    </telerik:RadComboBox>
                </td>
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
                <td>
                    <telerik:RadButton ID="btnGenerate" runat="server" Text="Generate" Skin="Office2007" OnClick="btnGenerate_Click" Width="90px" />
                    &nbsp;
                    <telerik:RadButton ID="btnExport" runat="server" Text="Export Excel" Skin="Office2007" OnClick="btnExport_Click" Width="100px" />
                </td>
            </tr>
        </table>
    </div>

    <!-- Chart Section -->
    <asp:Panel ID="pnlChart" runat="server" Visible="false">
        <div class="report-section">
            <div class="section-title"><asp:Label ID="lblChartTitle" runat="server" /></div>
            <telerik:RadChart ID="RadChartReport" runat="server" Width="100%" Height="350px"
                Skin="Office2007" AutoLayout="true" AutoTextWrap="true">
                <Series>
                    <telerik:ChartSeries Name="Report" Type="Bar">
                    </telerik:ChartSeries>
                </Series>
                <Legend>
                    <Appearance Visible="true" Position="Bottom" />
                </Legend>
            </telerik:RadChart>
        </div>
    </asp:Panel>

    <!-- Grid Section -->
    <asp:Panel ID="pnlGrid" runat="server" Visible="false">
        <div class="report-section">
            <div class="section-title"><asp:Label ID="lblGridTitle" runat="server" /></div>
            <telerik:RadGrid ID="gvReport" runat="server" PageSize="20" Height="400px"
                AutoGenerateColumns="True" AllowSorting="true" AllowPaging="true"
                OnNeedDataSource="gvReport_NeedDataSource"
                Skin="Office2007" RenderMode="Lightweight"
                ClientSettings-Scrolling-AllowScroll="true" ClientSettings-Scrolling-UseStaticHeaders="true">
                <ExportSettings ExportOnlyData="true" IgnorePaging="true" OpenInNewWindow="true">
                    <Excel Format="Biff" />
                </ExportSettings>
                <ClientSettings>
                    <Scrolling AllowScroll="true" UseStaticHeaders="true" />
                </ClientSettings>
                <MasterTableView AllowPaging="true" GridLines="None" Font-Size="9"
                    HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small">
                </MasterTableView>
            </telerik:RadGrid>
        </div>
    </asp:Panel>
</asp:Content>
