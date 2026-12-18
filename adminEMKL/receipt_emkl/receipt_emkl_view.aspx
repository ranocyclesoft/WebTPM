<%@ Page Title="Tanda Terima Customer" Language="vb" AutoEventWireup="false" MasterPageFile="~/SiteMasterPage.Master" CodeBehind="receipt_emkl_view.aspx.vb" Inherits="WebTPM.receipt_emkl_view" %>
<asp:Content ID="Head" ContentPlaceHolderID="head" runat="server" />
<asp:Content ID="Body" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="content-wrapper emkl-page"><section class="content-header"><div class="container-fluid"><h1>Tanda Terima Customer EMKL</h1></div></section><section class="content"><div class="container-fluid"><div class="card"><div class="card-header"><div class="row emkl-filter-row">
<div class="col-12 col-md-2"><label>Date from</label><div class="input-group date" id="receiptDatePickerFrom" data-target-input="nearest"><asp:TextBox ID="txtDateFrom" runat="server" CssClass="form-control datetimepicker-input" data-target="#receiptDatePickerFrom" /><div class="input-group-append" data-target="#receiptDatePickerFrom" data-toggle="datetimepicker"><div class="input-group-text"><i class="fa fa-calendar"></i></div></div></div></div><div class="col-12 col-md-2"><label>Date to</label><div class="input-group date" id="receiptDatePickerTo" data-target-input="nearest"><asp:TextBox ID="txtDateTo" runat="server" CssClass="form-control datetimepicker-input" data-target="#receiptDatePickerTo" /><div class="input-group-append" data-target="#receiptDatePickerTo" data-toggle="datetimepicker"><div class="input-group-text"><i class="fa fa-calendar"></i></div></div></div></div><div class="col-12 col-md-3"><label>Invoice / Customer</label><asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" /></div><div class="col-6 col-md-2 emkl-filter-action"><asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary btn-block text-nowrap" /></div><div class="col-6 col-md-3 emkl-filter-action"><asp:HyperLink ID="btnNew" runat="server" NavigateUrl="receipt_emkl_new.aspx" CssClass="btn btn-success btn-block text-nowrap" Text="New Receipt" /></div>
</div></div><div class="card-body table-responsive"><asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-warning"><asp:Label ID="lblMessage" runat="server" /></asp:Panel><asp:Repeater ID="rptData" runat="server"><HeaderTemplate><table id="receiptEmklTable" class="table table-bordered table-striped"><thead><tr><th>Invoice No</th><th>Type</th><th>Customer</th><th>IDR</th><th>USD</th><th>Sent Date</th><th>Received Date</th><th>Receiver</th><th>Notes</th><th>Action</th></tr></thead><tbody></HeaderTemplate><ItemTemplate><tr><td><%# Eval("InvoiceNo") %></td><td><%# Eval("InvoiceType") %></td><td><%# Eval("CustomerName") %></td><td class="text-right"><%# Eval("AmountIDR", "{0:N0}") %></td><td class="text-right"><%# Eval("AmountUSD", "{0:N0}") %></td><td><%# Eval("SentDate", "{0:dd MMM yyyy}") %></td><td><%# Eval("ReceivedDate", "{0:dd MMM yyyy}") %></td><td><%# Eval("ReceiverName") %></td><td><%# Eval("Notes") %></td><td class="text-center"><asp:HyperLink ID="btnEdit" runat="server" CssClass="btn btn-sm btn-warning" NavigateUrl='<%# "receipt_emkl_edit.aspx?id=" & Eval("Pk_ReceiptEMKL") %>' Visible='<%# CanEdit %>'><i class="fa fa-edit"></i> Edit</asp:HyperLink></td></tr></ItemTemplate><FooterTemplate></tbody></table></FooterTemplate></asp:Repeater></div></div></div></section></div>
<script>
window.addEventListener("load", function () {
    $('#receiptDatePickerFrom, #receiptDatePickerTo').datetimepicker({
        format: 'DD MMM yyyy',
        icons: { time: 'far fa-clock' }
    });

    var table = $("#receiptEmklTable");
    if (!table.length || $.fn.DataTable.isDataTable(table[0])) return;

    table.DataTable({
        paging: true,
        pageLength: 10,
        lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, "All"]],
        lengthChange: true,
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
                title: "Tanda Terima Customer EMKL",
                exportOptions: { modifier: { page: "all", search: "applied" }, columns: ":visible" }
            },
            {
                extend: "excelHtml5",
                text: '<i class="fas fa-file-excel"></i> Excel',
                className: "btn btn-success btn-sm",
                title: "Tanda Terima Customer EMKL",
                filename: "Tanda_Terima_Customer_EMKL",
                exportOptions: { modifier: { page: "all", search: "applied" }, columns: ":visible" }
            },
            {
                extend: "pdfHtml5",
                text: '<i class="fas fa-file-pdf"></i> PDF',
                className: "btn btn-danger btn-sm",
                title: "Tanda Terima Customer EMKL",
                filename: "Tanda_Terima_Customer_EMKL",
                orientation: "landscape",
                pageSize: "A4",
                exportOptions: { modifier: { page: "all", search: "applied" }, columns: ":visible" }
            }
        ]
    });
});
</script></asp:Content>
