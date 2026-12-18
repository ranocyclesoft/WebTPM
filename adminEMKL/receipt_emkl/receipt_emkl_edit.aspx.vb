Imports clsTPM
Imports System.Globalization

Public Class receipt_emkl_edit
 Inherits System.Web.UI.Page
 Private Property ReceiptId As Int64
  Get
   Return If(ViewState("ReceiptId") Is Nothing, 0, Convert.ToInt64(ViewState("ReceiptId")))
  End Get
  Set(value As Int64)
   ViewState("ReceiptId")=value
  End Set
 End Property

 Protected Sub Page_Load(sender As Object,e As EventArgs) Handles Me.Load
  EnsureEditAccess()
  If Not IsPostBack Then
   Dim id As Int64
   If Not Int64.TryParse(Request.QueryString("id"),id) OrElse id<=0 Then Response.Redirect("receipt_emkl_view.aspx") : Return
   ReceiptId=id
   LoadData()
  End If
 End Sub

 Private Sub LoadData()
  Dim service As New TrReceiptEMKL With {.PkReceiptEMKL=ReceiptId},data As New DataSet,message As String=Nothing
  If Not service.RetrieveByPk(data,message) Then ShowMessage(message) : btnSave.Enabled=False : Return
  If data.Tables.Count=0 OrElse data.Tables(0).Rows.Count=0 Then ShowMessage("Tanda terima tidak ditemukan atau sudah tidak aktif.") : btnSave.Enabled=False : Return
  Dim row=data.Tables(0).Rows(0)
  txtInvoiceNo.Text=Convert.ToString(row("InvoiceNo"))
  txtCustomer.Text=Convert.ToString(row("CustomerName"))
  txtSentDate.Text=Convert.ToDateTime(row("SentDate")).ToString("dd MMM yyyy",CultureInfo.InvariantCulture)
  txtReceivedDate.Text=If(Convert.IsDBNull(row("ReceivedDate")),String.Empty,Convert.ToDateTime(row("ReceivedDate")).ToString("dd MMM yyyy",CultureInfo.InvariantCulture))
  txtReceiverName.Text=Convert.ToString(row("ReceiverName"))
  txtNotes.Text=Convert.ToString(row("Notes"))
 End Sub

 Protected Sub btnSave_Click(sender As Object,e As EventArgs) Handles btnSave.Click
  Dim sentDate,receivedDate As DateTime
  If Not DateTime.TryParseExact(txtSentDate.Text,"dd MMM yyyy",CultureInfo.InvariantCulture,DateTimeStyles.None,sentDate) Then ShowMessage("Sent date wajib diisi.") : Return
  Dim received As Nullable(Of DateTime)=Nothing
  If Not String.IsNullOrWhiteSpace(txtReceivedDate.Text) Then
   If Not DateTime.TryParseExact(txtReceivedDate.Text,"dd MMM yyyy",CultureInfo.InvariantCulture,DateTimeStyles.None,receivedDate) Then ShowMessage("Received date tidak valid.") : Return
   received=receivedDate
  End If
  Dim service As New TrReceiptEMKL With {.PkReceiptEMKL=ReceiptId,.SentDate=sentDate,.ReceivedDate=received,.ReceiverName=txtReceiverName.Text.Trim(),.Notes=txtNotes.Text.Trim(),.PICBy=Convert.ToString(Session("Username"))},message As String=Nothing
  If service.Update(message) Then Response.Redirect("receipt_emkl_view.aspx") Else ShowMessage(message)
 End Sub

 Private Sub ShowMessage(value As String)
  pnlMessage.Visible=True : lblMessage.Text=Server.HtmlEncode(value)
 End Sub

 Private Sub EnsureEditAccess()
  If Convert.ToBoolean(Session("isSysAdmin")) Then Return
  Dim menu=TryCast(Session("Menu"),DataSet) : If menu Is Nothing OrElse menu.Tables.Count=0 Then Response.Redirect("~/access_denied") : Return
  Dim rows=menu.Tables(0).Select("Link_Menu = 'receipt_emkl_view'") : If rows.Length=0 OrElse Not Convert.ToBoolean(rows(0)("isEdit_GroupAccess")) Then Response.Redirect("~/access_denied")
 End Sub
End Class
