Imports clsTPM
Imports System.Globalization

Public Class posting_view
    Inherits System.Web.UI.Page

    Private totalDebit As Decimal
    Private totalCredit As Decimal

    Protected ReadOnly Property MayEdit As Boolean
        Get
            If Object.Equals(Session("isSysAdmin"), True) Then Return True
            Dim menu = TryCast(Session("Menu"), DataSet)
            If menu Is Nothing OrElse menu.Tables.Count = 0 OrElse Not menu.Tables(0).Columns.Contains("isEdit_GroupAccess") Then Return False
            Return menu.Tables(0).Select("Link_Menu IN ('posting_view','posting_view.aspx') AND isView_GroupAccess = True AND isEdit_GroupAccess = True").Length > 0
        End Get
    End Property

    Protected Overrides Sub OnInit(e As EventArgs)
        ViewStateUserKey = Session.SessionID
        MyBase.OnInit(e)
    End Sub

    Protected Sub rptData_ItemDataBound(sender As Object, e As RepeaterItemEventArgs)
        Select Case e.Item.ItemType
            Case ListItemType.Header
                totalDebit = 0D
                totalCredit = 0D
            Case ListItemType.Item, ListItemType.AlternatingItem
                Dim row = DirectCast(e.Item.DataItem, DataRowView)
                ViewState("Posting:" & e.Item.ItemIndex) = New String() {Convert.ToString(row("No")), Convert.ToString(row("PrePostCodeForm")), Convert.ToString(row("PrePostTransactionNo")), Convert.ToString(row("PrePostCustomerCode")), Convert.ToString(row("PrePostDescription"))}
                Dim debit = DataBinder.Eval(e.Item.DataItem, "PrePostDebet")
                Dim credit = DataBinder.Eval(e.Item.DataItem, "PrePostCredit")
                If Not Convert.IsDBNull(debit) Then totalDebit += Convert.ToDecimal(debit)
                If Not Convert.IsDBNull(credit) Then totalCredit += Convert.ToDecimal(credit)
            Case ListItemType.Footer
                DirectCast(e.Item.FindControl("litDebit"), Literal).Text = totalDebit.ToString("N2")
                DirectCast(e.Item.FindControl("litCredit"), Literal).Text = totalCredit.ToString("N2")
        End Select
    End Sub

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Convert.ToBoolean(Session("isSysAdmin")) Then
            Dim menu = TryCast(Session("Menu"), DataSet)
            If menu Is Nothing OrElse menu.Tables.Count = 0 Then
                Response.Redirect("~/default")
                Return
            End If
            Dim entries = menu.Tables(0).Select("Link_Menu IN ('posting_view', 'posting_view.aspx') AND isView_GroupAccess = True")
            If entries.Length = 0 Then
                Response.Redirect("~/access_denied")
                Return
            End If
        End If
        btnSave.Visible = MayEdit
        btnGenerate.Visible = btnSave.Visible
        btnConfirmPost.Visible = btnSave.Visible
        pnlSuccess.Visible = False
        If Not IsPostBack Then
            txtDateFrom.Text = Date.Today.ToString("dd MMM yyyy", CultureInfo.InvariantCulture)
            txtDateTo.Text = txtDateFrom.Text
            GetData()
        End If
    End Sub

    Protected Sub btnSearch_Click(sender As Object, e As EventArgs)
        GetData()
    End Sub

    Private Sub GetData()
        pnlWarning.Visible = False
        rptData.DataSource = Nothing
        rptData.DataBind()
        Dim firstDay, lastDay As DateTime
        If Not DateTime.TryParseExact(txtDateFrom.Text.Trim(), "dd MMM yyyy", CultureInfo.InvariantCulture, DateTimeStyles.None, firstDay) OrElse
           Not DateTime.TryParseExact(txtDateTo.Text.Trim(), "dd MMM yyyy", CultureInfo.InvariantCulture, DateTimeStyles.None, lastDay) OrElse firstDay > lastDay Then
            pnlWarning.Visible = True
            lblWarning.Text = "Please enter a valid date range."
            Return
        End If
        Dim posting As New TrPreposting With {
            .StartDate = firstDay,
            .FinishDate = lastDay,
            .PrePostCodeForm = String.Empty,
            .PrePostTransactionNo = String.Empty
        }
        Dim data As New DataSet()
        Dim message As String = String.Empty
        If Not posting.RetrievePrePostingbyFilter(data, message) OrElse data.Tables.Count = 0 Then
            Trace.Warn("Journal Posting", message)
            pnlWarning.Visible = True
            lblWarning.Text = "Unable to retrieve journal postings."
            Return
        End If
        Dim rows = data.Tables(0).DefaultView
        BindChoices(ddlForm, rows, "PrePostCodeForm")
        If ddlForm.SelectedValue <> "" Then rows.RowFilter = "PrePostCodeForm = '" & ddlForm.SelectedValue.Replace("'", "''") & "'"
        BindChoices(ddlRefNo, rows, "PrePostTransactionNo")
        If ddlRefNo.SelectedValue <> "" Then
            Dim prefix = If(rows.RowFilter.Length = 0, "", rows.RowFilter & " AND ")
            rows.RowFilter = prefix & "PrePostTransactionNo = '" & ddlRefNo.SelectedValue.Replace("'", "''") & "'"
        End If
        rptData.DataSource = rows
        rptData.DataBind()
    End Sub

    Protected Sub btnSave_Click(sender As Object, e As EventArgs)
        pnlWarning.Visible = True
        If Not MayEdit Then
            lblWarning.Text = "Update not permitted."
            Return
        End If
        Dim changes As New List(Of TrPreposting)()
        For Each item As RepeaterItem In rptData.Items
            Dim editor = DirectCast(item.FindControl("txtDescription"), TextBox)
            Dim original = TryCast(ViewState("Posting:" & item.ItemIndex), String())
            Dim dbIndex As Long
            If original Is Nothing OrElse Not Long.TryParse(original(0), dbIndex) OrElse Request.Form(editor.UniqueID) Is Nothing Then
                lblWarning.Text = "Incomplete posting data. Search again before saving."
                Return
            End If
            If Not String.Equals(original(4), editor.Text, StringComparison.Ordinal) Then
                changes.Add(New TrPreposting With {.decIndex = dbIndex, .PrePostCodeForm = original(1), .PrePostTransactionNo = original(2), .PrePostCustomerCode = original(3), .PrePostDescription = editor.Text})
            End If
        Next
        If changes.Count = 0 Then
            lblWarning.Text = "No changes to save."
            Return
        End If
        Dim message As String = Nothing
        If Not TrPreposting.UpdatePrePosting(changes, Convert.ToString(Session("Username")), message) Then
            Trace.Warn("Journal Posting", message)
            lblWarning.Text = "Unable to update pre-posting data."
            Return
        End If
        GetData()
        pnlSuccess.Visible = True
        lblsuccess.Text = "Pre-posting data updated."
    End Sub

    Protected Sub btnGenerate_Click(sender As Object, e As EventArgs)
        pnlWarning.Visible = True
        Dim inputBy = Convert.ToString(Session("Username"))
        If Not MayEdit OrElse String.IsNullOrWhiteSpace(inputBy) Then
            lblWarning.Text = "Posting not permitted."
            Return
        End If
        Dim pending As New List(Of TrPreposting)()
        For Each item As RepeaterItem In rptData.Items
            Dim original = TryCast(ViewState("Posting:" & item.ItemIndex), String())
            Dim editor = DirectCast(item.FindControl("txtDescription"), TextBox)
            If original Is Nothing OrElse Request.Form(editor.UniqueID) Is Nothing Then
                lblWarning.Text = "Incomplete posting data. Search again before posting."
                Return
            End If
            If Not String.Equals(original(4), editor.Text, StringComparison.Ordinal) Then
                lblWarning.Text = "Save the edited descriptions before generating."
                Return
            End If
            pending.Add(New TrPreposting With {.PrePostCodeForm = original(1), .PrePostTransactionNo = original(2), .PrePostCustomerCode = original(3), .PrePostDescription = original(4)})
        Next
        If pending.Count = 0 Then
            lblWarning.Text = "No rows to post."
            Return
        End If
        Dim completed As Integer = 0
        For Each posting In pending
            Dim message As String = Nothing
            If Not posting.PostPrePosting(inputBy, message) Then
                Trace.Warn("Journal Posting", message)
                lblWarning.Text = "Posting stopped at Ref. No. " & Server.HtmlEncode(posting.PrePostTransactionNo) & ". Rows processed before the error: " & completed.ToString() & "."
                Return
            End If
            completed += 1
        Next
        GetData()
        pnlSuccess.Visible = True
        lblsuccess.Text = "Posting completed. Rows processed: " & completed.ToString() & "."
    End Sub

    Private Shared Sub BindChoices(list As DropDownList, rows As DataView, columnName As String)
        Dim selected = list.SelectedValue
        Dim choices As New SortedSet(Of String)(StringComparer.Ordinal)
        For Each row As DataRowView In rows
            Dim value = Convert.ToString(row(columnName))
            If value <> "" Then choices.Add(value)
        Next
        list.Items.Clear()
        list.Items.Add(New ListItem("All", ""))
        For Each value In choices
            list.Items.Add(New ListItem(value, value))
        Next
        If choices.Contains(selected) Then list.SelectedValue = selected
    End Sub
End Class