Imports clsTPM

Public Class invoice_emkl_print
    Inherits System.Web.UI.Page
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If IsPostBack Then Return
        EnsurePrintAccess()
        Try
            Dim encrypted = Server.UrlDecode(Request.QueryString("id"))
            Dim id = Convert.ToInt64(Secure.Decrypt(encrypted.Replace(" ", "+")))
            Dim service As New TrInvoiceEMKL With {.Pk = id, .PICBy = Convert.ToString(Session("Username"))}
            Dim message As String = Nothing
            If Not service.RecordPrint(message) Then Throw New ApplicationException(message)
            Dim data As New DataSet
            If Not service.RetrieveByPk(data, message) OrElse data.Tables(0).Rows.Count = 0 Then Throw New ApplicationException(If(message, "Invoice not found."))
            Dim row = data.Tables(0).Rows(0)
            lblTitle.Text = TitleFor(Convert.ToString(row("InvoiceType")))
            lblInvoiceNo.Text = Convert.ToString(row("InvoiceNo"))
            lblDate.Text = Convert.ToDateTime(row("InvoiceDate")).ToString("dd MMMM yyyy")
            lblCustomer.Text = Convert.ToString(row("CustomerName"))
            lblBL.Text = Convert.ToString(row("BLNo")) : lblAJU.Text = Convert.ToString(row("AJUNo"))
            lblParty.Text = Convert.ToString(row("Party")) : lblShip.Text = Convert.ToString(row("ShipName"))
            lblShipper.Text = Convert.ToString(row("ShipperName")) : lblGoods.Text = Convert.ToString(row("GoodsName"))
            lblDestination.Text = Convert.ToString(row("Destination"))
            Dim idr = Convert.ToDecimal(row("TotalIDR")), usd = Convert.ToDecimal(row("TotalUSD"))
            lblTotalIDR.Text = idr.ToString("N2") : lblTotalUSD.Text = usd.ToString("N2")
            lblWordsIDR.Text = NumberWords(Math.Truncate(idr)) & " rupiah"
            lblWordsUSD.Text = NumberWords(Math.Truncate(usd)) & " US dollar"
            lblBank.Text = Convert.ToString(row("BankName")) & " " & Convert.ToString(row("BankAccount"))
            lblPrintCount.Text = Convert.ToString(row("PrintCount"))
            rptDetail.DataSource = data.Tables(1) : rptDetail.DataBind()
        Catch ex As Exception
            pnlInvoice.Visible = False : pnlError.Visible = True : lblError.Text = Server.HtmlEncode(ex.Message)
        End Try
    End Sub

    Private Sub EnsurePrintAccess()
        If Convert.ToBoolean(Session("isSysAdmin")) Then Return
        Dim menu = TryCast(Session("Menu"), DataSet)
        If menu Is Nothing OrElse menu.Tables.Count = 0 Then Response.Redirect("~/access_denied")
        Dim rows = menu.Tables(0).Select("Link_Menu = 'invoice_emkl_view'")
        If rows.Length = 0 OrElse Not Convert.ToBoolean(rows(0)("isPrint_GroupAccess")) Then Response.Redirect("~/access_denied")
    End Sub

    Private Function TitleFor(value As String) As String
        Select Case value
            Case "JASA" : Return "INVOICE EMKL / JASA"
            Case "TRUCKING" : Return "INVOICE TRUCKING"
            Case "REIMBURSE" : Return "DEBIT NOTE / REIMBURSE"
            Case Else : Return "DEBIT NOTE CASE EMKL"
        End Select
    End Function

    Private Function NumberWords(value As Decimal) As String
        If value = 0 Then Return "nol"
        If value < 0 Then Return "minus " & NumberWords(-value)
        Dim n = Convert.ToInt64(value)
        If n < 12 Then Return {"", "satu", "dua", "tiga", "empat", "lima", "enam", "tujuh", "delapan", "sembilan", "sepuluh", "sebelas"}(CInt(n))
        If n < 20 Then Return NumberWords(n - 10) & " belas"
        If n < 100 Then Return NumberWords(Math.Floor(n / 10D)) & " puluh" & Suffix(n Mod 10)
        If n < 200 Then Return "seratus" & Suffix(n - 100)
        If n < 1000 Then Return NumberWords(Math.Floor(n / 100D)) & " ratus" & Suffix(n Mod 100)
        If n < 2000 Then Return "seribu" & Suffix(n - 1000)
        If n < 1000000 Then Return NumberWords(Math.Floor(n / 1000D)) & " ribu" & Suffix(n Mod 1000)
        If n < 1000000000 Then Return NumberWords(Math.Floor(n / 1000000D)) & " juta" & Suffix(n Mod 1000000)
        If n < 1000000000000 Then Return NumberWords(Math.Floor(n / 1000000000D)) & " miliar" & Suffix(n Mod 1000000000)
        Return NumberWords(Math.Floor(n / 1000000000000D)) & " triliun" & Suffix(n Mod 1000000000000)
    End Function
    Private Function Suffix(value As Decimal) As String
        If value = 0 Then Return String.Empty
        Return " " & NumberWords(value)
    End Function
End Class
