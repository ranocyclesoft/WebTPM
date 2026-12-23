Imports System.Data.SqlClient
Imports clsTPM
Imports Page = System.Web.UI.Page

Public Class SiteMasterPage
    Inherits System.Web.UI.MasterPage
    Private c As New Commonly
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Try
            'Dim Cont As Page = HttpContext.Current.CurrentHandler
            'Dim DeniedMenu As New List(Of String) From {
            '    "~/default.aspx",
            '    "~/AccesDenied.aspx",
            '    "~/ChangeForgotPassword.aspx",
            '    "~/NotifyForgetPassword.aspx",
            '    "~/No_Authorization.aspx"
            '}
            'If (DeniedMenu.Contains(Cont.AppRelativeVirtualPath, StringComparer.InvariantCultureIgnoreCase)) Then
            '    Menu1.Visible = False
            'End If

            If IsSessionExpired() Then
                Response.Redirect("~/default")
            Else
                lblUser.Text = Session("Username").ToString()
                LoadSidebar()
                If Session.Contents.Count > 0 Then
                    'Label1.Text = "Welcome " + Session("Username") + " (" + Session("FullName") + ")"
                    'Label2.Text = "Branch " + Session("BranchName")
                    'Label3.Text = "Last Login " + Session("LastLogin")
                    'ExpErr = False
                End If

            End If
        Catch ex As Exception
        End Try
    End Sub

    Protected SidebarHtml As String = String.Empty

    Private Sub LoadSidebar()
        Dim userId, groupId As Integer
        If Not Integer.TryParse(Convert.ToString(Session("UserPk")), userId) OrElse userId <= 0 Then Return
        Try
            Dim grants As HashSet(Of Integer) = Nothing ' Nothing is reserved for authenticated system admins.
            If Not Object.Equals(Session("isSysAdmin"), True) Then
                Dim access = TryCast(Session("Menu"), DataSet)
                If access Is Nothing OrElse access.Tables.Count = 0 Then
                    If Not Integer.TryParse(Convert.ToString(Session("GroupId")), groupId) OrElse groupId <= 0 Then Return
                    access = New DataSet()
                    Dim message As String = Nothing
                    If Not New SysUserGroup().RetrieveGroupAccess(groupId, access, message) Then Return
                End If
                grants = ViewGrants(access)
                If grants.Count = 0 Then Return
            End If
            Dim menu As New DataTable()
            Const sql As String = "SELECT Pk_Menu, Code_Menu, ParentCode_Menu, Name_Menu, Title_Menu, Link_Menu, Level_Menu, HasView_Menu, [icon] FROM dbo.Sys_Menu WHERE Level_Menu IN (1,2) ORDER BY Pk_Menu"
            Using db As New SqlConnection(OverrideVariable._TPMConnectionString), cmd As New SqlCommand(sql, db)
                db.Open()
                Using reader = cmd.ExecuteReader()
                    menu.Load(reader)
                End Using
            End Using
            SidebarHtml = RenderSidebar(menu, grants, AddressOf MenuUrl)
        Catch ex As Exception
            System.Diagnostics.Trace.TraceWarning("Sidebar unavailable ({0}).", ex.GetType().Name)
        End Try
    End Sub

    Private Shared Function ViewGrants(access As DataSet) As HashSet(Of Integer)
        Dim allowed As New HashSet(Of Integer)()
        If access.Tables.Count = 0 Then Return allowed
        Dim table = access.Tables(0)
        If Not table.Columns.Contains("Pk_Menu") OrElse Not table.Columns.Contains("isView_GroupAccess") Then Return allowed
        Dim denied As New HashSet(Of Integer)()
        For Each row As DataRow In table.Rows
            Dim id = CInt(row("Pk_Menu"))
            If Not row.IsNull("isView_GroupAccess") AndAlso Convert.ToDecimal(row("isView_GroupAccess")) = 1 Then
                allowed.Add(id)
            Else
                denied.Add(id)
            End If
        Next
        allowed.ExceptWith(denied)
        Return allowed
    End Function

    Private Shared Function HeaderIcon(row As DataRow) As String
        Dim value = Convert.ToString(row("icon")).Trim().ToLowerInvariant()
        Dim match = System.Text.RegularExpressions.Regex.Match(value, "\A(?:(fas|far|fab|fa)\s+)?(?:fa-)?([a-z0-9]+(?:-[a-z0-9]+)*)\z")
        If Not match.Success Then Return String.Empty
        Dim style = match.Groups(1).Value
        If style = "" OrElse style = "fa" Then style = "fas"
        Return style & " fa-" & match.Groups(2).Value
    End Function

    Private Shared Function RenderSidebar(menu As DataTable, grants As HashSet(Of Integer), urlFor As Func(Of String, String)) As String
        Dim html As New System.Text.StringBuilder()
        Dim rows = menu.AsEnumerable().OrderBy(Function(r) CInt(r("Pk_Menu"))).ToList()
        Dim visible = Function(r As DataRow) CDbl(r("HasView_Menu")) = 1 AndAlso (grants Is Nothing OrElse grants.Contains(CInt(r("Pk_Menu"))))
        Dim children = rows.Where(Function(r) CDbl(r("Level_Menu")) = 2 AndAlso visible(r)).ToLookup(Function(r) CStr(r("ParentCode_Menu")).Trim(), StringComparer.OrdinalIgnoreCase)
        Dim headers = rows.Where(Function(r) CDbl(r("Level_Menu")) = 1).GroupBy(Function(r) CStr(r("Code_Menu")).Trim(), StringComparer.OrdinalIgnoreCase).Where(Function(g) g.Key.Length > 0 AndAlso g.Count() = 1).Select(Function(g) g.First()).ToList()
        ' Reserve configured icons before assigning defaults in Pk_Menu order.
        Dim configured = headers.ToDictionary(Function(r) r, Function(r) HeaderIcon(r))
        Dim reserved As New HashSet(Of String)(configured.Values)
        Dim used As New HashSet(Of String)()
        Dim defaults As String() = {"folder", "home", "chart-bar", "users", "cogs", "truck", "warehouse", "tools", "clipboard-list", "calendar-alt", "database", "file-alt", "shield-alt", "boxes", "tasks", "wrench", "table", "building", "sitemap", "archive", "book", "bell", "flag", "map", "clock", "tag", "star", "key", "print", "list", "cube", "globe"}
        Dim available As New Queue(Of String)(defaults.Select(Function(name) "fas fa-" & name).Where(Function(css) Not reserved.Contains(css)))
        For Each header In headers
            Dim iconClass = configured(header)
            If iconClass.Length = 0 OrElse Not used.Add(iconClass) Then
                iconClass = If(available.Count > 0, available.Dequeue(), "fas fa-folder")
            End If
            If Not visible(header) Then Continue For
            Dim items As New System.Text.StringBuilder()
            For Each child In children(CStr(header("Code_Menu")).Trim())
                Dim href = urlFor(CStr(child("Link_Menu")))
                If String.IsNullOrEmpty(href) Then
                    items.Append("<li class=""nav-item""><span class=""nav-link disabled"" aria-disabled=""true""><i class=""far fa-circle nav-icon""></i> <p>").Append(MenuLabel(child)).Append("</p></span></li>")
                    Continue For
                End If
                items.Append("<li class=""nav-item""><a class=""nav-link"" href=""").Append(HttpUtility.HtmlAttributeEncode(href)).Append("""><i class=""far fa-circle nav-icon""></i> <p>").Append(MenuLabel(child)).Append("</p></a></li>")
            Next
            If items.Length > 0 Then
                html.Append("<li class=""nav-item""><a href=""#"" class=""nav-link menu-header""><i class=""nav-icon ").Append(HttpUtility.HtmlAttributeEncode(iconClass)).Append("""></i> <p>").Append(MenuLabel(header)).Append("<i class=""right fas fa-angle-left""></i></p></a><ul class=""nav nav-treeview"">").Append(items).Append("</ul></li>")
            Else
                Dim href = urlFor(CStr(header("Link_Menu")))
                If String.IsNullOrEmpty(href) Then
                    html.Append("<li class=""nav-header"">").Append(MenuLabel(header)).Append("</li>")
                Else
                    html.Append("<li class=""nav-item""><a class=""nav-link"" href=""").Append(HttpUtility.HtmlAttributeEncode(href)).Append("""><i class=""nav-icon ").Append(HttpUtility.HtmlAttributeEncode(iconClass)).Append("""></i> <p>").Append(MenuLabel(header)).Append("</p></a></li>")
                End If
            End If
        Next
        Return html.ToString()
    End Function

    Private Shared Function MenuLabel(row As DataRow) As String
        Dim title = CStr(row("Title_Menu")).Trim()
        Return HttpUtility.HtmlEncode(If(title.Length > 0, title, CStr(row("Name_Menu"))))
    End Function

    ' Legacy Link_Menu values can be bare page names. Index only application page areas,
    ' never bin, obj, App_Data or scripts. Ambiguous basenames require a qualified link.
    Private Shared ReadOnly pagePaths As New Lazy(Of Dictionary(Of String, String))(Function() IndexPages(System.Web.Hosting.HostingEnvironment.MapPath("~/")))
    Private Shared Function IndexPages(applicationRoot As String) As Dictionary(Of String, String)
        Dim paths As New Dictionary(Of String, String)(StringComparer.OrdinalIgnoreCase)
        Dim root = applicationRoot.TrimEnd(IO.Path.DirectorySeparatorChar) & IO.Path.DirectorySeparatorChar
        For Each area In {"", "accounting", "adminEMKL", "admintrucking", "dispatcher", "home", "import", "mechanic", "parameter", "security", "vehiclechecker", "warehouse"}
            Dim folder = IO.Path.Combine(root, area)
            If Not IO.Directory.Exists(folder) Then Continue For
            For Each file In IO.Directory.GetFiles(folder, "*.aspx", If(area = "", IO.SearchOption.TopDirectoryOnly, IO.SearchOption.AllDirectories))
                Dim relative = file.Substring(root.Length).Replace("\"c, "/"c)
                relative = relative.Substring(0, relative.Length - 5)
                Dim leaf = IO.Path.GetFileName(relative)
                paths(leaf) = If(paths.ContainsKey(leaf), Nothing, relative)
                If relative.Contains("/") Then paths(relative) = relative
            Next
        Next
        Return paths
    End Function

    Private Function MenuUrl(raw As String) As String
        Return ResolveMenuUrl(raw, pagePaths.Value, Request.ApplicationPath)
    End Function

    Private Shared Function ResolveMenuUrl(raw As String, paths As Dictionary(Of String, String), applicationPath As String) As String
        Dim path = raw.Trim()
        If path.StartsWith("~/", StringComparison.Ordinal) Then
            path = path.Substring(2)
        ElseIf path.StartsWith("/", StringComparison.Ordinal) Then
            path = path.Substring(1)
        End If
        If path.EndsWith(".aspx", StringComparison.OrdinalIgnoreCase) Then path = path.Substring(0, path.Length - 5)
        If Not System.Text.RegularExpressions.Regex.IsMatch(path, "\A[\w-]+(?:/[\w-]+)*\z") Then Return Nothing
        Dim relative As String = Nothing
        If paths.TryGetValue(path, relative) AndAlso relative IsNot Nothing Then Return VirtualPathUtility.ToAbsolute("~/" & relative, applicationPath)
        Return Nothing
    End Function

    Protected Sub btnLogOut_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnLogOut.Click
        HttpContext.Current.Response.Cookies("ASP.NET_SessionId").Expires = Now

        Dim cUser As New SysUser
        cUser.Pk = Session("UserPk")
        cUser.EditUserLogout(String.Empty)
        Session.RemoveAll()
        Session.Abandon()
        Response.Redirect("~/default")
    End Sub
    Protected Function IsSessionExpired() As Boolean

        Dim CookieHeaders As String = String.Empty
        Dim cUser As New SysUser
        Dim LoginSession As String
        Dim Nextloginsessiontime As Decimal = -1

        If Not String.IsNullOrEmpty(Session("UserPk")) Then
            cUser.Pk = Session("UserPk")
        End If

        Try

            If HttpContext.Current.Session.Count > 0 Then
                If Not HttpContext.Current.Request.Cookies("LoginTry") Is Nothing Then
                    CookieHeaders = HttpContext.Current.Request.Cookies("LoginTry").Value
                End If

                LoginSession = System.Web.HttpContext.Current.Request.UserHostAddress + "|" + HttpContext.Current.Request.Cookies("LoginSession").Value
                Nextloginsessiontime = CDec(Commonly.CountDownToNextLoginSessionMinute)

                If Not String.IsNullOrEmpty(CookieHeaders) Then
                    Dim UserTryFromDb = c.CekLastLoginUser(Secure.Decrypt(CookieHeaders))
                    If HttpContext.Current.Session.Count > 0 Then
                        Dim Cont As Page = HttpContext.Current.CurrentHandler
                        If HttpContext.Current.Session.IsNewSession Then
                            Dim Def As New List(Of String) From {"~/default.aspx"}
                            If Def.Contains(Cont.AppRelativeVirtualPath, StringComparer.InvariantCultureIgnoreCase) Then
                                If UserTryFromDb.FirstOrDefault().Value.FirstOrDefault().Key <> LoginSession Then
                                    If UserTryFromDb.FirstOrDefault().Value.FirstOrDefault().Value.AddMinutes(Nextloginsessiontime) <= Now Then
                                        Dim Errmsg As String = String.Empty
                                        If EditUserLogout(UserTryFromDb.FirstOrDefault().Key, Errmsg) Then
                                            Throw New Exception("Edit Logout Success : " & Errmsg)
                                        Else
                                            Throw New Exception("Edit Logout Error : " & Errmsg)
                                        End If
                                    End If
                                End If
                            End If
                        Else
                            If UserTryFromDb.FirstOrDefault().Value.FirstOrDefault().Key <> LoginSession Then
                                HttpContext.Current.Response.Cookies("LoginTry").Expires = Now
                                HttpContext.Current.Response.Cookies("ASP.NET_SessionId").Expires = Now

                                Session.RemoveAll()
                                Session.Abandon()
                                Response.Redirect("~/default.aspx")
                            End If
                        End If
                    Else
                        Dim Errmsg_ As String = String.Empty
                        If EditUserLogout(UserTryFromDb.FirstOrDefault().Key, Errmsg_) Then
                            Throw New Exception("Edit Logout Success : " & Errmsg_)
                        Else
                            Throw New Exception("Edit Logout Error : " & Errmsg_)
                        End If
                    End If
                Else
                    If cUser.Pk > 0 Then
                        Dim Errmsg__ As String = String.Empty
                        If EditUserLogout(cUser.Pk, Errmsg__) Then
                            Throw New Exception("Edit Logout Success : " & Errmsg__)
                        Else
                            Throw New Exception("Edit Logout Error : " & Errmsg__)
                        End If

                    End If
                End If
            Else
                Response.Redirect("~/default")
            End If
            Return False
        Catch ex As Exception
            Throw New Exception("Session Error : " & ex.Message)
        End Try
    End Function


    Protected Function EditUserLogout(ByVal User As Integer, ByRef strErrorMessage As String) As Boolean
        Dim SqlConn As New SqlConnection(OverrideVariable._TPMConnectionString)
        Dim SqlCmd As New SqlCommand
        Try
            If SqlConn.State <> ConnectionState.Open Then
                SqlConn.Open()
            End If
            Dim sqlwr As String = "UPDATE Sys_User SET IsInUsed = 0 WHERE Pk_User = @Pk"
            SqlCmd.Parameters.Add("@Pk", SqlDbType.BigInt).Value = User 'HttpContext.Current.Session("UserPk")
            SqlCmd.CommandType = CommandType.Text
            SqlCmd.CommandText = sqlwr
            SqlCmd.Connection = SqlConn
            SqlCmd.ExecuteNonQuery()
            Return True
        Catch ex As Exception
            strErrorMessage = ex.Message
            Return False
        Finally
            SqlConn.Close()
        End Try
    End Function


End Class