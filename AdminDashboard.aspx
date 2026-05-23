<%@ Page Title="Admin Dashboard"
    Language="C#"
    MasterPageFile="~/DrugEra.Master"
    AutoEventWireup="true"
    CodeBehind="AdminDashboard.aspx.cs"
    Inherits="DrugEraPharma.AdminDashboard" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <div class="container mt-5">

        <h2 class="text-center mb-5">
            Admin Dashboard
        </h2>

        <div class="row justify-content-center">

            <!-- Products -->

            <div class="col-md-3 mb-4">

                <div class="card shadow p-4 text-center">

                    <h3>
                        Products
                    </h3>

                    <p>
                        Add, Edit & Delete Products
                    </p>

                    <a href="AdminProducts.aspx"
                        class="btn btn-primary">

                        Manage Products

                    </a>

                </div>

            </div>

            <!-- Orders -->

            <div class="col-md-3 mb-4">

                <div class="card shadow p-4 text-center">

                    <h3>
                        Orders
                    </h3>

                    <p>
                        View Customer Orders
                    </p>

                    <a href="AdminOrders.aspx"
                        class="btn btn-success">

                        Manage Orders

                    </a>

                </div>

            </div>

            <!-- Users -->

            <div class="col-md-3 mb-4">

                <div class="card shadow p-4 text-center">

                    <h3>
                        Users
                    </h3>

                    <p>
                        View Registered Users
                    </p>

                    <a href="AdminUsers.aspx"
                        class="btn btn-warning text-white">

                        Manage Users

                    </a>

                </div>

            </div>

        </div>

    </div>

</asp:Content>