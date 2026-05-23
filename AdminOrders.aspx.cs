using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace DrugEraPharma
{
    public partial class AdminOrders : System.Web.UI.Page
    {
        string cs =
            ConfigurationManager.ConnectionStrings["DrugEraCon"]
            .ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Admin Protection

            if (Session["Admin"] == null)
            {
                Response.Redirect("AdminLogin.aspx");
            }

            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            using (SqlConnection con =
                new SqlConnection(cs))
            {
                SqlCommand cmd =
                    new SqlCommand(

                    "SELECT * FROM Orders " +

                    "ORDER BY OrderID DESC", con);

                SqlDataAdapter da =
                    new SqlDataAdapter(cmd);

                DataTable dt =
                    new DataTable();

                da.Fill(dt);

                gvOrders.DataSource = dt;

                gvOrders.DataBind();
            }
        }
    }
}