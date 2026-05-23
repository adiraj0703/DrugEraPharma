<%@ Page Title="Login" Language="C#" MasterPageFile="~/DrugEra.Master"
    AutoEventWireup="true" CodeBehind="Login.aspx.cs"
    Inherits="DrugEraPharma.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container py-5">

        <div class="row justify-content-center">

            <div class="col-md-5">

                <div class="card shadow p-4">

                    <h2 class="text-center mb-4">Login</h2>

                    <!-- Email -->

                    <asp:TextBox
                        ID="txtEmail"
                        runat="server"
                        CssClass="form-control mb-3"
                        placeholder="Enter Email">
                    </asp:TextBox>

                    <!-- Password -->

                    <asp:TextBox
                        ID="txtPassword"
                        runat="server"
                        CssClass="form-control mb-3"
                        TextMode="Password"
                        placeholder="Enter Password">
                    </asp:TextBox>

                    <!-- Login Button -->

                    <asp:Button
                        ID="btnLogin"
                        runat="server"
                        Text="Login"
                        CssClass="btn btn-primary w-100"
                        OnClick="btnLogin_Click" />

                    <br />
                    <br />

                    <!-- Message -->

                    <asp:Label
                        ID="lblMsg"
                        runat="server"
                        ForeColor="Red">
                    </asp:Label>

                    <!-- Register & Forgot Password -->

                    <div class="text-center mt-3">

                        <a href="Register.aspx"
                            class="text-decoration-none">

                            New User? Register Here

                        </a>

                        <br />
                        <br />

                        <a href="ForgotPassword.aspx"
                            class="text-danger text-decoration-none">

                            Forgot Password?

                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>

</asp:Content>