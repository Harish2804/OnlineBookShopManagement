<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Books.aspx.cs"
    Inherits="OnlineBookShopManagement.Books" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Books</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet" />
</head>
<body>

<form id="form1" runat="server">
<div class="container mt-4">

<h3 class="mb-3">Manage Books</h3>

<div class="row g-2 mb-3">
    <div class="col-md-4">
        <asp:TextBox ID="txtTitle" runat="server"
            CssClass="form-control"
            placeholder="Book Title"></asp:TextBox>
    </div>

    <div class="col-md-4">
        <asp:DropDownList ID="ddlAuthor" runat="server"
            CssClass="form-select"></asp:DropDownList>
    </div>

    <div class="col-md-4">
        <asp:DropDownList ID="ddlCategory" runat="server"
            CssClass="form-select"></asp:DropDownList>
    </div>

    <div class="col-md-3">
        <asp:TextBox ID="txtPrice" runat="server"
            CssClass="form-control"
            placeholder="Price"></asp:TextBox>
    </div>

    <div class="col-md-3">
        <asp:TextBox ID="txtQty" runat="server"
            CssClass="form-control"
            placeholder="Quantity"></asp:TextBox>
    </div>

    <div class="col-md-6">
        <asp:Button ID="btnSave" runat="server"
            Text="Save Book"
            CssClass="btn btn-success w-100"
            OnClick="btnSave_Click" />
    </div>
</div>

<asp:GridView ID="GridView1" runat="server"
    CssClass="table table-bordered table-striped"
    AutoGenerateColumns="False"
    DataKeyNames="BookId"
    OnRowEditing="GridView1_RowEditing"
    OnRowUpdating="GridView1_RowUpdating"
    OnRowCancelingEdit="GridView1_RowCancelingEdit"
    OnRowDeleting="GridView1_RowDeleting">

    <Columns>
        <asp:BoundField DataField="BookId" HeaderText="ID" ReadOnly="True" />
        <asp:BoundField DataField="Title" HeaderText="Title" />
        <asp:BoundField DataField="AuthorName" HeaderText="Author" ReadOnly="True" />
        <asp:BoundField DataField="CategoryName" HeaderText="Category" ReadOnly="True" />
        <asp:BoundField DataField="Price" HeaderText="Price" />
        <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
    </Columns>

</asp:GridView>

<a href="Dashboard.aspx" class="btn btn-secondary mt-2">Back</a>

</div>
</form>

</body>
</html>
