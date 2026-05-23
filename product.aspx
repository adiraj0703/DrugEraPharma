<%@ Page Title="Products" Language="C#" MasterPageFile="~/DrugEra.Master"
    AutoEventWireup="true" CodeBehind="Product.aspx.cs"
    Inherits="DrugEraPharma.Product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>

        .product-card {
            border: 1px solid #ddd;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 20px;
            text-align: center;
            background: #fff;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            height: 100%;
        }

        .product-card img {
            width: 100%;
            height: 220px;
            object-fit: contain;
            border-radius: 10px;
        }

        .product-card h4 {
            margin-top: 15px;
            font-weight: 600;
        }

        .product-card p {
            color: #555;
            min-height: 50px;
        }

        .price {
            font-size: 22px;
            color: #28a745;
            font-weight: bold;
        }

        .stock {
            font-size: 16px;
            font-weight: 600;
            color: #007bff;
        }

        .out-stock {
            color: red;
            font-weight: bold;
        }

        .btn-custom {
            margin: 5px;
        }

    </style>

</asp:Content>

<asp:Content ID="Content2"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <div class="container py-4">

        <h2 class="text-center mb-4">Our Products</h2>

        <asp:Repeater ID="rptProducts"
            runat="server"
            OnItemDataBound="rptProducts_ItemDataBound">

            <HeaderTemplate>
                <div class="row">
            </HeaderTemplate>

            <ItemTemplate>

                <div class="col-lg-3 col-md-6 col-sm-12 mb-4">

                    <div class="product-card">

                        <img src='<%# Eval("ImageUrl") %>'
                            alt='<%# Eval("ProductName") %>' />

                        <h4>
                            <%# Eval("ProductName") %>
                        </h4>

                        <p>
                            <%# Eval("Description") %>
                        </p>

                        <div class="price">
                            ₹ <%# Eval("Price") %>
                        </div>

                        <div class="stock">

                            Stock :
                            
                            <asp:Label ID="lblStock"
                                runat="server"
                                Text='<%# Eval("Stock") %>'>
                            </asp:Label>

                        </div>

                        <br />

                        <!-- View Button -->

                        <a href='<%# 
                        Eval("ProductName").ToString() == "Pod n CV" 
                        ? "podncv.aspx" 

                        : Eval("ProductName").ToString() == "Karngra" 
                        ? "karngra.aspx" 

                        : Eval("ProductName").ToString() == "Eraliv" 
                        ? "eraliv.aspx" 

                        : Eval("ProductName").ToString() == "Nasyaera" 
                        ? "Nasyaera.aspx" 

                        : Eval("ProductName").ToString() == "Eradexo" 
                        ? "eradexo.aspx" 

                        : "ProductDetails.aspx?id=" + Eval("ProductID") 
                        %>'

                        class="btn btn-primary btn-custom">

                            View

                        </a>

                        <!-- Add To Cart Button -->

                        <asp:HyperLink ID="btnCart"
                            runat="server"
                            CssClass="btn btn-success btn-custom"
                            NavigateUrl='<%# "AddToCart.aspx?id=" + Eval("ProductID") %>'>

                            Add To Cart

                        </asp:HyperLink>

                    </div>

                </div>

            </ItemTemplate>

            <FooterTemplate>
                </div>
            </FooterTemplate>

        </asp:Repeater>

    </div>

</asp:Content>