<%@ Page Title="Forgot Password" Language="C#"
MasterPageFile="~/DrugEra.Master"
AutoEventWireup="true"
CodeBehind="ForgotPassword.aspx.cs"
Inherits="DrugEraPharma.ForgotPassword" %>

<asp:Content ID="Content1"
ContentPlaceHolderID="ContentPlaceHolder1"
runat="server">

<div class="container py-5">

    <div class="row justify-content-center">

        <div class="col-md-5">

            <div class="card shadow p-4">

                <h2 class="text-center mb-4">
                    Forgot Password
                </h2>

                <asp:TextBox
                    ID="txtEmail"
                    runat="server"
                    CssClass="form-control mb-3"
                    placeholder="Enter Email">
                </asp:TextBox>

                <asp:Button
                    ID="btnCheck"
                    runat="server"
                    Text="Show Password"
                    CssClass="btn btn-danger w-100"
                    OnClick="btnCheck_Click" />

                <br /><br />

                <asp:Label
                    ID="lblPassword"
                    runat="server"
                    ForeColor="Green">
                </asp:Label>

            </div>

        </div>

    </div>

</div>

</asp:Content>