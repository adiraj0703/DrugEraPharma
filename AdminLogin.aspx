<%@ Page Title="Admin Login"
    Language="C#"
    AutoEventWireup="true"
    CodeBehind="AdminLogin.aspx.cs"
    Inherits="DrugEraPharma.AdminLogin" %>

<!DOCTYPE html>

<html>
<head runat="server">

    <title>
        Admin Login
    </title>

    <link rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" />

</head>

<body>

    <form id="form1" runat="server">

        <div class="container mt-5">

            <div class="row justify-content-center">

                <div class="col-md-4">

                    <div class="card shadow p-4">

                        <h2 class="text-center mb-4">
                            Admin Login
                        </h2>

                        <asp:TextBox ID="txtUsername"
                            runat="server"
                            CssClass="form-control mb-3"
                            placeholder="Username">
                        </asp:TextBox>

                        <asp:TextBox ID="txtPassword"
                            runat="server"
                            TextMode="Password"
                            CssClass="form-control mb-3"
                            placeholder="Password">
                        </asp:TextBox>

                        <asp:Button ID="btnLogin"
                            runat="server"
                            Text="Login"
                            CssClass="btn btn-primary w-100"
                            OnClick="btnLogin_Click" />

                        <br /><br />

                        <asp:Label ID="lblMessage"
                            runat="server"
                            ForeColor="Red">
                        </asp:Label>

                    </div>

                </div>

            </div>

        </div>

    </form>

</body>
</html>