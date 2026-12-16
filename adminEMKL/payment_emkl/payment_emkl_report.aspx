<%@ Page Title="Report Pembayaran EMKL" Language="vb" AutoEventWireup="false" MasterPageFile="~/SiteMasterPage.Master" CodeBehind="payment_emkl_report.aspx.vb" Inherits="WebTPM.payment_emkl_report" %>

<asp:Content ID="Head" ContentPlaceHolderID="head" runat="server" />
<asp:Content ID="Body" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="content-wrapper">
        <section class="content-header">
            <div class="container-fluid">
                <h1>Report Pembayaran Invoice / Debit Note EMKL</h1>
            </div>
        </section>
        <section class="content">
            <div class="container-fluid">
                <div class="card">
                    <div class="card-header">
                        <div class="row">
                            <div class="col-12 col-md-3">
                                <label>Month</label><asp:DropDownList ID="ddlMonth" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="1">January</asp:ListItem>
                                    <asp:ListItem Value="2">February</asp:ListItem>
                                    <asp:ListItem Value="3">March</asp:ListItem>
                                    <asp:ListItem Value="4">April</asp:ListItem>
                                    <asp:ListItem Value="5">May</asp:ListItem>
                                    <asp:ListItem Value="6">June</asp:ListItem>
                                    <asp:ListItem Value="7">July</asp:ListItem>
                                    <asp:ListItem Value="8">August</asp:ListItem>
                                    <asp:ListItem Value="9">September</asp:ListItem>
                                    <asp:ListItem Value="10">October</asp:ListItem>
                                    <asp:ListItem Value="11">November</asp:ListItem>
                                    <asp:ListItem Value="12">December</asp:ListItem>
                                </asp:DropDownList></div>
                            <div class="col-12 col-md-2">
                                <label>Year</label><asp:TextBox ID="txtYear" runat="server" CssClass="form-control" TextMode="Number" min="2000" max="2100" /></div>
                            <div class="col-12 col-md-3">
                                <label>Status</label><asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="LUNAS">Lunas</asp:ListItem>
                                    <asp:ListItem Value="BELUM_LUNAS">Belum Lunas</asp:ListItem>
                                </asp:DropDownList></div>
                            <div class="col-12 col-md-2 d-flex align-items-end mt-2 mt-md-0">
                                <asp:Button ID="btnSearch" runat="server" Text="Show Report" CssClass="btn btn-primary btn-block text-nowrap" /></div>
                        </div>
                    </div>
                    <div class="card-body table-responsive">
                        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-warning">
                            <asp:Label ID="lblMessage" runat="server" /></asp:Panel>
                        <div class="row mb-3">
                            <div class="col-md-4">
                                <div class="small-box bg-info">
                                    <div class="inner">
                                        <h4>
                                            <asp:Label ID="lblTotalIDR" runat="server" /></h4>
                                        <p>Total IDR</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="small-box bg-success">
                                    <div class="inner">
                                        <h4>
                                            <asp:Label ID="lblTotalUSD" runat="server" /></h4>
                                        <p>Total USD</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="small-box bg-secondary">
                                    <div class="inner">
                                        <h4>
                                            <asp:Label ID="lblRowCount" runat="server" /></h4>
                                        <p>Total Records</p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <asp:Panel ID="pnlPaid" runat="server">
                            <asp:Repeater ID="rptPaid" runat="server">
                                <HeaderTemplate>
                                    <table id="paidReportTable" class="table table-bordered table-striped table-sm">
                                        <thead>
                                            <tr>
                                                <th>Payment Date</th>
                                                <th>Close Date</th>
                                                <th>Voucher</th>
                                                <th>Customer</th>
                                                <th>Order</th>
                                                <th>Invoice</th>
                                                <th>Gross IDR</th>
                                                <th>PPh IDR</th>
                                                <th>ADM</th>
                                                <th>Materai</th>
                                                <th>Paid IDR</th>
                                                <th>Paid USD</th>
                                                <th>Type</th>
                                                <th>Bank</th>
                                                <th>Notes</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td><%# Eval("PaymentDate", "{0:dd MMM yyyy}") %></td>
                                        <td><%# Eval("CloseDate", "{0:dd MMM yyyy HH:mm}") %></td>
                                        <td><%# Eval("PaymentNo") %></td>
                                        <td><%# Eval("CustomerName") %></td>
                                        <td><%# Eval("OrderNumbers") %></td>
                                        <td><%# Eval("InvoiceNumbers") %></td>
                                        <td class="text-right"><%# Eval("GrossIDR", "{0:N2}") %></td>
                                        <td class="text-right"><%# Eval("PPhIDR", "{0:N2}") %></td>
                                        <td class="text-right"><%# Eval("AdminFeeIDR", "{0:N2}") %></td>
                                        <td><%# If(Convert.ToBoolean(Eval("HasStampDuty")), "Yes", "No") %></td>
                                        <td class="text-right"><%# Eval("AmountIDR", "{0:N2}") %></td>
                                        <td class="text-right"><%# Eval("AmountUSD", "{0:N2}") %></td>
                                        <td><%# Eval("PaymentMethod") %></td>
                                        <td><%# Eval("BankName") %></td>
                                        <td><%# Eval("Notes") %></td>
                                    </tr>
                                </ItemTemplate>
                                <FooterTemplate></tbody></table></FooterTemplate>
                            </asp:Repeater>
                        </asp:Panel>

                        <asp:Panel ID="pnlUnpaid" runat="server">
                            <asp:Repeater ID="rptUnpaid" runat="server">
                                <HeaderTemplate>
                                    <table id="unpaidReportTable" class="table table-bordered table-striped table-sm">
                                        <thead>
                                            <tr>
                                                <th>Document Date</th>
                                                <th>ETA Ship</th>
                                                <th>Finish Date</th>
                                                <th>Invoice Date</th>
                                                <th>Receipt Date</th>
                                                <th>Order</th>
                                                <th>Invoice</th>
                                                <th>Type</th>
                                                <th>Customer</th>
                                                <th>AJU</th>
                                                <th>Outstanding IDR</th>
                                                <th>Outstanding USD</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td><%# Eval("DocumentDate", "{0:dd MMM yyyy}") %></td>
                                        <td><%# Eval("ETA_Ship", "{0:dd MMM yyyy}") %></td>
                                        <td><%# Eval("FinishDate", "{0:dd MMM yyyy}") %></td>
                                        <td><%# Eval("InvoiceDate", "{0:dd MMM yyyy}") %></td>
                                        <td><%# Eval("ReceivedDate", "{0:dd MMM yyyy}") %></td>
                                        <td><%# Eval("Code_OrderEMKL") %></td>
                                        <td><%# Eval("InvoiceNo") %></td>
                                        <td><%# Eval("InvoiceType") %></td>
                                        <td><%# Eval("CustomerName") %></td>
                                        <td><%# Eval("AJUNo") %></td>
                                        <td class="text-right"><%# Eval("OutstandingIDR", "{0:N2}") %></td>
                                        <td class="text-right"><%# Eval("OutstandingUSD", "{0:N2}") %></td>
                                    </tr>
                                </ItemTemplate>
                                <FooterTemplate></tbody></table></FooterTemplate>
                            </asp:Repeater>
                        </asp:Panel>
                    </div>
                </div>
            </div>
        </section>
    </div>
    <script>
        window.addEventListener("load", function () {
            function init(id, title, file) {
                var t = $(id); if (!t.length || $.fn.DataTable.isDataTable(t[0])) return; t.DataTable({
                    paging: true, pageLength: 10, lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, "All"]], ordering: true, searching: true, info: true, autoWidth: false, dom: "<'row mb-2'<'col-sm-12 col-md-7'B><'col-sm-12 col-md-5'f>><'row'<'col-sm-12'tr>><'row mt-2'<'col-sm-12 col-md-5'i><'col-sm-12 col-md-7'p>>", buttons: [
                        { extend: "copyHtml5", text: '<i class="fas fa-copy"></i> Copy', className: "btn btn-secondary btn-sm", title: title, exportOptions: { modifier: { page: "all", search: "applied" }, columns: ":visible" } },
                        { extend: "excelHtml5", text: '<i class="fas fa-file-excel"></i> Excel', className: "btn btn-success btn-sm", title: title, filename: file, exportOptions: { modifier: { page: "all", search: "applied" }, columns: ":visible" } },
                        { extend: "pdfHtml5", text: '<i class="fas fa-file-pdf"></i> PDF', className: "btn btn-danger btn-sm", title: title, filename: file, orientation: "landscape", pageSize: "A4", exportOptions: { modifier: { page: "all", search: "applied" }, columns: ":visible" } },
                        { extend: "print", text: '<i class="fas fa-print"></i> Print', className: "btn btn-primary btn-sm", title: title, exportOptions: { modifier: { page: "all", search: "applied" }, columns: ":visible" } }
                    ]
                });
            }
            init("#paidReportTable", "Report Pembayaran EMKL - Lunas", "Report_Pembayaran_EMKL_Lunas");
            init("#unpaidReportTable", "Report Pembayaran EMKL - Belum Lunas", "Report_Pembayaran_EMKL_Belum_Lunas");
        });
</script>
</asp:Content>
