<%@ Page Title="Manage Orders"
    Language="C#"
    MasterPageFile="~/DrugEra.Master"
    AutoEventWireup="true"
    CodeBehind="AdminOrders.aspx.cs"
    Inherits="DrugEraPharma.AdminOrders" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <div class="container mt-5">

        <h2 class="text-center mb-4">
            Manage Orders
        </h2>

        <asp:GridView ID="gvOrders"
            runat="server"
            AutoGenerateColumns="true"
            CssClass="table table-bordered table-striped">
        </asp:GridView>

    </div>

</asp:Content>