<%@ Page Title="My Cart" Language="C#" MasterPageFile="~/DrugEra.Master"
    AutoEventWireup="true" CodeBehind="Cart.aspx.cs"
    Inherits="DrugEraPharma.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>

        .cart-box {
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .grand-total {
            font-size: 24px;
            font-weight: bold;
            color: green;
        }

    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container py-5">

        <div class="cart-box">

            <h2 class="text-center mb-4">My Cart</h2>

            <asp:GridView
                ID="gvCart"
                runat="server"
                AutoGenerateColumns="False"
                CssClass="table table-bordered text-center"
                DataKeyNames="CartID"
                OnRowDeleting="gvCart_RowDeleting">

                <Columns>

                    <asp:BoundField
                        DataField="ProductName"
                        HeaderText="Product" />

                    <asp:BoundField
                        DataField="Price"
                        HeaderText="Price" />

                    <asp:BoundField
                        DataField="Quantity"
                        HeaderText="Quantity" />

                    <asp:BoundField
                        DataField="Total"
                        HeaderText="Total" />

                   

                    <asp:CommandField
                        ShowDeleteButton="True"
                        DeleteText="Remove" />

                </Columns>

            </asp:GridView>

            <!-- Grand Total -->

            <div class="text-end mt-3">

                <span class="grand-total">
                    Grand Total :
                </span>

                <asp:Label
                    ID="lblGrandTotal"
                    runat="server"
                    CssClass="grand-total">
                </asp:Label>

            </div>

            <!-- Buttons -->

            <div class="text-center mt-4">

                <a href="Product.aspx"
                    class="btn btn-primary px-4 me-2">

                    Add More Products

                </a>

                <a href="Checkout.aspx"
                    class="btn btn-success px-4">

                    Checkout

                </a>
                  <a href="OrderHistory.aspx" class="btn btn-info">
        My Orders
    </a>

            </div>

        </div>

    </div>

</asp:Content>