<%@ Page Title="Tanda Terima Customer" Language="vb" AutoEventWireup="false" MasterPageFile="~/SiteMasterPage.Master" CodeBehind="receipt_emkl_new.aspx.vb" Inherits="WebTPM.receipt_emkl_new" %>
<asp:Content ID="Head" ContentPlaceHolderID="head" runat="server" />
<asp:Content ID="Body" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="content-wrapper emkl-page">
 <section class="content-header"><div class="container-fluid"><h1>Tanda Terima Customer</h1></div></section>
 <section class="content"><div class="container-fluid"><div class="card"><div class="card-body">
  <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-warning"><asp:Label ID="lblMessage" runat="server" /></asp:Panel>
  <div class="row">
   <div class="col-md-6 form-group"><label>Sent Date</label><div class="input-group date" id="receiptSentDatePicker" data-target-input="nearest"><asp:TextBox ID="txtSentDate" runat="server" CssClass="form-control datetimepicker-input" data-target="#receiptSentDatePicker" /><div class="input-group-append" data-target="#receiptSentDatePicker" data-toggle="datetimepicker"><div class="input-group-text"><i class="fa fa-calendar"></i></div></div></div></div>
   <div class="col-md-6 form-group"><label>Received Date</label><div class="input-group date" id="receiptReceivedDatePicker" data-target-input="nearest"><asp:TextBox ID="txtReceivedDate" runat="server" CssClass="form-control datetimepicker-input" data-target="#receiptReceivedDatePicker" /><div class="input-group-append" data-target="#receiptReceivedDatePicker" data-toggle="datetimepicker"><div class="input-group-text"><i class="fa fa-calendar"></i></div></div></div></div>
   <div class="col-md-6 form-group"><label>Receiver Name</label><asp:TextBox ID="txtReceiverName" runat="server" CssClass="form-control" MaxLength="100" /></div>
   <div class="col-md-6 form-group"><label>Notes</label><asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" MaxLength="500" /></div>
  </div>
  <div class="form-group"><label>Invoice / Debit Note</label>
   <div class="table-responsive"><asp:Repeater ID="rptInvoices" runat="server">
    <HeaderTemplate><table class="table table-bordered table-striped receipt-invoice-table"><thead><tr><th class="text-center"><input type="checkbox" id="checkAllInvoices" aria-label="Select all invoices" /></th><th>Invoice No</th><th>Type</th><th>Customer</th><th class="text-right">IDR</th><th class="text-right">USD</th></tr></thead><tbody></HeaderTemplate>
    <ItemTemplate><tr><td class="text-center"><asp:CheckBox ID="chkInvoice" runat="server" CssClass="invoice-check" /><asp:HiddenField ID="hidInvoiceId" runat="server" Value='<%# Eval("Pk_InvoiceEMKL") %>' /></td><td><%# Eval("InvoiceNo") %></td><td><%# Eval("InvoiceType") %></td><td><%# Eval("CustomerName") %></td><td class="text-right"><%# Eval("TotalIDR", "{0:N0}") %></td><td class="text-right"><%# Eval("TotalUSD", "{0:N0}") %></td></tr></ItemTemplate>
    <FooterTemplate></tbody></table></FooterTemplate>
   </asp:Repeater></div>
   <asp:Label ID="lblNoInvoice" runat="server" Visible="false" CssClass="text-muted" Text="Tidak ada invoice yang tersedia untuk tanda terima." />
  </div>
  <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary" /> <a href="receipt_emkl_view.aspx" class="btn btn-secondary">Back</a>
 </div></div></div></section>
</div>
<script>
window.addEventListener('load', function () {
 $('#receiptSentDatePicker, #receiptReceivedDatePicker').datetimepicker({format:'DD MMM yyyy',icons:{time:'far fa-clock'}});
 var all=document.getElementById('checkAllInvoices');
 if(all){all.addEventListener('change',function(){document.querySelectorAll('.invoice-check input[type=checkbox]').forEach(function(c){c.checked=all.checked;});});}
});
</script>
</asp:Content>
