<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/SiteMasterPage.Master" CodeBehind="sparepartrequest_approval_detail.aspx.vb" Inherits="WebTPM.sparepartrequest_approval_detail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script type="text/javascript">

        function showMsgWarning(msg) {
            document.getElementById('pnlWarningDetail').style.display = 'block';
            document.getElementById('lblWarningDetail').innerHTML = msg;
            $('.select2').select2();
        }
        function hideMsgWarning() {
            document.getElementById('pnlWarningDetail').style.display = 'none';
            document.getElementById('lblWarningDetail').innerHTML = '';
            $('.select2').select2();
        }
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
                        <h1 class="m-0">Sparepart Request</h1>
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
                <div class="card card-default">
                    <div class="card-header">
                        <h3 class="card-title">Sparepart Request Information</h3>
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
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblSparepartRequestCode">Sparepart Request Code</label><br />
                                    <asp:Label ID="lblSparepartRequestCode" Width="400px" runat="server" Height="18px">[Auto Generate By System]</asp:Label>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblSparepartRequestDate">Sparepart Request Date</label><br />
                                    <asp:Label ID="lblSparepartRequestDate" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="chbChecker">is Checker </label>
                                    <br />
                                    <div class="icheck-primary d-inline">
                                        <input type="checkbox" id="chbChecker" disabled name="chkOverTime">
                                        <label for="chbChecker">
                                        </label>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblVehicleChecker">Vehicle Checker</label><br />
                                    <asp:Label ID="lblVehicleChecker" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblGarasi">Garage</label><br />
                                    <asp:Label ID="lblGarasi" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblVehicle">Vehicle</label><br />
                                    <asp:Label ID="lblVehicle" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblDriver">Driver</label><br />
                                    <asp:Label ID="lblDriver" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblEmployee">Mechanic</label>
                                    <br />
                                    <asp:Label ID="lblEmployee" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="Location">Location</label><br />
                                    <asp:RadioButton ID="rbWorkshop" runat="server" Text="&nbsp Workshop" value="Workshop" GroupName="Gender" disabled="true" />&nbsp&nbsp&nbsp&nbsp
                                    <asp:RadioButton ID="rbStoring" runat="server" Text="&nbsp Storing" value="Storing" GroupName="Gender" disabled="true" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblDescription">Description Pengerjaan</label><br />
                                    <asp:Label ID="lblDescription" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <!-- /.row -->
                        <div class="card-header">
                            <h3 class="card-title">Details</h3>
                        </div>
                        <div class="card-body table-responsive p-0" style="width: auto;">
                            <asp:Repeater runat="server" ID="rptData">
                                <HeaderTemplate>
                                    <table id="datatable" class="table table-striped table-bordered">
                                        <thead>
                                            <tr class="text-center">
                                                <th>No</th>
                                                <th>Item</th>
                                                <th>Qty</th>
                                                <th>Remarks</th>
                                                <th>Status</th>
                                                <th class="text-center">Action</th>
                                            </tr>
                                        </thead>

                                        <tbody>
                                </HeaderTemplate>

                                <ItemTemplate>
                                    <tr>
                                        <asp:HiddenField ID="hdnItem" runat="server" Value='<%# Eval("Fk_Item") %>' />
                                        <asp:HiddenField ID="hdnisChecker" runat="server" Value='<%# Eval("isChecker") %>' />
                                        <td class="text-center">
                                            <asp:Label ID="lblNo" Text='<%# Eval("No") %>' runat="server"></asp:Label></td>
                                        <td>
                                            <asp:Label ID="lblItemName" Width="200px" Text='<%# Eval("Name_Item") %>' runat="server" Height="18px"></asp:Label></td>
                                        <td class="text-center">
                                            <asp:Label ID="lblQty" Width="80px" Text='<%# Eval("Qty") %>' runat="server" Height="18px"></asp:Label></td>
                                        <td>
                                            <asp:Label ID="lblRemarks" Width="250px" Text='<%# Eval("Remarks") %>' runat="server" Height="18px"></asp:Label></td>
                                        <td class="text-center">
                                            <asp:Label ID="lblStatus" Width="100px" Text='<%# Eval("Status") %>' runat="server" Height="18px"></asp:Label></td>
                                        <td class="text-center">
                                            <asp:LinkButton runat="server" ID="lbEdit" CausesValidation="True" Text="Approve" CommandName="Approve" />
                                        </td>
                                    </tr>
                                </ItemTemplate>
                                <FooterTemplate>
                                    </tbody> 
                                                    </table>
                                </FooterTemplate>
                            </asp:Repeater>
                        </div>
                        <asp:Button runat="server" ID="btnApprove" Text="Approve All" CssClass="btn btn-primary" Style="margin-top: 20px;width:auto" />
                        <a href="sparepartrequest_view" class="btn btn-secondary" style="margin-top: 20px">Back</a>
                    </div>
                </div>
            </div>
        </section>
    </div>
</asp:Content>
