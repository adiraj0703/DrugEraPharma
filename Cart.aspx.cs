using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace DrugEraPharma
{
    public partial class Cart : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["DrugEraCon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCart();
            }
        }

        private void LoadCart()
        {
            SqlConnection con = new SqlConnection(cs);

            SqlDataAdapter da = new SqlDataAdapter(
                "SELECT * FROM Cart", con);

            DataTable dt = new DataTable();

            da.Fill(dt);

            gvCart.DataSource = dt;

            gvCart.DataBind();

            decimal grandTotal = 0;

            foreach (DataRow row in dt.Rows)
            {
                grandTotal += Convert.ToDecimal(row["Total"]);
            }

            lblGrandTotal.Text = "₹ " + grandTotal.ToString();
        }

        // Remove Product

        protected void gvCart_RowDeleting(object sender,
            System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            int cartId = Convert.ToInt32(
                gvCart.DataKeys[e.RowIndex].Value);

            SqlConnection con = new SqlConnection(cs);

            SqlCommand cmd = new SqlCommand(
                "DELETE FROM Cart WHERE CartID=@CartID", con);

            cmd.Parameters.AddWithValue("@CartID", cartId);

            con.Open();

            cmd.ExecuteNonQuery();

            con.Close();

            LoadCart();
        }
    }
}