<%@ Page Title="Register" Language="C#" MasterPageFile="~/DrugEra.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="DrugEraPharma.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow p-4">
                    <h2 class="text-center mb-4">User Registration</h2>

                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control mb-3" placeholder="Full Name"></asp:TextBox>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control mb-3" placeholder="Email"></asp:TextBox>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control mb-3" TextMode="Password" placeholder="Password"></asp:TextBox>
                    <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control mb-3" placeholder="Mobile"></asp:TextBox>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control mb-3" TextMode="MultiLine" placeholder="Address"></asp:TextBox>

                    <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn btn-success w-100" OnClick="btnRegister_Click" />
                    <br /><br />
                    <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>