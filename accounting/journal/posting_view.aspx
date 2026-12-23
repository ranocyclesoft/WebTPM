<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/SiteMasterPage.Master" CodeBehind="posting_view.aspx.vb" Inherits="WebTPM.posting_view" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- Page specific script -->
    <script>    
        $(function () {
            $('#datePickerDateFrom').datetimepicker({
                locale: 'en', format: 'DD MMM YYYY',
                icons: { time: 'far fa-clock' },
                defaultDate: new Date()
            });

            $('#datePickerDateTo').datetimepicker({
                locale: 'en', format: 'DD MMM YYYY',
                icons: { time: 'far fa-clock' },
                defaultDate: new Date()
            });

            $("#datatable").DataTable({
                "responsive": true,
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
                            columns: [0, 1, 2, 3, 4]
                        }
                    },
                    {
                        extend: 'excel',
                        text: 'excel',
                        exportOptions: {
                            modifier: {
                                page: 'all'
                            },
                            columns: [0, 1, 2, 3, 4]
                        }
                    },
                    {
                        extend: 'pdf',
                        text: 'pdf',
                        exportOptions: {
                            modifier: {
                                page: 'all',
                            },
                            columns: [0, 1, 2, 3, 4]
                        }
                    }
                ]
            }).buttons().container().appendTo('#datatable_wrapper .col-md-6:eq(0)');
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Content Wrapper. Contains page content -->
    <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <div class="content-header">
            <div class="container-fluid">
                <div class="row mb-2">
                    <div class="col-sm-6">
                        <h1 class="m-0">Journal Posting</h1>
                    </div>
                </div>
                <!-- /.row -->
            </div>
            <!-- /.container-fluid -->
        </div>
        <!-- /.content-header -->
        <!-- Main content -->
        <section class="content">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-12">
                        <div class="card table-responsive">
                            <div class="card-header">
                                <div class="row">
                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <asp:Label runat="server" AssociatedControlID="txtDateFrom" Text="Date" />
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
                                            <asp:Label runat="server" AssociatedControlID="txtDateTo" Text="Until" />
                                            <div class="input-group date" id="datePickerDateTo" data-target-input="nearest">
                                                <asp:TextBox runat="server" ID="txtDateTo" CssClass="form-control" data-target="#datePicker"></asp:TextBox>
                                                <div class="input-group-append" data-target="#datePickerDateTo" data-toggle="datetimepicker">
                                                    <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <asp:Label runat="server" AssociatedControlID="ddlForm" Text="Form" />
                                            <asp:DropDownList runat="server" ID="ddlForm" CssClass="form-control select2" AutoPostBack="true" OnSelectedIndexChanged="btnSearch_Click" />
                                        </div>
                                    </div>
                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <asp:Label runat="server" AssociatedControlID="ddlRefNo" Text="Ref. No." />
                                            <asp:DropDownList runat="server" ID="ddlRefNo" CssClass="form-control select2" />
                                        </div>
                                    </div>
                                    <div class="col-md-1" style="margin-top: 32px">
                                        <div class="form-group">
                                            <asp:Button runat="server" ID="btnSearch" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- /.card-header -->
                            <div class="card-body">
                                <div class="alert alert-danger alert-dismissible" id="pnlAlert" runat="server" visible="false">
                                    <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
                                    <h5><i class="icon fas fa-ban"></i>Alert!</h5>
                                    <asp:Label runat="server" ID="lblAlert"></asp:Label>
                                </div>
                                <div class="alert alert-warning alert-dismissible" id="pnlWarning" runat="server" visible="false">
                                    <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
                                    <h5><i class="icon fas fa-exclamation-triangle"></i>Warning!</h5>
                                    <asp:Label runat="server" ID="lblWarning"></asp:Label>
                                </div>
                                <div class="alert alert-success alert-dismissible" id="pnlSuccess" runat="server" visible="false">
                                    <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
                                    <h5><i class="icon fas fa-check"></i>success</h5>
                                    <asp:Label runat="server" ID="lblsuccess"></asp:Label>
                                </div>
                                <asp:Repeater runat="server" ID="rptData" OnItemDataBound="rptData_ItemDataBound">
                                    <HeaderTemplate>
                                        <table id="datatable" class="table table-striped table-bordered">
                                            <thead>
                                                <tr class="text-center">
                                                    <th>No</th>
                                                    <th>Form</th>
                                                    <th>Ref. No</th>
                                                    <th>Customer Code</th>
                                                    <th>Transaction Date</th>
                                                    <th>Account Code</th>
                                                    <th>Description</th>
                                                    <th>Debit</th>
                                                    <th>Credit</th>
                                                    <th>Jurnal No.</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                    </HeaderTemplate>

                                    <ItemTemplate>
                                        <tr>
                                            <td class="text-center"><%# Server.HtmlEncode(Convert.ToString(Eval("No"))) %></td>
                                            <td><%# Eval("PrePostCodeForm") %></td>
                                            <td class="text-center"><%# Eval("PrePostTransactionNo") %></td>
                                            <td class="text-center"><%# Eval("PrePostCustomerCode") %></td>
                                            <td class="text-center"><%# Eval("PrePostTransactionDate", "{0:dd MMM yyyy}") %></td>
                                            <td class="text-center"><%# Eval("PrePostCOACode") %></td>
                                            <td><asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" MaxLength="100" Text='<%# Eval("PrePostDescription") %>' ReadOnly='<%# Not MayEdit %>' /></td>
                                            <td class="text-right"><%# String.Format("{0, 0:n2}", Eval("PrePostDebet")) %></td>
                                            <td class="text-right"><%# String.Format("{0, 0:n2}", Eval("PrePostCredit")) %></td> 
                                            <td class="text-center"><%# Eval("PrePostJournalNo") %></td>
                                        </tr>
                                    </ItemTemplate>
                                    <FooterTemplate>
                                        </tbody>
                                        <tfoot><tr>
                                            <th colspan="7" class="text-right">Total</th>
                                            <td class="text-right"><asp:Literal runat="server" ID="litDebit" /></td>
                                            <td class="text-right"><asp:Literal runat="server" ID="litCredit" /></td>
                                            <td></td>
                                        </tr></tfoot>
                                    </table>
                                    </FooterTemplate>
                                </asp:Repeater>
                                <div class="modal fade" id="confirmPosting" tabindex="-1" role="dialog" aria-labelledby="confirmPostingTitle">
                                    <div class="modal-dialog" role="document"><div class="modal-content">
                                        <div class="modal-header"><h5 id="confirmPostingTitle">Post Pre Posting Data?</h5></div>
                                        <div class="modal-body">Post all rows in the current Date, Form and Ref. No. selection, across all pages.</div>
                                        <div class="modal-footer">
                                            <button type="button" class="btn btn-secondary" data-dismiss="modal">No</button>
                                            <asp:Button runat="server" ID="btnConfirmPost" Text="Yes" CssClass="btn btn-primary" OnClick="btnGenerate_Click" OnClientClick="var t = $('#datatable'); if ($.fn.dataTable.isDataTable(t)) { var d = t.DataTable(); d.search('').columns().search(''); d.page.len(-1).draw(false); }" />
                                        </div>
                                    </div></div>
                                </div>
                                <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary mt-2" OnClick="btnSave_Click" OnClientClick="if (!confirm('Update Pre Posting Data?')) return false; var t = $('#datatable'); if ($.fn.dataTable.isDataTable(t)) { var d = t.DataTable(); d.search('').columns().search(''); d.page.len(-1).draw(false); }" />
                                <button runat="server" id="btnGenerate" type="button" class="btn btn-success mt-2" data-toggle="modal" data-target="#confirmPosting" style="width:auto">Generate</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </div>
</asp:Content>
