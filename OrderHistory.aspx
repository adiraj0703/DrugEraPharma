<%@ Page Title="Order History"
    Language="C#"
    MasterPageFile="~/DrugEra.Master"
    AutoEventWireup="true"
    CodeBehind="OrderHistory.aspx.cs"
    Inherits="DrugEraPharma.OrderHistory" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <div class="container py-4">

        <h2 class="text-center mb-4">
            My Orders
        </h2>

        <asp:GridView ID="gvOrders"
            runat="server"
            AutoGenerateColumns="False"
            CssClass="table table-bordered table-striped">

            <Columns>

                <asp:BoundField DataField="OrderID"
                    HeaderText="Order ID" />

                <asp:BoundField DataField="GrandTotal"
                    HeaderText="Total" />

                <asp:BoundField DataField="PaymentMethod"
                    HeaderText="Payment Method" />

                <asp:BoundField DataField="PaymentStatus"
                    HeaderText="Payment Status" />

                <asp:BoundField DataField="OrderStatus"
                    HeaderText="Order Status" />

                <asp:BoundField DataField="OrderDate"
                    HeaderText="Order Date" />

               

               <asp:TemplateField HeaderText="Action">

    <ItemTemplate>

        <asp:Button ID="btnCancel"
            runat="server"
            Text="Cancel Order"
            CssClass="btn btn-danger btn-sm"
            CommandArgument='<%# Eval("OrderID") %>'
            OnClick="btnCancel_Click"
            Visible='<%# Eval("OrderStatus").ToString() != "Cancelled" %>' />

    </ItemTemplate>

</asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

</asp:Content>