<%@ Page Title="Invoice EMKL" Language="vb" AutoEventWireup="false" MasterPageFile="~/SiteMasterPage.Master" CodeBehind="invoice_emkl_view.aspx.vb" Inherits="WebTPM.invoice_emkl_view" %>

<asp:Content ID="Head" ContentPlaceHolderID="head" runat="server">
    <!-- Page specific script -->
    <script>    
        $(function () {
            $('#datePickerDateFrom').datetimepicker({
                format: 'DD MMM yyyy',
                icons: { time: 'far fa-clock' },
                defaultDate: new Date()
            });

            $('#datePickerDateTo').datetimepicker({
                ignoreReadonly: true,
                format: 'DD MMM yyyy',
                icons: { time: 'far fa-clock' },
                defaultDate: new Date()
            });

            $("#invoiceEmklTable").DataTable({
                "lengthChange": true,
                "autoWidth": false,
                "buttons": [
                    {
                        extend: 'copy',
                        text: 'copy',
                        exportOptions: {
                            modifier: {
                                page: 'all',
                            },
                            columns: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
                        }
                    },
                    {
                        extend: 'excel',
                        text: 'excel',
                        exportOptions: {
                            modifier: {
                                page: 'all'
                            },
                            columns: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
                        }
                    },
                    {
                        extend: 'pdf',
                        text: 'pdf',
                        exportOptions: {
                            modifier: {
                                page: 'all',
                            },
                            columns: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
                        }
                    }
                ]
            }).buttons().container().appendTo('#invoiceEmklTable_wrapper .col-md-6:eq(0)');
        });
    </script> 
</asp:Content>
<asp:Content ID="Body" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="content-wrapper">
        <section class="content-header">
            <div class="container-fluid">
                <h1>Invoice EMKL</h1>
            </div>
        </section>
        <section class="content">
            <div class="container-fluid">
                <div class="card">
                    <div class="card-header">
                        <div class="row">
                            <div class="col-md-2">
                                <div class="form-group">
                                    <label for="txtDateFrom">Date From</label>
                                    <div class="input-group date" id="datePickerDateFrom" data-target-input="nearest">
                                        <asp:TextBox runat="server" ID="txtDateFrom" CssClass="form-control" data-target="#datePicker"></asp:TextBox>
                                        <div class="input-group-append" data-target="#datePickerDateFrom" data-toggle="datetimepicker">
                                            <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-2">
                                <div class="form-group">
                                    <label for="txtDateTo">Date To</label>
                                    <div class="input-group date" id="datePickerDateTo" data-target-input="nearest">
                                        <asp:TextBox runat="server" ID="txtDateTo" CssClass="form-control" data-target="#datePicker"></asp:TextBox>
                                        <div class="input-group-append" data-target="#datePickerDateTo" data-toggle="datetimepicker">
                                            <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="form-group">
                                    <label>JO / Order / B/L / AJU</label>
                                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" />
                                </div>
                            </div>
                            <div class="col-md-2">
                                <div class="form-group">
                                    <label>Status</label>
                                    <asp:TextBox ID="txtStatus" runat="server" CssClass="form-control" />
                                </div>
                            </div>
                            <div class="col-md-1" style="padding-top: 32px">
                                <div class="form-group">
                                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" />
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="card-body table-responsive">
                        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-warning">
                            <asp:Label ID="lblMessage" runat="server" />
                        </asp:Panel>
                        <asp:Repeater ID="rptData" runat="server">
                            <HeaderTemplate>
                                <table id="invoiceEmklTable" class="table table-bordered table-striped">
                                    <thead>
                                        <tr>
                                            <th>Job Order</th>
                                            <th>Order</th>
                                            <th>B/L</th>
                                            <th>AJU</th>
                                            <th>Status</th>
                                            <th>Jaminan</th>
                                            <th>Invoice Jasa</th>
                                            <th>Invoice Trucking</th>
                                            <th>Debit Note</th>
                                            <th>DN Case</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <tr>
                                    <td><%# Eval("Code_OrderEMKL") %></td>
                                    <td><%# Eval("CustomerOrder") %></td>
                                    <td><%# Eval("BLNo") %></td>
                                    <td><%# Eval("AJUNo") %></td>
                                    <td><%# Eval("OrderStatus") %></td>
                                    <td><%# Eval("GuaranteeStatus") %></td>
                                    <td class='<%# PrintedClass(Eval("JasaPrintCount")) %>'>
                                        <asp:HyperLink runat="server" Visible='<%# HasInvoice(Eval("JasaId")) AndAlso CanPrint() %>' NavigateUrl='<%# PrintUrl(Eval("JasaId")) %>' Text='<%# Eval("JasaNo") %>' Target="_blank" /><asp:LinkButton runat="server" Visible='<%# Not HasInvoice(Eval("JasaId")) AndAlso CanAdd() %>' Enabled='<%# HasFee(Eval("JasaFeeCount")) %>' CommandName="Generate" CommandArgument='<%# Eval("Pk_OrderEMKL") & "|JASA" %>' Text="Generate" /></td>
                                    <td class='<%# PrintedClass(Eval("TruckingPrintCount")) %>'>
                                        <asp:HyperLink runat="server" Visible='<%# HasInvoice(Eval("TruckingId")) AndAlso CanPrint() %>' NavigateUrl='<%# PrintUrl(Eval("TruckingId")) %>' Text='<%# Eval("TruckingNo") %>' Target="_blank" /><asp:LinkButton runat="server" Visible='<%# Not HasInvoice(Eval("TruckingId")) AndAlso CanAdd() %>' Enabled='<%# HasFee(Eval("TruckingFeeCount")) %>' CommandName="Generate" CommandArgument='<%# Eval("Pk_OrderEMKL") & "|TRUCKING" %>' Text="Generate" /></td>
                                    <td class='<%# PrintedClass(Eval("ReimbursePrintCount")) %>'>
                                        <asp:HyperLink runat="server" Visible='<%# HasInvoice(Eval("ReimburseId")) AndAlso CanPrint() %>' NavigateUrl='<%# PrintUrl(Eval("ReimburseId")) %>' Text='<%# Eval("ReimburseNo") %>' Target="_blank" /><asp:LinkButton runat="server" Visible='<%# Not HasInvoice(Eval("ReimburseId")) AndAlso CanAdd() %>' Enabled='<%# HasFee(Eval("ReimburseFeeCount")) %>' CommandName="Generate" CommandArgument='<%# Eval("Pk_OrderEMKL") & "|REIMBURSE" %>' Text="Generate" /></td>
                                    <td class='<%# PrintedClass(Eval("DNCasePrintCount")) %>'>
                                        <asp:HyperLink runat="server" Visible='<%# HasInvoice(Eval("DNCaseId")) AndAlso CanPrint() %>' NavigateUrl='<%# PrintUrl(Eval("DNCaseId")) %>' Text='<%# Eval("DNCaseNo") %>' Target="_blank" /><asp:LinkButton runat="server" Visible='<%# Not HasInvoice(Eval("DNCaseId")) AndAlso CanAdd() %>' Enabled='<%# HasFee(Eval("DNCaseFeeCount")) %>' CommandName="Generate" CommandArgument='<%# Eval("Pk_OrderEMKL") & "|DN_CASE" %>' Text="Generate" /></td>
                                </tr>
                            </ItemTemplate>
                            <FooterTemplate></tbody></table></FooterTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>
        </section>
    </div>
</asp:Content>
