Imports clsTPM
Imports System.Globalization
Public Class receipt_emkl_view
 Inherits System.Web.UI.Page
 Protected ReadOnly Property CanEdit As Boolean
  Get
   Return HasAccess("isEdit_GroupAccess")
  End Get
 End Property
 Protected Sub Page_Load(sender As Object,e As EventArgs) Handles Me.Load
  EnsureAccess("isView_GroupAccess")
  If Not IsPostBack Then txtDateFrom.Text=Date.Now.AddMonths(-3).ToString("dd MMM yyyy",CultureInfo.InvariantCulture) : txtDateTo.Text=Date.Now.ToString("dd MMM yyyy",CultureInfo.InvariantCulture) : btnNew.Visible=HasAccess("isAdd_GroupAccess") : BindData()
 End Sub
 Protected Sub btnSearch_Click(sender As Object,e As EventArgs) Handles btnSearch.Click
  BindData()
 End Sub
 Private Sub BindData()
  Dim fromDate,toDate As DateTime
  If Not DateTime.TryParseExact(txtDateFrom.Text,"dd MMM yyyy",CultureInfo.InvariantCulture,DateTimeStyles.None,fromDate) OrElse Not DateTime.TryParseExact(txtDateTo.Text,"dd MMM yyyy",CultureInfo.InvariantCulture,DateTimeStyles.None,toDate) Then ShowMessage("Invalid date range.") : Return
  Dim service As New TrReceiptEMKL With {.StartDate=fromDate,.FinishDate=toDate,.Search=txtSearch.Text.Trim()},data As New DataSet,message As String=Nothing
  If service.RetrieveAll(data,message) Then rptData.DataSource=data.Tables(0) : rptData.DataBind() Else ShowMessage(message)
 End Sub
 Private Sub ShowMessage(v As String)
  pnlMessage.Visible=True
  lblMessage.Text=Server.HtmlEncode(v)
 End Sub
 Private Sub EnsureAccess(c As String)
  If Not HasAccess(c) Then Response.Redirect("~/access_denied")
 End Sub
 Private Function HasAccess(c As String) As Boolean
  If Convert.ToBoolean(Session("isSysAdmin")) Then Return True
  Dim menu=TryCast(Session("Menu"),DataSet) : If menu Is Nothing OrElse menu.Tables.Count=0 Then Return False
  Dim rows=menu.Tables(0).Select("Link_Menu = 'receipt_emkl_view'") : Return rows.Length>0 AndAlso Convert.ToBoolean(rows(0)(c))
 End Function
End Class
