<%@ Page Title="Checkout"
    Language="C#"
    MasterPageFile="~/DrugEra.Master"
    AutoEventWireup="true"
    CodeBehind="Checkout.aspx.cs"
    Inherits="DrugEraPharma.Checkout" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <div class="container py-5">

        <div class="row justify-content-center">

            <div class="col-md-6">

                <div class="card shadow p-4">

                    <h2 class="text-center mb-4">
                        Checkout
                    </h2>

                    <!-- Name -->

                    <asp:TextBox ID="txtName"
                        runat="server"
                        CssClass="form-control mb-3"
                        placeholder="Full Name">
                    </asp:TextBox>

                    <!-- Address -->

                    <asp:TextBox ID="txtAddress"
                        runat="server"
                        TextMode="MultiLine"
                        CssClass="form-control mb-3"
                        placeholder="Address">
                    </asp:TextBox>

                    <!-- Mobile -->

                    <asp:TextBox ID="txtMobile"
                        runat="server"
                        CssClass="form-control mb-3"
                        placeholder="Mobile Number">
                    </asp:TextBox>

                    <!-- Payment Method -->

                    <label class="mb-2">
                        Select Payment Method
                    </label>

                    <asp:DropDownList ID="ddlPayment"
                        runat="server"
                        CssClass="form-control mb-4">

                        <asp:ListItem>
                            Cash on Delivery
                        </asp:ListItem>

                        <asp:ListItem>
                            UPI
                        </asp:ListItem>

                    </asp:DropDownList>

                    <!-- Grand Total -->

                    <h4 class="mb-4">

                        Grand Total :

                        ₹

                        <asp:Label ID="lblGrandTotal"
                            runat="server"
                            ForeColor="Green">
                        </asp:Label>

                    </h4>

                    <!-- COD Button -->

                    <asp:Button ID="btnPlaceOrder"
                        runat="server"
                        Text="Place COD Order"
                        CssClass="btn btn-success w-100 mb-3"
                        OnClick="btnPlaceOrder_Click" />

                    <!-- Razorpay Button -->

                    <button id="rzp-button1"
                        class="btn btn-primary w-100"
                        type="button">

                        Pay with UPI

                    </button>

                </div>

            </div>

        </div>

    </div>

    <!-- Razorpay Script -->

    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>

    <script>

        var amount =
            '<%= lblGrandTotal.Text %>';

        amount = amount.replace(",", "");

        var options = {

            "key": "rzp_test_SsUBMZbTlByGXO",

            "amount": amount + "00",

            "currency": "INR",

            "name": "Drug Era Pharma",

            "description": "Medicine Payment",

            "image": "images/logo.jpg",

            "handler": function (response) {

                alert("Payment Successful");

                window.location =
                    "PaymentSuccess.aspx?payid=" +

                    response.razorpay_payment_id;
            },

            "prefill": {

                "name":
                    document.getElementById('<%= txtName.ClientID %>').value,

                "contact":
                    document.getElementById('<%= txtMobile.ClientID %>').value
            },

            "theme": {

                "color": "#3399cc"
            }
        };

        var rzp1 =
            new Razorpay(options);

        document.getElementById('rzp-button1')
            .onclick = function (e) {

                rzp1.open();

                e.preventDefault();
            }

    </script>

</asp:Content>