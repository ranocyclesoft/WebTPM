<%@ Page Title="COA for Transaction" Language="vb" AutoEventWireup="false" CodeBehind="COATransaction.aspx.vb" Inherits="WebTPM.COATransaction" MasterPageFile="~/SiteMasterPage.Master" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <script>
        function confirmCOASave() {
            if (!window.confirm('Updating COATransaction Parameter ?')) return false;
            // Restore every row to the form before the Web Forms postback.
            $('#datatable').DataTable().destroy();
            return true;
        }
        $(function () {
            var exportOptions = {
                columns: [0, 1, 2, 3],
                modifier: { page: 'all' },
                format: {
                    body: function (data, row, column, node) {
                        var input = node.querySelector('input.coa-code');
                        return input ? input.value : node.textContent.trim();
                    }
                }
            };
            var table = $('#datatable').DataTable({
                responsive: true, lengthChange: true, autoWidth: false,
                buttons: ['copy', 'excel', 'pdf'].map(function (name) {
                    return { extend: name, exportOptions: exportOptions };
                })
            });
            table.buttons().container().appendTo('#datatable_wrapper .col-md-6:eq(0)');
            $('#btnCancel').on('click', function () {
                $(table.rows().nodes()).find('input.coa-code').each(function () {
                    this.value = this.defaultValue;
                });
            });

            $('[data-mask]').inputmask();
        });
    </script>
</asp:Content>
<asp:Content ID="MainContent" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="content-wrapper">
        <div class="content-header">
            <div class="container-fluid">
                <h1 class="m-0">COA for Transaction</h1>
            </div>
        </div>
        <section class="content">
            <div class="container-fluid">
                <div class="card">
                    <div class="card-body">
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
                        <div class="form-group col-md-4">
                            <asp:Label runat="server" AssociatedControlID="ddlModule" Text="Module" />
                            <asp:DropDownList runat="server" ID="ddlModule" CssClass="form-control select2" Style="width: 100%;" AutoPostBack="true">
                                <asp:ListItem Value="">Select All</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="table-responsive">
                            <table id="datatable" class="table table-striped table-bordered">
                                <thead>
                                    <tr>
                                        <th>Transaction</th>
                                        <th>Type</th>
                                        <th>Description</th>
                                        <th>COA Code</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptData" runat="server">
                                        <ItemTemplate>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="rowForm" runat="server" Visible="false" Text='<%# Eval("Form") %>' /><asp:Label ID="rowTransaction" runat="server" Visible="false" Text='<%# Eval("COATransaction") %>' /><%#: Eval("COATransaction") %></td>
                                                <td class="text-center"><%# Eval("Type") %></td>
                                                <td>
                                                    <asp:TextBox ID="txtDescription" MaxLength="200" runat="server" CssClass="form-control coa-code" Text='<%# Eval("Description") %>' /></td>
                                                <td>
                                                    <asp:TextBox ID="txtCOACode" MaxLength="50" runat="server" CssClass="form-control coa-code" data-inputmask="'mask': ['999-999']" data-mask Text='<%# Eval("COACode") %>' /></td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>
                        <div class="mt-3">
                            <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary" OnClientClick="if (!confirmCOASave()) return false;" />
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </div>
</asp:Content>
