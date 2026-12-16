<%@ Page Title="New Customer Receipt" Language="vb" AutoEventWireup="false" MasterPageFile="~/SiteMasterPage.Master" CodeBehind="receipt_emkl_new.aspx.vb" Inherits="WebTPM.receipt_emkl_new" %>

<asp:Content ID="Head" ContentPlaceHolderID="head" runat="server">
    <script type="text/javascript"> 
        $(function () {
            $('#SendDate').datetimepicker({
                minDate: 0,
                minDate: new Date(),
                ignoreReadonly: true,
                format: 'DD MMM yyyy',
                defaultDate: new Date()
            });

            $('#ReceivedDate').datetimepicker({
                minDate: 0,
                minDate: new Date(),
                ignoreReadonly: true,
                format: 'DD MMM yyyy',
                defaultDate: new Date()
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Body" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="content-wrapper">
        <section class="content-header">
            <div class="container-fluid">
                <h1>New Tanda Terima Customer</h1>
            </div>
        </section>
        <section class="content">
            <div class="container-fluid">
                <div class="card">
                    <div class="card-body">
                        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-warning">
                            <asp:Label ID="lblMessage" runat="server" />
                        </asp:Panel>
                        <div class="row">
                            <div class="col-md-6 form-group">
                                <label>Invoice / Debit Note</label>
                                <asp:DropDownList ID="ddlInvoice" runat="server" CssClass="form-control select2" />
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-3 form-group">
                                <label>Sent Date</label>
                                <div class="input-group date" id="SendDate" data-target-input="nearest">
                                    <asp:TextBox runat="server" ID="txtSentDate" CssClass="form-control" data-target="#datePicker"></asp:TextBox>
                                    <div class="input-group-append" data-target="#SendDate" data-toggle="datetimepicker">
                                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 form-group">
                                <label>Received Date</label>
                                 <div class="input-group date" id="ReceivedDate" data-target-input="nearest">
                                    <asp:TextBox runat="server" ID="txtReceivedDate" CssClass="form-control" data-target="#datePicker"></asp:TextBox>
                                    <div class="input-group-append" data-target="#ReceivedDate" data-toggle="datetimepicker">
                                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Receiver Name</label><asp:TextBox ID="txtReceiverName" runat="server" CssClass="form-control" MaxLength="100" />
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Notes</label><asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" MaxLength="500" />
                        </div>
                        <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary" />
                        <a href="receipt_emkl_view.aspx" class="btn btn-secondary">Back</a>
                    </div>
                </div>
            </div>
        </section>
    </div>
</asp:Content>
