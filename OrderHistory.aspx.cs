using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace DrugEraPharma
{
    public partial class OrderHistory : System.Web.UI.Page
    {
        string cs =
            ConfigurationManager.ConnectionStrings["DrugEraCon"]
            .ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // User Login Check

            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        // Load Orders

        private void LoadOrders()
        {
            int userId =
                Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con =
                new SqlConnection(cs))
            {
                SqlCommand cmd =
                    new SqlCommand(

                    "SELECT OrderID, GrandTotal, " +

                    "PaymentMethod, PaymentStatus, " +

                    "OrderStatus, OrderDate " +

                    "FROM Orders " +

                    "WHERE UserID=@UserID " +

                    "ORDER BY OrderID DESC", con);

                cmd.Parameters.AddWithValue(
                    "@UserID", userId);

                SqlDataAdapter da =
                    new SqlDataAdapter(cmd);

                DataTable dt =
                    new DataTable();

                da.Fill(dt);

                gvOrders.DataSource = dt;

                gvOrders.DataBind();
            }
        }

        // Cancel Order

        protected void btnCancel_Click(
            object sender,
            EventArgs e)
        {
            Button btn =
                (Button)sender;

            int orderId =
                Convert.ToInt32(
                btn.CommandArgument);

            using (SqlConnection con =
                new SqlConnection(cs))
            {
                SqlCommand cmd =
                    new SqlCommand(

                    "UPDATE Orders SET " +

                    "OrderStatus='Cancelled' " +

                    "WHERE OrderID=@OrderID", con);

                cmd.Parameters.AddWithValue(
                    "@OrderID", orderId);

                con.Open();

                cmd.ExecuteNonQuery();

                con.Close();
            }

            LoadOrders();
        }
    }
}