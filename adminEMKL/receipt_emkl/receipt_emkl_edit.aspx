<%@ Page Title="Edit Tanda Terima Customer" Language="vb" AutoEventWireup="false" MasterPageFile="~/SiteMasterPage.Master" CodeBehind="receipt_emkl_edit.aspx.vb" Inherits="WebTPM.receipt_emkl_edit" %>
<asp:Content ID="Head" ContentPlaceHolderID="head" runat="server" />
<asp:Content ID="Body" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="content-wrapper emkl-page">
 <section class="content-header"><div class="container-fluid"><h1>Edit Tanda Terima Customer</h1></div></section>
 <section class="content"><div class="container-fluid"><div class="card"><div class="card-body">
  <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-warning"><asp:Label ID="lblMessage" runat="server" /></asp:Panel>
  <div class="row">
   <div class="col-md-6 form-group"><label>Invoice No</label><asp:TextBox ID="txtInvoiceNo" runat="server" CssClass="form-control" ReadOnly="true" /></div>
   <div class="col-md-6 form-group"><label>Customer</label><asp:TextBox ID="txtCustomer" runat="server" CssClass="form-control" ReadOnly="true" /></div>
   <div class="col-md-6 form-group"><label>Sent Date</label><div class="input-group date" id="receiptEditSentDatePicker" data-target-input="nearest"><asp:TextBox ID="txtSentDate" runat="server" CssClass="form-control datetimepicker-input" data-target="#receiptEditSentDatePicker" /><div class="input-group-append" data-target="#receiptEditSentDatePicker" data-toggle="datetimepicker"><div class="input-group-text"><i class="fa fa-calendar"></i></div></div></div></div>
   <div class="col-md-6 form-group"><label>Received Date</label><div class="input-group date" id="receiptEditReceivedDatePicker" data-target-input="nearest"><asp:TextBox ID="txtReceivedDate" runat="server" CssClass="form-control datetimepicker-input" data-target="#receiptEditReceivedDatePicker" /><div class="input-group-append" data-target="#receiptEditReceivedDatePicker" data-toggle="datetimepicker"><div class="input-group-text"><i class="fa fa-calendar"></i></div></div></div></div>
   <div class="col-md-6 form-group"><label>Receiver Name</label><asp:TextBox ID="txtReceiverName" runat="server" CssClass="form-control" MaxLength="100" /></div>
   <div class="col-md-6 form-group"><label>Notes</label><asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" MaxLength="500" /></div>
  </div>
  <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary" /> <a href="receipt_emkl_view.aspx" class="btn btn-secondary">Back</a>
 </div></div></div></section>
</div>
<script>window.addEventListener('load',function(){$('#receiptEditSentDatePicker, #receiptEditReceivedDatePicker').datetimepicker({format:'DD MMM yyyy',icons:{time:'far fa-clock'}});});</script>
</asp:Content>
