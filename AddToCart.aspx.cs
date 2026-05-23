using System;
using System.Configuration;
using System.Data.SqlClient;

namespace DrugEraPharma
{
    public partial class AddToCart : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["DrugEraCon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (Request.QueryString["id"] != null)
            {
                int productId = Convert.ToInt32(Request.QueryString["id"]);
                int userId = Convert.ToInt32(Session["UserID"]);
                AddProductToCart(productId, userId);
                Response.Redirect("Cart.aspx");
            }
        }

        private void AddProductToCart(int productId, int userId)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlCommand checkCmd = new SqlCommand("SELECT Quantity FROM Cart WHERE ProductID=@ProductID AND UserID=@UserID", con);
                checkCmd.Parameters.AddWithValue("@ProductID", productId);
                checkCmd.Parameters.AddWithValue("@UserID", userId);
                object result = checkCmd.ExecuteScalar();

                if (result != null)
                {
                    int qty = Convert.ToInt32(result) + 1;

                    SqlCommand updateCmd = new SqlCommand("UPDATE Cart SET Quantity=@Quantity, Total=Price*@Quantity WHERE ProductID=@ProductID AND UserID=@UserID", con);
                    updateCmd.Parameters.AddWithValue("@Quantity", qty);
                    updateCmd.Parameters.AddWithValue("@ProductID", productId);
                    updateCmd.Parameters.AddWithValue("@UserID", userId);
                    updateCmd.ExecuteNonQuery();
                }
                else
                {
                    SqlCommand cmd = new SqlCommand("INSERT INTO Cart (UserID, ProductID, ProductName, Price, Quantity, Total) SELECT @UserID, ProductID, ProductName, Price, 1, Price FROM Products WHERE ProductID=@ProductID", con);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@ProductID", productId);
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}