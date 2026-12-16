Imports clsTPM
Public Class payment_emkl_report
 Inherits System.Web.UI.Page
 Protected Sub Page_Load(sender As Object,e As EventArgs) Handles Me.Load
  EnsureAccess()
  If Not IsPostBack Then ddlMonth.SelectedValue=Date.Now.Month.ToString() : txtYear.Text=Date.Now.Year.ToString() : BindReport()
 End Sub
 Protected Sub btnSearch_Click(sender As Object,e As EventArgs) Handles btnSearch.Click
  BindReport()
 End Sub
 Private Sub BindReport()
  Dim y,m As Integer
  If Not Integer.TryParse(txtYear.Text,y) OrElse y<2000 OrElse y>2100 OrElse Not Integer.TryParse(ddlMonth.SelectedValue,m) Then ShowMessage("Month or year is invalid.") : Return
  Dim service As New TrPaymentEMKL With {.ReportYear=y,.ReportMonth=m,.ReportStatus=ddlStatus.SelectedValue},data As New DataSet,message As String=Nothing
  If Not service.RetrieveReport(data,message) Then ShowMessage(message) : Return
  Dim table=data.Tables(0),totalIDR As Decimal=0,totalUSD As Decimal=0
  pnlPaid.Visible=ddlStatus.SelectedValue="LUNAS" : pnlUnpaid.Visible=Not pnlPaid.Visible
  If pnlPaid.Visible Then
   rptPaid.DataSource=table : rptPaid.DataBind()
   For Each row As DataRow In table.Rows : totalIDR+=Convert.ToDecimal(row("AmountIDR")) : totalUSD+=Convert.ToDecimal(row("AmountUSD")) : Next
  Else
   rptUnpaid.DataSource=table : rptUnpaid.DataBind()
   For Each row As DataRow In table.Rows : totalIDR+=Convert.ToDecimal(row("OutstandingIDR")) : totalUSD+=Convert.ToDecimal(row("OutstandingUSD")) : Next
  End If
  lblTotalIDR.Text=totalIDR.ToString("N2") : lblTotalUSD.Text=totalUSD.ToString("N2") : lblRowCount.Text=table.Rows.Count.ToString()
 End Sub
 Private Sub ShowMessage(v As String)
  pnlMessage.Visible=True : lblMessage.Text=Server.HtmlEncode(v)
 End Sub
 Private Sub EnsureAccess()
  If Convert.ToBoolean(Session("isSysAdmin")) Then Return
  Dim menu=TryCast(Session("Menu"),DataSet) : If menu Is Nothing OrElse menu.Tables.Count=0 Then Response.Redirect("~/access_denied")
  Dim rows=menu.Tables(0).Select("Link_Menu = 'payment_emkl_report'") : If rows.Length=0 OrElse Not Convert.ToBoolean(rows(0)("isView_GroupAccess")) Then Response.Redirect("~/access_denied")
 End Sub
End Class
