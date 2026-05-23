using System;

namespace DrugEraPharma
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text;

            string password = txtPassword.Text;

            // Admin Credentials

            if (username == "admin"
                && password == "admin123")
            {
                Session["Admin"] = "Admin";

                Response.Redirect("AdminDashboard.aspx");
            }
            else
            {
                lblMessage.Text =
                    "Invalid Username or Password";
            }
        }
    }
}