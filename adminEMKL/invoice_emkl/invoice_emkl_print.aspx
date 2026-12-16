<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="invoice_emkl_print.aspx.vb" Inherits="WebTPM.invoice_emkl_print" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Invoice EMKL</title>
    <style>
        @page {
            size: A4 portrait;
            margin: 12mm;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            color: #111;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 12px;
        }

        .page {
            width: 100%;
            max-width: 190mm;
            margin: 0 auto;
        }

        .actions {
            margin: 0 auto 16px;
            max-width: 190mm;
            text-align: right;
        }

            .actions input {
                padding: 7px 18px;
                border: 1px solid #555;
                border-radius: 3px;
                background: #fff;
                cursor: pointer;
            }

        .document-header {
            border-bottom: 2px solid #111;
            padding-bottom: 10px;
            text-align: center;
        }

        .document-title {
            margin: 0;
            font-size: 20px;
            text-transform: uppercase;
        }

        .document-number {
            margin: 5px 0 0;
            font-size: 14px;
            font-weight: normal;
        }

        .information {
            width: 100%;
            margin-top: 16px;
            border-collapse: collapse;
        }

            .information td {
                padding: 3px 4px;
                vertical-align: top;
            }

            .information .label {
                width: 16%;
                font-weight: bold;
                white-space: nowrap;
            }

            .information .separator {
                width: 2%;
                padding-left: 0;
                padding-right: 0;
            }

            .information .value {
                width: 32%;
            }

        .items {
            width: 100%;
            margin-top: 18px;
            border-collapse: collapse;
        }

            .items th, .items td {
                border: 1px solid #222;
                padding: 7px 8px;
            }

            .items th {
                background: #ededed;
                text-align: center;
            }

            .items .description {
                width: 56%;
            }

            .items .currency {
                width: 22%;
                text-align: right;
                white-space: nowrap;
            }

        .item-note {
            display: block;
            margin-top: 2px;
            color: #444;
            font-size: 10px;
        }

        .summary {
            width: 100%;
            margin-top: 10px;
            border-collapse: collapse;
        }

            .summary td {
                padding: 4px 8px;
            }

            .summary .summary-label {
                width: 56%;
                text-align: right;
                font-weight: bold;
            }

            .summary .summary-value {
                width: 22%;
                border-bottom: 1px solid #222;
                text-align: right;
                font-weight: bold;
            }

        .words, .bank {
            margin-top: 16px;
        }

        .detail-row {
            display: flex;
            margin: 5px 0;
        }

        .detail-label {
            flex: 0 0 110px;
            font-weight: bold;
        }

        .detail-value {
            flex: 1;
        }

        .approval {
            width: 230px;
            margin: 42px 0 0 auto;
            text-align: center;
        }

        .approval-space {
            height: 65px;
        }

        .approval-line {
            border-top: 1px solid #111;
            padding-top: 4px;
        }

        .print-info {
            margin-top: 24px;
            color: #666;
            font-size: 10px;
        }

        .error {
            margin: 20px;
            padding: 12px;
            border: 1px solid #b91c1c;
            color: #b91c1c;
        }

        @media print {
            .actions {
                display: none;
            }

            body {
                print-color-adjust: exact;
                -webkit-print-color-adjust: exact;
            }

            .page {
                max-width: none;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="actions">
            <asp:Button ID="btnPrint" runat="server" Text="Print" OnClientClick="window.print(); return false;" />
        </div>

        <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="error">
            <asp:Label ID="lblError" runat="server" />
        </asp:Panel>

        <asp:Panel ID="pnlInvoice" runat="server" CssClass="page">
            <div class="document-header">
                <h1 class="document-title">
                    <asp:Label ID="lblTitle" runat="server" /></h1>
                <h2 class="document-number">
                    <asp:Label ID="lblInvoiceNo" runat="server" /></h2>
            </div>

            <table class="information">
                <tr>
                    <td class="label">Tanggal</td>
                    <td class="separator">:</td>
                    <td class="value">
                        <asp:Label ID="lblDate" runat="server" /></td>
                    <td class="label">PT / Customer</td>
                    <td class="separator">:</td>
                    <td class="value">
                        <asp:Label ID="lblCustomer" runat="server" /></td>
                </tr>
                <tr>
                    <td class="label">B/L</td>
                    <td class="separator">:</td>
                    <td class="value">
                        <asp:Label ID="lblBL" runat="server" /></td>
                    <td class="label">AJU</td>
                    <td class="separator">:</td>
                    <td class="value">
                        <asp:Label ID="lblAJU" runat="server" /></td>
                </tr>
                <tr>
                    <td class="label">Party</td>
                    <td class="separator">:</td>
                    <td class="value">
                        <asp:Label ID="lblParty" runat="server" /></td>
                    <td class="label">Nama Kapal</td>
                    <td class="separator">:</td>
                    <td class="value">
                        <asp:Label ID="lblShip" runat="server" /></td>
                </tr>
                <tr>
                    <td class="label">Nama Shipper</td>
                    <td class="separator">:</td>
                    <td class="value">
                        <asp:Label ID="lblShipper" runat="server" /></td>
                    <td class="label">Nama Barang</td>
                    <td class="separator">:</td>
                    <td class="value">
                        <asp:Label ID="lblGoods" runat="server" /></td>
                </tr>
                <tr>
                    <td class="label">Tujuan</td>
                    <td class="separator">:</td>
                    <td colspan="4">
                        <asp:Label ID="lblDestination" runat="server" /></td>
                </tr>
            </table>

            <asp:Repeater ID="rptDetail" runat="server">
                <HeaderTemplate>
                    <table class="items">
                        <thead>
                            <tr>
                                <th class="description">Keterangan Harga</th>
                                <th>IDR</th>
                                <th>USD</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><%# Eval("FeeName") %><span class="item-note"><%# Eval("Description") %></span></td>
                        <td class="currency"><%# Eval("AmountIDR", "{0:N2}") %></td>
                        <td class="currency"><%# Eval("AmountUSD", "{0:N2}") %></td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate></tbody></table></FooterTemplate>
            </asp:Repeater>

            <table class="summary">
                <tr>
                    <td class="summary-label">Total Harga</td>
                    <td class="summary-value">IDR
                        <asp:Label ID="lblTotalIDR" runat="server" /></td>
                    <td class="summary-value">USD
                        <asp:Label ID="lblTotalUSD" runat="server" /></td>
                </tr>
            </table>

            <div class="words">
                <div class="detail-row">
                    <div class="detail-label">Terbilang IDR</div>
                    <div>:</div>
                    &nbsp;<div class="detail-value">
                        <asp:Label ID="lblWordsIDR" runat="server" /></div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Terbilang USD</div>
                    <div>:</div>
                    &nbsp;<div class="detail-value">
                        <asp:Label ID="lblWordsUSD" runat="server" /></div>
                </div>
            </div>
            <div class="bank detail-row">
                <div class="detail-label">Bank Transfer</div>
                <div>:</div>
                &nbsp;<div class="detail-value">
                    <asp:Label ID="lblBank" runat="server" /></div>
            </div>

            <div class="approval">
                <div>Approval,</div>
                <div class="approval-space"></div>
                <div class="approval-line">Nama &amp; Tanda Tangan</div>
            </div>

            <div class="print-info">Print count:
                <asp:Label ID="lblPrintCount" runat="server" /></div>
        </asp:Panel>
    </form>
</body>
</html>
