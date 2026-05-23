using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace DrugEraPharma
{
    public partial class AdminUsers : System.Web.UI.Page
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
                LoadUsers();
            }
        }

        private void LoadUsers()
        {
            using (SqlConnection con =
                new SqlConnection(cs))
            {
                SqlCommand cmd =
                    new SqlCommand(

                    "SELECT * FROM Users", con);

                SqlDataAdapter da =
                    new SqlDataAdapter(cmd);

                DataTable dt =
                    new DataTable();

                da.Fill(dt);

                gvUsers.DataSource = dt;

                gvUsers.DataBind();
            }
        }
    }
}