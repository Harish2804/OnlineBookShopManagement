<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Dashboard.aspx.cs"
    Inherits="OnlineBookShopManagement.Dashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet" />
</head>
<body>

<form id="form1" runat="server">
    <div class="container mt-4">

        <h2 class="mb-4">Admin Dashboard</h2>

        <div class="row g-3">
            <div class="col-md-3">
                <a href="Author.aspx" class="btn btn-primary w-100">
                    Manage Authors
                </a>
            </div>

            <div class="col-md-3">
                <a href="Categories.aspx" class="btn btn-success w-100">
                    Manage Categories
                </a>
            </div>

            <div class="col-md-3">
                <a href="Books.aspx" class="btn btn-warning w-100">
                    Manage Books
                </a>
            </div>

            <div class="col-md-3">
                <asp:Button ID="btnLogout" runat="server"
                    Text="Logout"
                    CssClass="btn btn-danger w-100"
                    OnClick="btnLogout_Click" />
            </div>
        </div>

    </div>
</form>

</body>
</html>
