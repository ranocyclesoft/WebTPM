Imports clsTPM
Imports System.Globalization
Imports System.Web.UI.WebControls

Public Class receipt_emkl_new
 Inherits System.Web.UI.Page

 Protected Sub Page_Load(sender As Object,e As EventArgs) Handles Me.Load
  EnsureAddAccess()
  If Not IsPostBack Then
   txtSentDate.Text=Date.Now.ToString("dd MMM yyyy",CultureInfo.InvariantCulture)
   LoadInvoices()
  End If
 End Sub

 Private Sub LoadInvoices()
  Dim service As New TrReceiptEMKL,data As New DataSet,message As String=Nothing
  If service.RetrieveEligibleInvoice(data,message) Then
   rptInvoices.DataSource=data.Tables(0)
   rptInvoices.DataBind()
   lblNoInvoice.Visible=data.Tables(0).Rows.Count=0
   btnSave.Enabled=data.Tables(0).Rows.Count>0
  Else
   ShowMessage(message)
  End If
 End Sub

 Protected Sub btnSave_Click(sender As Object,e As EventArgs) Handles btnSave.Click
  Dim sentDate,receivedDate As DateTime
  If Not DateTime.TryParseExact(txtSentDate.Text,"dd MMM yyyy",CultureInfo.InvariantCulture,DateTimeStyles.None,sentDate) Then ShowMessage("Sent date wajib diisi.") : Return
  Dim received As Nullable(Of DateTime)=Nothing
  If Not String.IsNullOrWhiteSpace(txtReceivedDate.Text) Then
   If Not DateTime.TryParseExact(txtReceivedDate.Text,"dd MMM yyyy",CultureInfo.InvariantCulture,DateTimeStyles.None,receivedDate) Then ShowMessage("Received date tidak valid.") : Return
   received=receivedDate
  End If

  Dim invoiceIds As New List(Of Int64)
  For Each item As RepeaterItem In rptInvoices.Items
   Dim checkbox=TryCast(item.FindControl("chkInvoice"),CheckBox)
   Dim hidden=TryCast(item.FindControl("hidInvoiceId"),HiddenField)
   Dim invoiceId As Int64
   If checkbox IsNot Nothing AndAlso checkbox.Checked AndAlso hidden IsNot Nothing AndAlso Int64.TryParse(hidden.Value,invoiceId) Then invoiceIds.Add(invoiceId)
  Next
  If invoiceIds.Count=0 Then ShowMessage("Pilih minimal satu invoice atau debit note.") : Return

  Dim service As New TrReceiptEMKL With {.SentDate=sentDate,.ReceivedDate=received,.ReceiverName=txtReceiverName.Text.Trim(),.Notes=txtNotes.Text.Trim(),.PICBy=Convert.ToString(Session("Username")),.PICBranch=Convert.ToInt64(Session("BranchId")),.PICPosition=Convert.ToInt64(Session("PositionId"))},message As String=Nothing
  If service.CreateMany(invoiceIds,message) Then Response.Redirect("receipt_emkl_view.aspx") Else ShowMessage(message)
 End Sub

 Private Sub ShowMessage(v As String)
  pnlMessage.Visible=True
  lblMessage.Text=Server.HtmlEncode(v)
 End Sub

 Private Sub EnsureAddAccess()
  If Convert.ToBoolean(Session("isSysAdmin")) Then Return
  Dim menu=TryCast(Session("Menu"),DataSet) : If menu Is Nothing OrElse menu.Tables.Count=0 Then Response.Redirect("~/access_denied")
  Dim rows=menu.Tables(0).Select("Link_Menu = 'receipt_emkl_view'") : If rows.Length=0 OrElse Not Convert.ToBoolean(rows(0)("isAdd_GroupAccess")) Then Response.Redirect("~/access_denied")
 End Sub
End Class
