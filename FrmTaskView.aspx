<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FrmTaskView.aspx.cs" MasterPageFile="~/Site.Master" Inherits="FrmTaskView" MaintainScrollPositionOnPostback="true" %>

<asp:Content runat="server" ID="Content1" ContentPlaceHolderID="CPMain">
    <link href="Assets/Css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .view-title { font-size: 20px; font-weight: bold; font-family: Arial; color: #333; margin: 10px 0; }
        .view-container { border: 1px solid #ddd; padding: 15px; margin: 5px; border-radius: 5px; }
        .detail-label { font-weight: bold; font-size: 12px; padding: 8px 5px; background-color: #f0f0f0; width: 15%; vertical-align: top; }
        .detail-value { font-size: 12px; padding: 8px 5px; width: 35%; }
        .section-header { font-size: 14px; font-weight: bold; color: #444; margin: 15px 0 10px 0; border-bottom: 2px solid #667eea; padding-bottom: 5px; }
        .status-badge { padding: 3px 10px; border-radius: 3px; font-size: 11px; font-weight: bold; }
        .status-new { background-color: #e3f2fd; color: #1565c0; }
        .status-inprogress { background-color: #fff3e0; color: #e65100; }
        .status-completed { background-color: #e8f5e9; color: #2e7d32; }
        .status-onhold { background-color: #fce4ec; color: #c62828; }
        .priority-critical { color: #d32f2f; font-weight: bold; }
        .priority-high { color: #e65100; font-weight: bold; }
        .overdue-text { color: #d32f2f; font-weight: bold; }
        .due-soon-text { color: #e65100; font-weight: bold; }
        .btn-area { text-align: center; margin-top: 15px; padding: 10px; }
    </style>

    <div class="view-title">Task Details</div>

    <div class="view-container">
        <table width="100%" cellpadding="2" cellspacing="1" style="border-collapse: collapse;">
            <tr>
                <td class="detail-label">Task No:</td>
                <td class="detail-value"><asp:Label ID="lblTaskNo" runat="server" Font-Bold="true" ForeColor="#1565c0" /></td>
                <td class="detail-label">Status:</td>
                <td class="detail-value"><asp:Label ID="lblStatus" runat="server" /></td>
            </tr>
            <tr>
                <td class="detail-label">Task Title:</td>
                <td class="detail-value" colspan="3"><asp:Label ID="lblTaskTitle" runat="server" Font-Bold="true" /></td>
            </tr>
            <tr>
                <td class="detail-label">Description:</td>
                <td class="detail-value" colspan="3"><asp:Label ID="lblDescription" runat="server" /></td>
            </tr>
            <tr>
                <td class="detail-label">Category:</td>
                <td class="detail-value"><asp:Label ID="lblCategory" runat="server" /></td>
                <td class="detail-label">Department:</td>
                <td class="detail-value"><asp:Label ID="lblDepartment" runat="server" /></td>
            </tr>
            <tr>
                <td class="detail-label">Priority:</td>
                <td class="detail-value"><asp:Label ID="lblPriority" runat="server" /></td>
                <td class="detail-label">Due Status:</td>
                <td class="detail-value"><asp:Label ID="lblDueStatus" runat="server" /></td>
            </tr>
            <tr>
                <td class="detail-label">Assigned To:</td>
                <td class="detail-value"><asp:Label ID="lblAssignedTo" runat="server" /></td>
                <td class="detail-label">Assigned By:</td>
                <td class="detail-value"><asp:Label ID="lblAssignedBy" runat="server" /></td>
            </tr>
            <tr>
                <td class="detail-label">Start Date:</td>
                <td class="detail-value"><asp:Label ID="lblStartDate" runat="server" /></td>
                <td class="detail-label">Due Date:</td>
                <td class="detail-value"><asp:Label ID="lblDueDate" runat="server" /></td>
            </tr>
            <tr>
                <td class="detail-label">Completed Date:</td>
                <td class="detail-value"><asp:Label ID="lblCompletedDate" runat="server" /></td>
                <td class="detail-label">% Complete:</td>
                <td class="detail-value">
                    <asp:Label ID="lblPercentComplete" runat="server" />
                    <div style="width: 200px; height: 15px; background-color: #e0e0e0; border-radius: 8px; display: inline-block; vertical-align: middle; margin-left: 5px;">
                        <div id="progressBar" runat="server" style="height: 15px; background-color: #4caf50; border-radius: 8px;"></div>
                    </div>
                </td>
            </tr>
            <tr>
                <td class="detail-label">Estimated Hours:</td>
                <td class="detail-value"><asp:Label ID="lblEstimatedHours" runat="server" /></td>
                <td class="detail-label">Actual Hours:</td>
                <td class="detail-value"><asp:Label ID="lblActualHours" runat="server" /></td>
            </tr>
            <tr>
                <td class="detail-label">Remarks:</td>
                <td class="detail-value" colspan="3"><asp:Label ID="lblRemarks" runat="server" /></td>
            </tr>
            <tr>
                <td class="detail-label">Created By:</td>
                <td class="detail-value"><asp:Label ID="lblCreatedBy" runat="server" /></td>
                <td class="detail-label">Created Date:</td>
                <td class="detail-value"><asp:Label ID="lblCreatedDate" runat="server" /></td>
            </tr>
            <tr>
                <td class="detail-label">Modified By:</td>
                <td class="detail-value"><asp:Label ID="lblModifiedBy" runat="server" /></td>
                <td class="detail-label">Modified Date:</td>
                <td class="detail-value"><asp:Label ID="lblModifiedDate" runat="server" /></td>
            </tr>
        </table>

        <div class="btn-area">
            <telerik:RadButton ID="btnEdit" runat="server" Text="Edit Task" Skin="Office2007" OnClick="btnEdit_Click" Width="100px" />
            &nbsp;&nbsp;
            <telerik:RadButton ID="btnBack" runat="server" Text="Back to List" Skin="Office2007" OnClick="btnBack_Click" Width="120px" />
        </div>
    </div>

    <!-- Comments Section -->
    <div class="section-header">Comments</div>
    <div class="view-container">
        <table width="100%">
            <tr>
                <td style="font-weight: bold; font-size: 12px; width: 15%; vertical-align: top;">Add Comment:</td>
                <td style="width: 65%;">
                    <telerik:RadTextBox ID="txtComment" runat="server" Width="100%" Skin="Office2007" TextMode="MultiLine" Rows="2" />
                </td>
                <td style="width: 20%; padding-left: 10px;">
                    <telerik:RadButton ID="btnAddComment" runat="server" Text="Add Comment" Skin="Office2007"
                        OnClick="btnAddComment_Click" />
                </td>
            </tr>
        </table>

        <telerik:RadGrid ID="gvComments" runat="server" PageSize="10" Height="200px"
            AutoGenerateColumns="False" AllowPaging="true"
            OnNeedDataSource="gvComments_NeedDataSource"
            Skin="Office2007" RenderMode="Lightweight" Style="margin-top: 10px;">
            <MasterTableView DataKeyNames="CommentId" AllowPaging="true" GridLines="None" Font-Size="9">
                <Columns>
                    <telerik:GridBoundColumn DataField="Comment" HeaderText="Comment" UniqueName="Comment"
                        HeaderStyle-Width="400px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="CommentBy" HeaderText="By" UniqueName="CommentBy"
                        HeaderStyle-Width="120px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridDateTimeColumn DataField="CommentDate" HeaderText="Date" UniqueName="CommentDate"
                        DataFormatString="{0:yyyy/MM/dd HH:mm}" HeaderStyle-Width="150px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                </Columns>
            </MasterTableView>
        </telerik:RadGrid>
    </div>

    <!-- Task History Section -->
    <div class="section-header">Task History</div>
    <div class="view-container">
        <telerik:RadGrid ID="gvHistory" runat="server" PageSize="10" Height="200px"
            AutoGenerateColumns="False" AllowPaging="true"
            OnNeedDataSource="gvHistory_NeedDataSource"
            Skin="Office2007" RenderMode="Lightweight">
            <MasterTableView DataKeyNames="HistoryId" AllowPaging="true" GridLines="None" Font-Size="9">
                <Columns>
                    <telerik:GridBoundColumn DataField="FieldName" HeaderText="Field" UniqueName="FieldName"
                        HeaderStyle-Width="120px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="OldValue" HeaderText="Old Value" UniqueName="OldValue"
                        HeaderStyle-Width="200px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="NewValue" HeaderText="New Value" UniqueName="NewValue"
                        HeaderStyle-Width="200px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridBoundColumn DataField="ChangedBy" HeaderText="Changed By" UniqueName="ChangedBy"
                        HeaderStyle-Width="120px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                    <telerik:GridDateTimeColumn DataField="ChangedDate" HeaderText="Changed Date" UniqueName="ChangedDate"
                        DataFormatString="{0:yyyy/MM/dd HH:mm}" HeaderStyle-Width="150px" HeaderStyle-Font-Bold="true" HeaderStyle-Font-Size="Small" ItemStyle-Font-Size="Small" />
                </Columns>
            </MasterTableView>
        </telerik:RadGrid>
    </div>
</asp:Content>
