<%@ Page Title="Invoice EMKL" Language="vb" AutoEventWireup="false" MasterPageFile="~/SiteMasterPage.Master" CodeBehind="invoice_emkl_view.aspx.vb" Inherits="WebTPM.invoice_emkl_view" %>

<asp:Content ID="Head" ContentPlaceHolderID="head" runat="server">
    <style>
        .aspNetDisabled,
        a.aspNetDisabled {
            color: #9ca3af !important;
            cursor: not-allowed !important;
            pointer-events: none;
            text-decoration: none !important;
            opacity: .65;
        }
    </style>
</asp:Content>
<asp:Content ID="Body" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="content-wrapper emkl-page">
        <section class="content-header">
            <div class="container-fluid">
                <h1>Invoice EMKL</h1>
            </div>
        </section>
        <section class="content">
            <div class="container-fluid">
                <div class="card">
                    <div class="card-header">
                        <div class="row emkl-filter-row">
                            <div class="col-md-2">
                                <label>Date from</label><div class="input-group date" id="invoiceDatePickerFrom" data-target-input="nearest">
                                    <asp:TextBox ID="txtDateFrom" runat="server" CssClass="form-control datetimepicker-input" data-target="#invoiceDatePickerFrom" /><div class="input-group-append" data-target="#invoiceDatePickerFrom" data-toggle="datetimepicker">
                                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-2">
                                <label>Date to</label><div class="input-group date" id="invoiceDatePickerTo" data-target-input="nearest">
                                    <asp:TextBox ID="txtDateTo" runat="server" CssClass="form-control datetimepicker-input" data-target="#invoiceDatePickerTo" /><div class="input-group-append" data-target="#invoiceDatePickerTo" data-toggle="datetimepicker">
                                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <label>JO / Order / B/L / AJU</label><asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" /></div>
                            <div class="col-md-2">
                                <label>Status</label><asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control select2" /></div>
                            <div class="col-md-2 emkl-filter-action">
                                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary btn-block text-nowrap" /></div>
                        </div>
                    </div>
                    <div class="card-body table-responsive">
                        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-warning">
                            <asp:Label ID="lblMessage" runat="server" /></asp:Panel>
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
    <script type="text/javascript">
        window.addEventListener("load", function () {
            $('#invoiceDatePickerFrom, #invoiceDatePickerTo').datetimepicker({
                format: 'DD MMM yyyy',
                icons: { time: 'far fa-clock' }
            });

            var table = $("#invoiceEmklTable");
            if (!table.length || $.fn.DataTable.isDataTable(table[0])) {
                return;
            }

            table.DataTable({
                paging: true,
                pageLength: 10,
                lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, "All"]],
                ordering: true,
                searching: true,
                info: true,
                autoWidth: false,
                dom: "<'row mb-2'<'col-sm-12 col-md-6'B><'col-sm-12 col-md-6'f>>" +
                    "<'row'<'col-sm-12'tr>>" +
                    "<'row mt-2'<'col-sm-12 col-md-5'i><'col-sm-12 col-md-7'p>>",
                buttons: [
                    {
                        extend: "copyHtml5",
                        text: '<i class="fas fa-copy"></i> Copy',
                        className: "btn btn-secondary btn-sm",
                        title: "Invoice EMKL",
                        exportOptions: { columns: ":visible" }
                    },
                    {
                        extend: "excelHtml5",
                        text: '<i class="fas fa-file-excel"></i> Excel',
                        className: "btn btn-success btn-sm",
                        title: "Invoice EMKL",
                        filename: "Invoice_EMKL",
                        exportOptions: { columns: ":visible" }
                    },
                    {
                        extend: "pdfHtml5",
                        text: '<i class="fas fa-file-pdf"></i> PDF',
                        className: "btn btn-danger btn-sm",
                        title: "Invoice EMKL",
                        filename: "Invoice_EMKL",
                        orientation: "landscape",
                        pageSize: "A4",
                        exportOptions: { columns: ":visible" }
                    }
                ]
            });
        });
</script>
</asp:Content>
