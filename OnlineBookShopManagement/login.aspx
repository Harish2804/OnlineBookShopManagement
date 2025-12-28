<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="OnlineBookShopManagement.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet" />

    <style>
        body {
            margin: 0;
            height: 100vh;
            background: #f5f7fb;
        }

        /* FULL PAGE CENTER */
        .page-center {
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* WRAPPER */
        .login-wrapper {
            text-align: center;
            margin-top: -50px; /* 🔥 lift whole block little up */
        }

        /* PROJECT TITLE */
.project-title {
    font-size: 36px;
    font-weight: 900;
    margin-bottom: 50px;
    letter-spacing: 1.5px;

    background: linear-gradient(90deg, #6a11cb, #2575fc);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}


         .login-wrapper {
    display: flex;
    justify-content: center;
    align-items: center;
    flex-direction: column;

    transform: translateX(50px); /* ➡ right side */
}


 
    


        /* LOGIN BOX */
        .login-card {
            width: 380px;
            padding: 30px;
            background: #ffffff;
            border-radius: 14px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.15);
        }

        .login-heading {
            font-weight: 600;
            margin-bottom: 20px;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

<div class="page-center">

    <div class="login-wrapper">

        <!-- PROJECT TITLE -->
        <div class="project-title">
            Online Book Shop Management
        </div>

        <!-- LOGIN CARD -->
        <div class="login-card">

            <h4 class="login-heading">Book Shop Login</h4>

            <div class="mb-3">
                <asp:TextBox ID="txtUser" runat="server"
                    CssClass="form-control"
                    placeholder="Username"></asp:TextBox>
            </div>

            <div class="mb-3">
                <asp:TextBox ID="txtPass" runat="server"
                    CssClass="form-control"
                    TextMode="Password"
                    placeholder="Password"></asp:TextBox>
            </div>

            <asp:Label ID="lblMsg" runat="server"
                CssClass="text-danger fw-bold mb-2 d-block"></asp:Label>

            <div class="d-grid">
                <asp:Button ID="btnLogin" runat="server"
                    Text="Login"
                    CssClass="btn btn-success"
                    OnClick="btnLogin_Click" />
            </div>

        </div>

    </div>

</div>

</form>
</body>
</html>
