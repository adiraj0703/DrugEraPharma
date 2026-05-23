<%@ Page Title="Manage Users"
    Language="C#"
    MasterPageFile="~/DrugEra.Master"
    AutoEventWireup="true"
    CodeBehind="AdminUsers.aspx.cs"
    Inherits="DrugEraPharma.AdminUsers" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <div class="container mt-5">

        <h2 class="text-center mb-4">
            Registered Users
        </h2>

        <asp:GridView ID="gvUsers"
            runat="server"
            CssClass="table table-bordered table-striped"
            AutoGenerateColumns="true">
        </asp:GridView>

    </div>

</asp:Content>