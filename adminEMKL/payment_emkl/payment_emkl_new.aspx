<%@ Page Title="New Payment EMKL" Language="vb" AutoEventWireup="false" MasterPageFile="~/SiteMasterPage.Master" CodeBehind="payment_emkl_new.aspx.vb" Inherits="WebTPM.payment_emkl_new" %>

<asp:Content ID="Head" ContentPlaceHolderID="head" runat="server" />
<asp:Content ID="Body" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="content-wrapper">
        <section class="content-header">
            <div class="container-fluid">
                <h1>New Pembayaran EMKL</h1>
            </div>
        </section>
        <section class="content">
            <div class="container-fluid">
                <div class="card">
                    <div class="card-body">
                        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-warning">
                            <asp:Label ID="lblMessage" runat="server" /></asp:Panel>
                        <div class="row">
                            <div class="col-md-4 form-group">
                                <label>Receipt Voucher Number</label><asp:TextBox ID="txtPaymentNo" runat="server" CssClass="form-control" MaxLength="50" /></div>
                            <div class="col-md-3 form-group">
                                <label>Payment Date</label><asp:TextBox ID="txtPaymentDate" runat="server" CssClass="form-control" TextMode="Date" /></div>
                            <div class="col-md-2 form-group">
                                <label>Payment Type</label><asp:DropDownList ID="ddlPaymentMethod" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="CASH">Cash</asp:ListItem>
                                    <asp:ListItem Value="GIRO">Giro</asp:ListItem>
                                    <asp:ListItem Value="TRANSFER">Transfer</asp:ListItem>
                                </asp:DropDownList></div>
                            <div class="col-md-3 form-group">
                                <label>Bank</label><asp:TextBox ID="txtBankName" runat="server" CssClass="form-control" MaxLength="100" /></div>
                        </div>
                        <h5 class="mt-3">Pilih Tagihan</h5>
                        <div class="table-responsive">
                            <table id="eligibleInvoiceTable" class="table table-bordered table-striped table-sm">
                                <thead>
                                    <tr>
                                        <th></th>
                                        <th>Date</th>
                                        <th>Order</th>
                                        <th>Customer</th>
                                        <th>B/L</th>
                                        <th>AJU</th>
                                        <th>Type</th>
                                        <th>Invoice</th>
                                        <th>IDR</th>
                                        <th>USD</th>
                                        <th>PPh</th>
                                        <th>Receipt Date</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptInvoices" runat="server">
                                        <ItemTemplate>
                                            <tr>
                                                <td>
                                                    <input type="checkbox" name="invoiceIds" value='<%# Eval("Pk_InvoiceEMKL") %>' class="invoice-check" data-customer='<%# Eval("CustomerId") %>' data-idr='<%# Convert.ToDecimal(Eval("TotalIDR")).ToString("0.00", Globalization.CultureInfo.InvariantCulture) %>' data-usd='<%# Convert.ToDecimal(Eval("TotalUSD")).ToString("0.00", Globalization.CultureInfo.InvariantCulture) %>' data-pphidr='<%# Convert.ToDecimal(Eval("PPhIDR")).ToString("0.00", Globalization.CultureInfo.InvariantCulture) %>' data-pphusd='<%# Convert.ToDecimal(Eval("PPhUSD")).ToString("0.00", Globalization.CultureInfo.InvariantCulture) %>' /></td>
                                                <td><%# Eval("InvoiceDate", "{0:dd MMM yyyy}") %></td>
                                                <td><%# Eval("Code_OrderEMKL") %></td>
                                                <td><%# Eval("CustomerName") %></td>
                                                <td><%# Eval("BLNo") %></td>
                                                <td><%# Eval("AJUNo") %></td>
                                                <td><%# Eval("InvoiceType") %></td>
                                                <td><%# Eval("InvoiceNo") %></td>
                                                <td class="text-right"><%# Eval("TotalIDR", "{0:N2}") %></td>
                                                <td class="text-right"><%# Eval("TotalUSD", "{0:N2}") %></td>
                                                <td><%# If(Convert.ToBoolean(Eval("IsPPh")), "2%", "-") %></td>
                                                <td><%# Eval("ReceivedDate", "{0:dd MMM yyyy}") %></td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>
                        <div class="row mt-3">
                            <div class="col-md-3 form-group">
                                <label>Gross IDR</label><input id="grossIDR" class="form-control text-right" readonly /></div>
                            <div class="col-md-3 form-group">
                                <label>PPh 2% IDR</label><input id="pphIDR" class="form-control text-right" readonly /></div>
                            <div class="col-md-3 form-group">
                                <label>ADM IDR</label><asp:TextBox ID="txtAdminFeeIDR" runat="server" CssClass="form-control text-right" TextMode="Number" Text="0" step="0.01" min="0" /></div>
                            <div class="col-md-3 form-group">
                                <label>Customer Paid IDR</label><asp:TextBox ID="txtAmountIDR" runat="server" CssClass="form-control text-right" TextMode="Number" step="0.01" min="0" /></div>
                            <div class="col-md-3 form-group">
                                <label>Gross USD</label><input id="grossUSD" class="form-control text-right" readonly /></div>
                            <div class="col-md-3 form-group">
                                <label>PPh 2% USD</label><input id="pphUSD" class="form-control text-right" readonly /></div>
                            <div class="col-md-3 form-group">
                                <label>Customer Paid USD</label><asp:TextBox ID="txtAmountUSD" runat="server" CssClass="form-control text-right" TextMode="Number" step="0.01" min="0" /></div>
                            <div class="col-md-3 form-group pt-4">
                                <asp:CheckBox ID="chkStampDuty" runat="server" Text=" Dikenakan Materai" /></div>
                        </div>
                        <div class="form-group">
                            <label>Notes</label><asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" MaxLength="500" /></div>
                        <asp:Button ID="btnSave" runat="server" Text="Save Payment" CssClass="btn btn-primary" />
                        <a href="payment_emkl_view.aspx" class="btn btn-secondary">Back</a>
                    </div>
                </div>
            </div>
        </section>
    </div>
    <script>
        window.addEventListener("load", function () {
            var table = $("#eligibleInvoiceTable").DataTable({ paging: true, pageLength: 10, lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, "All"]], ordering: true, searching: true, info: true, autoWidth: false, columnDefs: [{ orderable: false, targets: 0 }] });
            function n(v) { return parseFloat(v || "0") || 0; } function f(v) { return v.toFixed(2); }
            function recalc() {
                var customer = null, gidr = 0, gusd = 0, pidr = 0, pusd = 0;
                $(".invoice-check:checked").each(function () { customer = customer || this.dataset.customer; gidr += n(this.dataset.idr); gusd += n(this.dataset.usd); pidr += n(this.dataset.pphidr); pusd += n(this.dataset.pphusd); });
                $(".invoice-check").each(function () { this.disabled = !!customer && !this.checked && this.dataset.customer !== customer; });
                $("#grossIDR").val(f(gidr)); $("#pphIDR").val(f(pidr)); $("#grossUSD").val(f(gusd)); $("#pphUSD").val(f(pusd));
                var adm = n($("#<%=txtAdminFeeIDR.ClientID%>").val()); $("#<%=txtAmountIDR.ClientID%>").val(f(gidr - pidr + adm)); $("#<%=txtAmountUSD.ClientID%>").val(f(gusd - pusd));
    }
    $(document).on("change", ".invoice-check", recalc); $("#<%=txtAdminFeeIDR.ClientID%>").on("input", recalc); recalc();
});
</script>
</asp:Content>
