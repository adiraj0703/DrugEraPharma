using System;
using System.Configuration;
using System.Data.SqlClient;

namespace DrugEraPharma
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["DrugEraCon"].ConnectionString;

        protected void btnCheck_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(cs);

            con.Open();

            SqlCommand cmd = new SqlCommand(
                "SELECT Password FROM Users WHERE Email=@Email",
                con);

            cmd.Parameters.AddWithValue("@Email", txtEmail.Text);

            object result = cmd.ExecuteScalar();

            if (result != null)
            {
                lblPassword.Text = "Your Password is: " + result.ToString();
            }
            else
            {
                lblPassword.Text = "Email not found!";
            }

            con.Close();
        }
    }
}