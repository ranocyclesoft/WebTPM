Imports clsTPM
Imports System.IO
Imports System.Globalization

Public Class invoice_emkl_view
    Inherits System.Web.UI.Page
    Private errorMessage As String

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        EnsureViewAccess()
        If Not IsPostBack Then
            txtDateFrom.Text = Date.Now.AddMonths(-3).ToString("dd MMM yyyy", CultureInfo.InvariantCulture)
            txtDateTo.Text = Date.Now.ToString("dd MMM yyyy", CultureInfo.InvariantCulture)
            BindStatuses()
            BindData()
        End If
    End Sub

    Private Sub BindStatuses()
        Dim service As New TrInvoiceEMKL
        Dim data As New DataSet
        If service.RetrieveStatuses(data, errorMessage) Then
            ddlStatus.DataSource = data.Tables(0)
            ddlStatus.DataValueField = "Status"
            ddlStatus.DataTextField = "Status"
            ddlStatus.DataBind()
            ddlStatus.Items.Insert(0, New ListItem("-- All Status --", String.Empty))
        Else
            ShowMessage(errorMessage)
        End If
    End Sub

    Private Sub EnsureViewAccess()
        If Convert.ToBoolean(Session("isSysAdmin")) Then Return
        Dim menu = TryCast(Session("Menu"), DataSet)
        If menu Is Nothing OrElse menu.Tables.Count = 0 Then Response.Redirect("~/access_denied")
        Dim rows = menu.Tables(0).Select("Link_Menu = 'invoice_emkl_view'")
        If rows.Length = 0 OrElse Not Convert.ToBoolean(rows(0)("isView_GroupAccess")) Then Response.Redirect("~/access_denied")
    End Sub

    Private Sub BindData()
        pnlMessage.Visible = False
        Dim startDate As DateTime
        Dim finishDate As DateTime
        If Not DateTime.TryParseExact(txtDateFrom.Text, "dd MMM yyyy", CultureInfo.InvariantCulture, DateTimeStyles.None, startDate) OrElse
           Not DateTime.TryParseExact(txtDateTo.Text, "dd MMM yyyy", CultureInfo.InvariantCulture, DateTimeStyles.None, finishDate) Then
            ShowMessage("Tanggal awal dan akhir wajib diisi dengan format yang valid.")
            Return
        End If
        If startDate > finishDate Then
            ShowMessage("Tanggal awal tidak boleh melebihi tanggal akhir.")
            Return
        End If
        Dim service As New TrInvoiceEMKL With {.StartDate = startDate, .FinishDate = finishDate, .Search = txtSearch.Text.Trim(), .Status = ddlStatus.SelectedValue}
        Dim data As New DataSet
        If service.RetrieveAll(data, errorMessage) Then
            rptData.DataSource = data.Tables(0)
            rptData.DataBind()
        Else
            ShowMessage(errorMessage)
        End If
    End Sub

    Protected Sub btnSearch_Click(sender As Object, e As EventArgs) Handles btnSearch.Click
        BindData()
    End Sub

    Protected Sub rptData_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles rptData.ItemCommand
        If e.CommandName <> "Generate" Then Return
        If Not CanAdd() Then Response.Redirect("~/access_denied")
        Dim values = e.CommandArgument.ToString().Split("|"c)
        Dim service As New TrInvoiceEMKL With {
            .FkOrderEMKL = Convert.ToInt64(values(0)), .InvoiceType = values(1), .InvoiceDate = Date.Now,
            .PICBy = Convert.ToString(Session("Username")), .PICBranch = Convert.ToInt64(Session("BranchId")),
            .PICPosition = Convert.ToInt64(Session("PositionId"))}
        Dim result As Int64
        If service.Generate(result, errorMessage) Then
            Response.Redirect("invoice_emkl_print.aspx?id=" & Secure.Encrypt(result.ToString()))
        Else
            ShowMessage(errorMessage)
            BindData()
        End If
    End Sub

    Public Function HasInvoice(value As Object) As Boolean
        Return value IsNot DBNull.Value AndAlso Convert.ToInt64(value) > 0
    End Function
    Public Function HasFee(value As Object) As Boolean
        Return value IsNot DBNull.Value AndAlso Convert.ToInt32(value) > 0
    End Function
    Public Function CanAdd() As Boolean
        Return HasAccess("isAdd_GroupAccess")
    End Function
    Public Function CanPrint() As Boolean
        Return HasAccess("isPrint_GroupAccess")
    End Function
    Private Function HasAccess(columnName As String) As Boolean
        If Convert.ToBoolean(Session("isSysAdmin")) Then Return True
        Dim menu = TryCast(Session("Menu"), DataSet)
        If menu Is Nothing OrElse menu.Tables.Count = 0 Then Return False
        Dim rows = menu.Tables(0).Select("Link_Menu = 'invoice_emkl_view'")
        Return rows.Length > 0 AndAlso Convert.ToBoolean(rows(0)(columnName))
    End Function
    Public Function PrintUrl(value As Object) As String
        If Not HasInvoice(value) Then Return String.Empty
        Return "invoice_emkl_print.aspx?id=" & Server.UrlEncode(Secure.Encrypt(value.ToString()))
    End Function
    Public Function PrintedClass(value As Object) As String
        If value IsNot DBNull.Value AndAlso Convert.ToInt32(value) > 0 Then Return "table-success"
        Return String.Empty
    End Function
    Private Sub ShowMessage(message As String)
        pnlMessage.Visible = True
        lblMessage.Text = Server.HtmlEncode(message)
    End Sub
End Class
