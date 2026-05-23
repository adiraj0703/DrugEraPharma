using System;
using System.Configuration;
using System.Data.SqlClient;

namespace DrugEraPharma
{
    public partial class Checkout :
        System.Web.UI.Page
    {
        string cs =
            ConfigurationManager.ConnectionStrings["DrugEraCon"]
            .ConnectionString;

        protected void Page_Load(
            object sender,
            EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadGrandTotal();
            }
        }

        // Load Total

        private void LoadGrandTotal()
        {
            int userId =
                Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con =
                new SqlConnection(cs))
            {
                SqlCommand cmd =
                    new SqlCommand(

                    "SELECT ISNULL(SUM(Total),0) " +

                    "FROM Cart " +

                    "WHERE UserID=@UserID", con);

                cmd.Parameters.AddWithValue(
                    "@UserID", userId);

                con.Open();

                decimal total =
                    Convert.ToDecimal(
                    cmd.ExecuteScalar());

                lblGrandTotal.Text =
                    total.ToString();

                con.Close();
            }
        }

        // COD Order

        protected void btnPlaceOrder_Click(
            object sender,
            EventArgs e)
        {
            SaveOrder(
                "Cash on Delivery",
                "Pending");
        }

        // Save Order

        private void SaveOrder(
            string paymentMethod,
            string paymentStatus)
        {
            int userId =
                Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con =
                new SqlConnection(cs))
            {
                con.Open();

                // Grand Total

                SqlCommand totalCmd =
                    new SqlCommand(

                    "SELECT ISNULL(SUM(Total),0) " +

                    "FROM Cart " +

                    "WHERE UserID=@UserID", con);

                totalCmd.Parameters.AddWithValue(
                    "@UserID", userId);

                decimal grandTotal =
                    Convert.ToDecimal(
                    totalCmd.ExecuteScalar());

                // Insert Order

                SqlCommand orderCmd =
                    new SqlCommand(

                    "INSERT INTO Orders " +

                    "(CustomerName, Address, Mobile, " +

                    "GrandTotal, UserID, OrderStatus, " +

                    "PaymentMethod, PaymentStatus) " +

                    "OUTPUT INSERTED.OrderID " +

                    "VALUES " +

                    "(@CustomerName, @Address, @Mobile, " +

                    "@GrandTotal, @UserID, @OrderStatus, " +

                    "@PaymentMethod, @PaymentStatus)", con);

                orderCmd.Parameters.AddWithValue(
                    "@CustomerName", txtName.Text);

                orderCmd.Parameters.AddWithValue(
                    "@Address", txtAddress.Text);

                orderCmd.Parameters.AddWithValue(
                    "@Mobile", txtMobile.Text);

                orderCmd.Parameters.AddWithValue(
                    "@GrandTotal", grandTotal);

                orderCmd.Parameters.AddWithValue(
                    "@UserID", userId);

                orderCmd.Parameters.AddWithValue(
                    "@OrderStatus", "Processing");

                orderCmd.Parameters.AddWithValue(
                    "@PaymentMethod", paymentMethod);

                orderCmd.Parameters.AddWithValue(
                    "@PaymentStatus", paymentStatus);

                int orderId =
                    Convert.ToInt32(
                    orderCmd.ExecuteScalar());

                // Insert Order Details

                SqlCommand detailCmd =
                    new SqlCommand(

                    "INSERT INTO OrderDetails " +

                    "(OrderID, ProductID, ProductName, " +

                    "Price, Quantity, Total) " +

                    "SELECT @OrderID, ProductID, " +

                    "ProductName, Price, Quantity, Total " +

                    "FROM Cart " +

                    "WHERE UserID=@UserID", con);

                detailCmd.Parameters.AddWithValue(
                    "@OrderID", orderId);

                detailCmd.Parameters.AddWithValue(
                    "@UserID", userId);

                detailCmd.ExecuteNonQuery();

                // Update Stock

                SqlCommand stockCmd =
                    new SqlCommand(

                    "UPDATE p SET " +

                    "p.Stock = p.Stock - c.Quantity " +

                    "FROM Products p " +

                    "INNER JOIN Cart c " +

                    "ON p.ProductID = c.ProductID " +

                    "WHERE c.UserID=@UserID", con);

                stockCmd.Parameters.AddWithValue(
                    "@UserID", userId);

                stockCmd.ExecuteNonQuery();

                // Clear Cart

                SqlCommand clearCmd =
                    new SqlCommand(

                    "DELETE FROM Cart " +

                    "WHERE UserID=@UserID", con);

                clearCmd.Parameters.AddWithValue(
                    "@UserID", userId);

                clearCmd.ExecuteNonQuery();

                con.Close();

                Response.Write(

                    "<script>" +

                    "alert('Order Placed Successfully');" +

                    "window.location='OrderHistory.aspx';" +

                    "</script>");
            }
        }
    }
}