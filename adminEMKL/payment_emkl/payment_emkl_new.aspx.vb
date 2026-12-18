Imports clsTPM
Imports System.Globalization
Public Class payment_emkl_new
 Inherits System.Web.UI.Page
 Protected Sub Page_Load(sender As Object,e As EventArgs) Handles Me.Load
  EnsureAddAccess()
  If Not IsPostBack Then txtPaymentDate.Text=Date.Now.ToString("dd MMM yyyy",CultureInfo.InvariantCulture) : LoadBanks() : LoadInvoices()
 End Sub
 Private Sub LoadBanks()
  Dim service As New MsBank,data As New DataSet,message As String=Nothing
  If service.RetrieveBank(data,message) Then
   Dim view As New DataView(data.Tables(0),"IsActive = 1","Name_Bank ASC",DataViewRowState.CurrentRows)
   ddlBank.DataSource=view : ddlBank.DataValueField="Pk_Bank" : ddlBank.DataTextField="Name_Bank" : ddlBank.DataBind()
   ddlBank.Items.Insert(0,New ListItem("-- Select Bank --","0"))
  Else
   ShowMessage(message)
  End If
 End Sub
 Private Sub LoadInvoices()
  Dim service As New TrPaymentEMKL,data As New DataSet,message As String=Nothing
  If service.RetrieveEligibleInvoice(data,message) Then rptInvoices.DataSource=data.Tables(0) : rptInvoices.DataBind() Else ShowMessage(message)
 End Sub
 Protected Sub btnSave_Click(sender As Object,e As EventArgs) Handles btnSave.Click
  Dim ids=Request.Form.GetValues("invoiceIds")
  If ids Is Nothing OrElse ids.Length=0 Then ShowMessage("Minimal satu tagihan wajib dipilih.") : LoadInvoices() : Return
  Dim payDate As DateTime
  If Not DateTime.TryParseExact(txtPaymentDate.Text,"dd MMM yyyy",CultureInfo.InvariantCulture,DateTimeStyles.None,payDate) Then ShowMessage("Payment date wajib diisi.") : LoadInvoices() : Return
  Dim idr,usd,adm As Decimal
  If Not Decimal.TryParse(txtAmountIDR.Text,NumberStyles.Any,CultureInfo.InvariantCulture,idr) OrElse Not Decimal.TryParse(txtAmountUSD.Text,NumberStyles.Any,CultureInfo.InvariantCulture,usd) OrElse Not Decimal.TryParse(txtAdminFeeIDR.Text,NumberStyles.Any,CultureInfo.InvariantCulture,adm) Then ShowMessage("Nominal pembayaran tidak valid.") : LoadInvoices() : Return
  Dim bankId As Integer
  Integer.TryParse(ddlBank.SelectedValue,bankId)
  If ddlPaymentMethod.SelectedValue="CASH" Then bankId=0
  If ddlPaymentMethod.SelectedValue<>"CASH" AndAlso bankId=0 Then ShowMessage("Bank wajib dipilih untuk Giro atau Transfer.") : LoadInvoices() : Return
  Dim service As New TrPaymentEMKL With {.PaymentNo=txtPaymentNo.Text.Trim(),.PaymentDate=payDate,.FkBank=bankId,.AmountIDR=idr,.AmountUSD=usd,.AdminFeeIDR=adm,.HasStampDuty=chkStampDuty.Checked,.PaymentMethod=ddlPaymentMethod.SelectedValue,.Notes=txtNotes.Text.Trim(),.InvoiceIds=String.Join(",",ids),.PICBy=Convert.ToString(Session("Username")),.PICBranch=Convert.ToInt64(Session("BranchId")),.PICPosition=Convert.ToInt64(Session("PositionId"))},message As String=Nothing
  If service.Create(message) Then Response.Redirect("payment_emkl_view.aspx") Else ShowMessage(message) : LoadInvoices()
 End Sub
 Private Sub ShowMessage(v As String)
  pnlMessage.Visible=True : lblMessage.Text=Server.HtmlEncode(v)
 End Sub
 Private Sub EnsureAddAccess()
  If Convert.ToBoolean(Session("isSysAdmin")) Then Return
  Dim menu=TryCast(Session("Menu"),DataSet) : If menu Is Nothing OrElse menu.Tables.Count=0 Then Response.Redirect("~/access_denied")
  Dim rows=menu.Tables(0).Select("Link_Menu = 'payment_emkl_view'") : If rows.Length=0 OrElse Not Convert.ToBoolean(rows(0)("isAdd_GroupAccess")) Then Response.Redirect("~/access_denied")
 End Sub
End Class
