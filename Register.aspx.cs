using System;
using System.Configuration;
using System.Data.SqlClient;

namespace DrugEraPharma
{
    public partial class Register : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["DrugEraCon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(cs);

            con.Open();

            SqlCommand cmd = new SqlCommand(
                "INSERT INTO Users(FullName,Email,Password,Mobile,Address,Role) VALUES(@FullName,@Email,@Password,@Mobile,@Address,@Role)",
                con);

            cmd.Parameters.AddWithValue("@FullName", txtName.Text);

            cmd.Parameters.AddWithValue("@Email", txtEmail.Text);

            cmd.Parameters.AddWithValue("@Password", txtPassword.Text);

            cmd.Parameters.AddWithValue("@Mobile", txtMobile.Text);

            cmd.Parameters.AddWithValue("@Address", txtAddress.Text);

            cmd.Parameters.AddWithValue("@Role", "User");

            cmd.ExecuteNonQuery();

            con.Close();

            lblMsg.Text = "Registration Successful! Redirecting to Login...";

            Response.AddHeader("REFRESH", "2;URL=Login.aspx");
        }
    }
}