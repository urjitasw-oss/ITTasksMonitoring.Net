<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FrmTaskEntry.aspx.cs" MasterPageFile="~/Site.Master" Inherits="FrmTaskEntry" MaintainScrollPositionOnPostback="true" %>

<asp:Content runat="server" ID="Content1" ContentPlaceHolderID="CPMain">
    <link href="Assets/Css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .form-title { font-size: 20px; font-weight: bold; font-family: Arial; color: #333; margin: 10px 0; }
        .form-container { border: 1px solid #ddd; padding: 15px; margin: 5px; border-radius: 5px; }
        .field-label { font-weight: bold; font-size: 12px; padding: 8px 5px; vertical-align: top; }
        .field-input { padding: 5px; }
        .btn-area { text-align: center; margin-top: 15px; padding: 10px; }
    </style>

    <telerik:RadAjaxLoadingPanel ID="RadAjaxLoadingPanel1" runat="server" Skin="Office2007" />

    <div class="form-title">
        <asp:Label ID="lblFormTitle" runat="server" Text="New Task Entry" />
    </div>

    <div class="form-container">
        <asp:HiddenField ID="hdnTaskId" runat="server" Value="0" />

        <table width="100%" cellpadding="3" cellspacing="2">
            <tr>
                <td class="field-label" width="15%">Task No:</td>
                <td class="field-input" width="35%">
                    <telerik:RadTextBox ID="txtTaskNo" runat="server" Width="200px" Skin="Office2007" ReadOnly="true" Enabled="false" />
                </td>
                <td class="field-label" width="15%">Status:</td>
                <td class="field-input" width="35%">
                    <telerik:RadComboBox ID="ddlStatus" runat="server" Width="200px" Skin="Office2007"
                        DataTextField="StatusName" DataValueField="StatusId" EmptyMessage="Select Status" />
                </td>
            </tr>
            <tr>
                <td class="field-label">Task Title:<span style="color:red;">*</span></td>
                <td class="field-input" colspan="3">
                    <telerik:RadTextBox ID="txtTaskTitle" runat="server" Width="98%" Skin="Office2007" MaxLength="500"
                        EmptyMessage="Enter Task Title" />
                    <asp:RequiredFieldValidator ID="rfvTaskTitle" runat="server" ControlToValidate="txtTaskTitle"
                        ErrorMessage="Task Title is required" Display="Dynamic" ForeColor="Red" Font-Size="11px" ValidationGroup="TaskEntry" />
                </td>
            </tr>
            <tr>
                <td class="field-label">Description:</td>
                <td class="field-input" colspan="3">
                    <telerik:RadTextBox ID="txtDescription" runat="server" Width="98%" Skin="Office2007" TextMode="MultiLine"
                        Rows="4" MaxLength="4000" EmptyMessage="Enter Task Description" />
                </td>
            </tr>
            <tr>
                <td class="field-label">Category:<span style="color:red;">*</span></td>
                <td class="field-input">
                    <telerik:RadComboBox ID="ddlCategory" runat="server" Width="200px" Skin="Office2007"
                        DataTextField="CategoryName" DataValueField="CategoryId" EmptyMessage="Select Category"
                        AllowCustomText="false" MarkFirstMatch="true" Filter="StartsWith" />
                    <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="ddlCategory"
                        ErrorMessage="Category is required" Display="Dynamic" ForeColor="Red" Font-Size="11px" ValidationGroup="TaskEntry"
                        InitialValue="" />
                </td>
                <td class="field-label">Department:</td>
                <td class="field-input">
                    <telerik:RadComboBox ID="ddlDepartment" runat="server" Width="200px" Skin="Office2007"
                        DataTextField="DepartmentName" DataValueField="DepartmentId" EmptyMessage="Select Department"
                        AllowCustomText="false" MarkFirstMatch="true" Filter="StartsWith" />
                </td>
            </tr>
            <tr>
                <td class="field-label">Priority:<span style="color:red;">*</span></td>
                <td class="field-input">
                    <telerik:RadComboBox ID="ddlPriority" runat="server" Width="200px" Skin="Office2007"
                        DataTextField="PriorityName" DataValueField="PriorityId" EmptyMessage="Select Priority"
                        AllowCustomText="false" />
                    <asp:RequiredFieldValidator ID="rfvPriority" runat="server" ControlToValidate="ddlPriority"
                        ErrorMessage="Priority is required" Display="Dynamic" ForeColor="Red" Font-Size="11px" ValidationGroup="TaskEntry"
                        InitialValue="" />
                </td>
                <td class="field-label">Assigned To:<span style="color:red;">*</span></td>
                <td class="field-input">
                    <telerik:RadComboBox ID="ddlAssignedTo" runat="server" Width="200px" Skin="Office2007"
                        DataTextField="EmpName" DataValueField="EmpId" EmptyMessage="Select Employee"
                        AllowCustomText="false" MarkFirstMatch="true" Filter="Contains" />
                    <asp:RequiredFieldValidator ID="rfvAssignedTo" runat="server" ControlToValidate="ddlAssignedTo"
                        ErrorMessage="Assigned To is required" Display="Dynamic" ForeColor="Red" Font-Size="11px" ValidationGroup="TaskEntry"
                        InitialValue="" />
                </td>
            </tr>
            <tr>
                <td class="field-label">Start Date:</td>
                <td class="field-input">
                    <telerik:RadDatePicker ID="dtStartDate" runat="server" Width="200px" Skin="Office2007">
                        <Calendar runat="server">
                            <SpecialDays>
                                <telerik:RadCalendarDay Repeatable="Today">
                                    <ItemStyle CssClass="rcToday" BackColor="Yellow" />
                                </telerik:RadCalendarDay>
                            </SpecialDays>
                        </Calendar>
                    </telerik:RadDatePicker>
                </td>
                <td class="field-label">Due Date:<span style="color:red;">*</span></td>
                <td class="field-input">
                    <telerik:RadDatePicker ID="dtDueDate" runat="server" Width="200px" Skin="Office2007">
                        <Calendar runat="server">
                            <SpecialDays>
                                <telerik:RadCalendarDay Repeatable="Today">
                                    <ItemStyle CssClass="rcToday" BackColor="Yellow" />
                                </telerik:RadCalendarDay>
                            </SpecialDays>
                        </Calendar>
                    </telerik:RadDatePicker>
                </td>
            </tr>
            <tr>
                <td class="field-label">Estimated Hours:</td>
                <td class="field-input">
                    <telerik:RadNumericTextBox ID="txtEstimatedHours" runat="server" Width="200px" Skin="Office2007"
                        MinValue="0" MaxValue="9999" NumberFormat-DecimalDigits="2" />
                </td>
                <td class="field-label">Actual Hours:</td>
                <td class="field-input">
                    <telerik:RadNumericTextBox ID="txtActualHours" runat="server" Width="200px" Skin="Office2007"
                        MinValue="0" MaxValue="9999" NumberFormat-DecimalDigits="2" />
                </td>
            </tr>
            <tr>
                <td class="field-label">% Complete:</td>
                <td class="field-input">
                    <telerik:RadSlider ID="sliderPercent" runat="server" Width="200px" Skin="Office2007"
                        MinimumValue="0" MaximumValue="100" SmallChange="5" LargeChange="10"
                        Value="0" IsSelectionRangeEnabled="false" />
                </td>
                <td class="field-label">Completed Date:</td>
                <td class="field-input">
                    <telerik:RadDatePicker ID="dtCompletedDate" runat="server" Width="200px" Skin="Office2007">
                        <Calendar runat="server">
                            <SpecialDays>
                                <telerik:RadCalendarDay Repeatable="Today">
                                    <ItemStyle CssClass="rcToday" BackColor="Yellow" />
                                </telerik:RadCalendarDay>
                            </SpecialDays>
                        </Calendar>
                    </telerik:RadDatePicker>
                </td>
            </tr>
            <tr>
                <td class="field-label">Remarks:</td>
                <td class="field-input" colspan="3">
                    <telerik:RadTextBox ID="txtRemarks" runat="server" Width="98%" Skin="Office2007" TextMode="MultiLine"
                        Rows="3" MaxLength="2000" EmptyMessage="Enter Remarks" />
                </td>
            </tr>
        </table>

        <div class="btn-area">
            <telerik:RadButton ID="btnSave" runat="server" Text="Save" Skin="Office2007" OnClick="btnSave_Click"
                Width="100px" ValidationGroup="TaskEntry" />
            &nbsp;&nbsp;
            <telerik:RadButton ID="btnClear" runat="server" Text="Clear" Skin="Office2007" OnClick="btnClear_Click"
                Width="100px" CausesValidation="false" />
            &nbsp;&nbsp;
            <telerik:RadButton ID="btnBack" runat="server" Text="Back to List" Skin="Office2007" OnClick="btnBack_Click"
                Width="120px" CausesValidation="false" />
        </div>

        <div style="text-align: center; margin-top: 5px;">
            <asp:Label ID="lblMessage" runat="server" Font-Size="12px" />
        </div>
    </div>

    <!-- Task Comments Section (visible only for edit) -->
    <asp:Panel ID="pnlComments" runat="server" Visible="false">
        <div class="form-title" style="margin-top: 15px;">Task Comments</div>
        <div class="form-container">
            <table width="100%">
                <tr>
                    <td class="field-label" width="15%">Add Comment:</td>
                    <td class="field-input" width="65%">
                        <telerik:RadTextBox ID="txtComment" runat="server" Width="100%" Skin="Office2007" TextMode="MultiLine" Rows="2" />
                    </td>
                    <td width="20%" style="padding-left: 10px;">
                        <telerik:RadButton ID="btnAddComment" runat="server" Text="Add Comment" Skin="Office2007"
                            OnClick="btnAddComment_Click" CausesValidation="false" />
                    </td>
                </tr>
            </table>

            <telerik:RadGrid ID="gvComments" runat="server" PageSize="5" Height="200px"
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
    </asp:Panel>
</asp:Content>
