Imports clsTPM
Imports System.IO
Public Class sparepartrequest_approval_view
    Inherits System.Web.UI.Page
    Dim strErrorMessage As String
    Dim EventLabel As String
    Dim EventValue As Int64
    Dim cTrsparepartrequest As New TrSparepartRequest

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Try
            If Not CType(Session("isSysAdmin"), Boolean) Then
                If Not Session("Menu") Is Nothing Then
                    Dim dsData As DataSet = Session("Menu")
                    For Each Row In dsData.Tables(0).Select("Link_Menu = '" & Path.GetFileName(Request.PhysicalPath).Split("_")(0) & "_view.aspx'")
                        If Not Row.Item("isView_GroupAccess") Then
                            Response.Redirect("~/access_denied")
                        End If
                    Next
                Else
                    Response.Redirect("~/default")
                End If
            End If

            pnlSuccess.Visible = False
            pnlWarning.Visible = False
            pnlAlert.Visible = False
            If Not String.IsNullOrEmpty(Session("SuccessInfo")) Then
                pnlSuccess.Visible = True
                lblsuccess.Text = Session("SuccessInfo").ToString()
                Session("SuccessInfo") = ""
            End If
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
                Dim cAuditTrail As New SysAuditTrail
                cAuditTrail.PICBy = Session("Username")
                cAuditTrail.PICDate = Date.Now
                cAuditTrail.Page = Path.GetFileName(Request.PhysicalPath)
                cAuditTrail.Description = "Accessing Page " & Path.GetFileName(Request.PhysicalPath)
                If Not cAuditTrail.CreateAccessTrail(strErrorMessage) Then
                    pnlWarning.Visible = True
                    lblWarning.Text = strErrorMessage
                End If

                Dim dsData As New DataSet
                cTrsparepartrequest.StartDate = IIf(String.IsNullOrWhiteSpace(Session("FromDate")), Now.AddDays(-7), Session("FromDate"))
                cTrsparepartrequest.FinishDate = IIf(String.IsNullOrWhiteSpace(Session("ToDate")), Now, Session("ToDate"))
                If cTrsparepartrequest.RetrieveSparepartRequest(dsData, strErrorMessage) Then
                    Dim dvData As DataView = dsData.Tables(0).DefaultView
                    If Not Session("ID") Is Nothing Then
                        If Not String.IsNullOrWhiteSpace(Session("ID").ToString()) Then
                            dvData.RowFilter = "Pk_SparepartRequest = " + Session("ID").ToString() + ""
                        End If
                    End If
                    rptData.DataSource = dvData
                    rptData.DataBind()
                Else
                    pnlWarning.Visible = True
                    lblWarning.Text = strErrorMessage
                End If
                Session("ID") = ""
            End If
        Catch ex As Exception
            pnlAlert.Visible = True
            lblAlert.Text = ex.Message
        End Try
    End Sub
    Private Sub GetData()
        Try
            Dim dsData As New DataSet
            cTrsparepartrequest.StartDate = txtDateFrom.Text
            cTrsparepartrequest.FinishDate = txtDateTo.Text
            If cTrsparepartrequest.RetrieveSparepartRequest(dsData, strErrorMessage) Then
                Dim dvData As DataView = dsData.Tables(0).DefaultView
                dvData.RowFilter = "Status = 'On Process'"
                rptData.DataSource = dvData
                rptData.DataBind()
            Else
                pnlWarning.Visible = True
                lblWarning.Text = strErrorMessage
            End If
        Catch ex As Exception
            pnlAlert.Visible = True
            lblAlert.Text = ex.Message
        End Try
    End Sub
    Protected Sub btnSearch_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnSearch.Click
        Try
            GetData()
            Session("FromDate") = txtDateFrom.Text
            Session("ToDate") = txtDateTo.Text
            Session("ID") = ""
        Catch ex As Exception
            pnlAlert.Visible = True
            lblAlert.Text = ex.Message
        End Try
    End Sub
    Protected Sub rptData_ItemCommand(ByVal sender As Object, ByVal e As RepeaterCommandEventArgs) Handles rptData.ItemCommand
        'object source, RepeaterCommandEventArgs e
        If e.CommandName = "EditSparepartRequest" Then
            Dim commandArgs As String() = e.CommandArgument.ToString().Split(New Char() {","})
            Dim ID As String = Secure.Encrypt(commandArgs(0))
            Session("ID") = commandArgs(0)
            'navigate to edit page with secure query string.
            Response.Redirect("sparepartrequest_approval_detail.aspx?id=" + ID)
        End If
    End Sub
    Protected Sub rptData_ItemDataBound(ByVal sender As Object, ByVal e As RepeaterItemEventArgs) Handles rptData.ItemDataBound
        If (e.Item.ItemType = ListItemType.Item Or e.Item.ItemType = ListItemType.AlternatingItem) Then
            'find the edit button And detect the type.
            Dim btn As LinkButton = e.Item.FindControl("btnEdit")

            If Not String.IsNullOrEmpty(btn.CommandArgument) Then
                Dim lngID As Int32 = 0
                lngID = CInt(btn.CommandArgument)

                If lngID = 0 Then
                    btn.Visible = False
                End If
            End If
        End If
    End Sub

End Class