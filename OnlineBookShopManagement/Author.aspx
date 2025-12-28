<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Author.aspx.cs"
    Inherits="OnlineBookShopManagement.Author" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Authors</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
<div class="container mt-4">

<h3>Manage Authors</h3>

<div class="row g-2 mb-3">
    <div class="col-md-4">
        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Name"/>
    </div>
    <div class="col-md-4">
        <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-select">
            <asp:ListItem>Male</asp:ListItem>
            <asp:ListItem>Female</asp:ListItem>
        </asp:DropDownList>
    </div>
    <div class="col-md-4">
        <asp:TextBox ID="txtCountry" runat="server" CssClass="form-control" placeholder="Country"/>
    </div>
</div>

<asp:Button ID="btnSave" runat="server" Text="Save"
    CssClass="btn btn-success mb-3" OnClick="btnSave_Click"/>

<asp:GridView ID="GridView1" runat="server"
    CssClass="table table-bordered"
    AutoGenerateColumns="False"
    DataKeyNames="AuthorId"
    OnRowEditing="GridView1_RowEditing"
    OnRowUpdating="GridView1_RowUpdating"
    OnRowCancelingEdit="GridView1_RowCancelingEdit"
    OnRowDeleting="GridView1_RowDeleting">

    <Columns>
        <asp:BoundField DataField="AuthorId" HeaderText="ID" ReadOnly="True"/>
        <asp:BoundField DataField="Name" HeaderText="Name"/>
        <asp:BoundField DataField="Gender" HeaderText="Gender"/>
        <asp:BoundField DataField="Country" HeaderText="Country"/>
        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True"/>
    </Columns>
</asp:GridView>

<a href="Dashboard.aspx" class="btn btn-secondary">Back</a>

</div>
</form>
</body>
</html>
