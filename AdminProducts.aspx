<%@ Page Title="Manage Products"
    Language="C#"
    MasterPageFile="~/DrugEra.Master"
    AutoEventWireup="true"
    CodeBehind="AdminProducts.aspx.cs"
    Inherits="DrugEraPharma.AdminProducts" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <div class="container mt-5">

        <h2 class="text-center mb-4">
            Manage Products
        </h2>

        <!-- Add Product Form -->

        <div class="card shadow p-4 mb-4">

            <!-- Product Name -->

            <asp:TextBox ID="txtName"
                runat="server"
                CssClass="form-control mb-3"
                placeholder="Product Name">
            </asp:TextBox>

            <!-- Price -->

            <asp:TextBox ID="txtPrice"
                runat="server"
                CssClass="form-control mb-3"
                placeholder="Price">
            </asp:TextBox>

            <!-- Description -->

            <asp:TextBox ID="txtDescription"
                runat="server"
                CssClass="form-control mb-3"
                placeholder="Description">
            </asp:TextBox>

            <!-- Stock -->

            <asp:TextBox ID="txtStock"
                runat="server"
                CssClass="form-control mb-3"
                placeholder="Stock Quantity">
            </asp:TextBox>

            <!-- Image URL -->

            <asp:TextBox ID="txtImage"
                runat="server"
                CssClass="form-control mb-3"
                placeholder="Image URL">
            </asp:TextBox>

            <!-- Add Button -->

            <asp:Button ID="btnAdd"
                runat="server"
                Text="Add Product"
                CssClass="btn btn-primary"
                OnClick="btnAdd_Click" />

        </div>

        <!-- Products Grid -->

        <asp:GridView ID="gvProducts"
            runat="server"
            AutoGenerateColumns="False"
            CssClass="table table-bordered table-striped"
            DataKeyNames="ProductID"
            OnRowEditing="gvProducts_RowEditing"
            OnRowCancelingEdit="gvProducts_RowCancelingEdit"
            OnRowUpdating="gvProducts_RowUpdating"
            OnRowDeleting="gvProducts_RowDeleting">

            <Columns>

                <asp:BoundField DataField="ProductID"
                    HeaderText="ID"
                    ReadOnly="True" />

                <asp:BoundField DataField="ProductName"
                    HeaderText="Product Name" />

                <asp:BoundField DataField="Price"
                    HeaderText="Price" />

                <asp:BoundField DataField="Description"
                    HeaderText="Description" />

                <asp:BoundField DataField="Stock"
                    HeaderText="Stock" />

                <asp:BoundField DataField="ImageUrl"
                    HeaderText="Image URL" />

               

                <asp:CommandField ShowEditButton="True"
                    ButtonType="Button" />

                

                <asp:CommandField ShowDeleteButton="True"
                    ButtonType="Button" />

            </Columns>

        </asp:GridView>

    </div>

</asp:Content>