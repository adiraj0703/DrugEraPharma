using System;
using System.Configuration;
using System.Data.SqlClient;

namespace DrugEraPharma
{
    public partial class Login : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["DrugEraCon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(cs);

            con.Open();

            SqlCommand cmd = new SqlCommand(
                "SELECT * FROM Users WHERE Email=@Email AND Password=@Password",
                con);

            cmd.Parameters.AddWithValue("@Email", txtEmail.Text);

            cmd.Parameters.AddWithValue("@Password", txtPassword.Text);

            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                Session["UserID"] = dr["UserID"].ToString();

                Session["UserName"] = dr["FullName"].ToString();

                Session["Role"] = dr["Role"].ToString();

                if (dr["Role"].ToString() == "Admin")
                {
                    Response.Redirect("AdminDashboard.aspx");
                }
                else
                {
                    Response.Redirect("Product.aspx");
                }
            }
            else
            {
                lblMsg.Text = "Invalid Email or Password!";
            }

            con.Close();
        }
    }
}