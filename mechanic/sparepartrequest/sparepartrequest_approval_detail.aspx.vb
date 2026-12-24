Imports clsTPM
Imports System.IO
Public Class sparepartrequest_approval_detail
    Inherits System.Web.UI.Page
    Dim strErrorMessage As String
    Dim cSparepartRequest As New TrSparepartRequest
    Dim isEdit As Boolean
    Dim idDecrypted As String
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Try
            If Not CType(Session("isSysAdmin"), Boolean) Then
                If Not Session("Menu") Is Nothing Then
                    Dim dsData As DataSet = Session("Menu")
                    For Each Row In dsData.Tables(0).Select("Link_Menu = '" & Path.GetFileName(Request.PhysicalPath).Split("_")(0) & "_view.aspx'")
                        If Not Row.Item("isAdd_GroupAccess") Then
                            Response.Redirect("~/access_denied")
                        End If
                    Next
                Else
                    Response.Redirect("~/default")
                End If
            End If

            pnlWarning.Visible = False
            pnlAlert.Visible = False
            If Not String.IsNullOrEmpty(Session("WarningInfo")) Then
                pnlWarning.Visible = True
                lblWarning.Text = Session("WarningInfo").ToString()

                Session("WarningInfo") = ""
            End If
            If Not String.IsNullOrEmpty(Session("AlertInfo")) Then
                pnlAlert.Visible = True
                lblAlert.Text = Session("AlertInfo").ToString()

                Session("AlertInfo") = ""
            End If
            If Not Page.IsPostBack Then
                Dim id As String = HttpContext.Current.Server.UrlDecode(HttpContext.Current.Request.QueryString("id"))
                idDecrypted = Secure.Decrypt(Replace(id, " ", "+"))
                cSparepartRequest.Pk = CInt(idDecrypted)
                If cSparepartRequest.RetrieveSparepartRequest(strErrorMessage) Then
                    lblSparepartRequestCode.Text = cSparepartRequest.Code
                    lblSparepartRequestDate.Text = cSparepartRequest.DateSparepartRequest.ToString("dd MMMM yyyy")
                    Dim cMsEmployee As New MsEmployee
                    cMsEmployee.Pk = cSparepartRequest.FkEmployee
                    If cMsEmployee.RetrieveEmployeePK(strErrorMessage) Then
                        'mechanic
                        lblEmployee.Text = cMsEmployee.NameEmployee
                    End If

                    Dim cMsDriver As New MsDriver
                    cMsDriver.Pk = cSparepartRequest.FkDriver
                    If cMsDriver.RetrieveDriver(strErrorMessage) Then
                        cMsEmployee.Pk = cMsDriver.FkEmployee
                        If cMsEmployee.RetrieveEmployeePK(strErrorMessage) Then
                            lblDriver.Text = cMsEmployee.NameEmployee
                        End If
                    End If

                    lblDescription.Text = cSparepartRequest.Description
                    Dim cMsVehicle As New MsVehicle
                    cMsVehicle.Pk = cSparepartRequest.FkVehicle
                    If cMsVehicle.RetrieveVehicle(strErrorMessage) Then
                        lblVehicle.Text = cMsVehicle.Code
                    End If

                    If cSparepartRequest.FkVehicleChecker > 0 Then
                        Dim ctrVehicleChecker As New TrVehicleChecker
                        ctrVehicleChecker.Pk = cSparepartRequest.FkVehicleChecker
                        If ctrVehicleChecker.RetrieveVehicleChecker(strErrorMessage) Then
                            lblVehicleChecker.Text = ctrVehicleChecker.Code
                        End If
                    End If
                    If CInt(cSparepartRequest.FkVehicleChecker) > 0 Then
                        lblVehicle.Enabled = False
                    Else
                        lblVehicle.Enabled = True
                    End If

                    cMsVehicle.Pk = CInt(cSparepartRequest.FkVehicle)
                    If cMsVehicle.RetrieveVehicle(strErrorMessage) Then
                        lblGarasi.Text = cMsVehicle.Garage
                    Else
                        pnlWarning.Visible = True
                        lblWarning.Text = strErrorMessage
                    End If

                    If cSparepartRequest.Location = "Workshop" Then
                        rbWorkshop.Checked = True
                    ElseIf cSparepartRequest.Location = "Storing" Then
                        rbStoring.Checked = True
                    End If

                    ScriptManager.RegisterStartupScript(Me, Me.GetType(), "combo", "retrieveChecker();", True)
                    Dim dsDataDetail As New DataSet
                    If cSparepartRequest.RetrieveSparepartRequestDetail(dsDataDetail, strErrorMessage) Then
                        ViewState("Detail_Edit.dtDetail") = ""
                        Dim dtDetail As DataTable = dsDataDetail.Tables(0)
                        If dtDetail.Rows.Count > 0 Then
                            rptData.DataSource = dtDetail
                            rptData.DataBind()
                            ViewState("Detail_Edit.dtDetail") = dtDetail
                        End If
                    End If
                End If

                Dim cAuditTrail As New SysAuditTrail
                cAuditTrail.PICBy = Session("Username")
                cAuditTrail.PICDate = Date.Now
                cAuditTrail.Page = Path.GetFileName(Request.PhysicalPath)
                cAuditTrail.Description = "Accessing Page " & Path.GetFileName(Request.PhysicalPath)
                If Not cAuditTrail.CreateAccessTrail(strErrorMessage) Then
                    pnlWarning.Visible = True
                    lblWarning.Text = strErrorMessage
                End If
            End If
        Catch ex As Exception
            pnlAlert.Visible = True
            lblAlert.Text = ex.Message
        End Try
    End Sub

    Protected Sub rptData_ItemCommand(ByVal sender As Object, ByVal e As RepeaterCommandEventArgs) Handles rptData.ItemCommand
        If e.CommandName <> "Approve" Then Return
        Dim hdnItem = TryCast(e.Item.FindControl("hdnItem"), HiddenField)
        Dim detail = TryCast(ViewState("Detail_Edit.dtDetail"), DataTable)
        Dim itemId As Long
        If hdnItem Is Nothing OrElse Not Long.TryParse(hdnItem.Value, itemId) OrElse itemId <= 0 OrElse
            detail Is Nothing OrElse e.Item.ItemIndex < 0 OrElse e.Item.ItemIndex >= detail.Rows.Count OrElse
            detail.Rows(e.Item.ItemIndex)("Fk_Item").ToString() <> itemId.ToString() Then
            pnlWarning.Visible = True
            lblWarning.Text = "Invalid sparepart request item."
            Return
        End If
        ApproveRequest(itemId)
    End Sub

    Protected Sub btnApprove_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnApprove.Click
        ApproveRequest(Nothing)
    End Sub

    Private Sub ApproveRequest(itemId As Nullable(Of Long))
        Try
            Dim id As String = HttpContext.Current.Server.UrlDecode(Request.QueryString("id"))
            idDecrypted = Secure.Decrypt(Replace(id, " ", "+"))
            Dim approval As New TrSparepartRequest
            approval.Pk = CInt(idDecrypted)
            approval.PICBy = Session("Username")
            approval.PICBranch = Session("BranchId")
            approval.PICPosition = Session("PositionId")
            If itemId.HasValue Then approval.FkItem = itemId.Value
            If Not approval.SparepartRequestApproval(strErrorMessage) Then
                pnlWarning.Visible = True
                lblWarning.Text = Server.HtmlEncode(strErrorMessage)
                Return
            Else
                Session("SuccessInfo") = "Succesfully Approved " + lblSparepartRequestCode.Text + " to database."
                Response.Redirect("sparepartrequest_approval_view")
            End If
            Response.Redirect(Request.RawUrl, False)
            Context.ApplicationInstance.CompleteRequest()
        Catch ex As Exception
            pnlAlert.Visible = True
            lblAlert.Text = Server.HtmlEncode(ex.Message)
        End Try
    End Sub
End Class