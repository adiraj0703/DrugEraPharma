using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace DrugEraPharma
{
    public partial class AdminProducts : System.Web.UI.Page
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
                LoadProducts();
            }
        }

        // Load Products

        private void LoadProducts()
        {
            using (SqlConnection con =
                new SqlConnection(cs))
            {
                SqlCommand cmd =
                    new SqlCommand(
                    "SELECT * FROM Products", con);

                SqlDataAdapter da =
                    new SqlDataAdapter(cmd);

                DataTable dt =
                    new DataTable();

                da.Fill(dt);

                gvProducts.DataSource = dt;

                gvProducts.DataBind();
            }
        }

        // Add Product

        protected void btnAdd_Click(
            object sender,
            EventArgs e)
        {
            using (SqlConnection con =
                new SqlConnection(cs))
            {
                SqlCommand cmd =
                    new SqlCommand(

                    "INSERT INTO Products " +

                    "(ProductName, Price, Description, ImageUrl, Stock) " +

                    "VALUES " +

                    "(@ProductName, @Price, @Description, @ImageUrl, @Stock)", con);

                cmd.Parameters.AddWithValue(
                    "@ProductName", txtName.Text);

                decimal price =
                    Convert.ToDecimal(txtPrice.Text);

                cmd.Parameters.AddWithValue(
                    "@Price", price);

                cmd.Parameters.AddWithValue(
                    "@Description", txtDescription.Text);

                cmd.Parameters.AddWithValue(
                    "@ImageUrl", txtImage.Text);

                int stock =
                    Convert.ToInt32(txtStock.Text);

                cmd.Parameters.AddWithValue(
                    "@Stock", stock);

                con.Open();

                cmd.ExecuteNonQuery();

                con.Close();

                LoadProducts();

                // Clear Fields

                txtName.Text = "";

                txtPrice.Text = "";

                txtDescription.Text = "";

                txtStock.Text = "";

                txtImage.Text = "";
            }
        }

        // Edit

        protected void gvProducts_RowEditing(
            object sender,
            GridViewEditEventArgs e)
        {
            gvProducts.EditIndex =
                e.NewEditIndex;

            LoadProducts();
        }

        // Cancel Edit

        protected void gvProducts_RowCancelingEdit(
            object sender,
            GridViewCancelEditEventArgs e)
        {
            gvProducts.EditIndex = -1;

            LoadProducts();
        }

        // Update Product

        protected void gvProducts_RowUpdating(
            object sender,
            GridViewUpdateEventArgs e)
        {
            int productId =
                Convert.ToInt32(
                gvProducts.DataKeys[e.RowIndex].Value);

            string productName =
                ((TextBox)
                gvProducts.Rows[e.RowIndex]
                .Cells[1].Controls[0]).Text;

            decimal price =
                Convert.ToDecimal(
                ((TextBox)
                gvProducts.Rows[e.RowIndex]
                .Cells[2].Controls[0]).Text);

            string description =
                ((TextBox)
                gvProducts.Rows[e.RowIndex]
                .Cells[3].Controls[0]).Text;

            int stock =
                Convert.ToInt32(
                ((TextBox)
                gvProducts.Rows[e.RowIndex]
                .Cells[4].Controls[0]).Text);

            string imageUrl =
                ((TextBox)
                gvProducts.Rows[e.RowIndex]
                .Cells[5].Controls[0]).Text;

            using (SqlConnection con =
                new SqlConnection(cs))
            {
                SqlCommand cmd =
                    new SqlCommand(

                    "UPDATE Products SET " +

                    "ProductName=@ProductName, " +

                    "Price=@Price, " +

                    "Description=@Description, " +

                    "Stock=@Stock, " +

                    "ImageUrl=@ImageUrl " +

                    "WHERE ProductID=@ProductID", con);

                cmd.Parameters.AddWithValue(
                    "@ProductID", productId);

                cmd.Parameters.AddWithValue(
                    "@ProductName", productName);

                cmd.Parameters.AddWithValue(
                    "@Price", price);

                cmd.Parameters.AddWithValue(
                    "@Description", description);

                cmd.Parameters.AddWithValue(
                    "@Stock", stock);

                cmd.Parameters.AddWithValue(
                    "@ImageUrl", imageUrl);

                con.Open();

                cmd.ExecuteNonQuery();

                con.Close();
            }

            gvProducts.EditIndex = -1;

            LoadProducts();
        }

        // Delete Product

        protected void gvProducts_RowDeleting(
            object sender,
            GridViewDeleteEventArgs e)
        {
            int productId =
                Convert.ToInt32(
                gvProducts.DataKeys[e.RowIndex].Value);

            using (SqlConnection con =
                new SqlConnection(cs))
            {
                SqlCommand cmd =
                    new SqlCommand(

                    "DELETE FROM Products " +

                    "WHERE ProductID=@ProductID", con);

                cmd.Parameters.AddWithValue(
                    "@ProductID", productId);

                con.Open();

                cmd.ExecuteNonQuery();

                con.Close();
            }

            LoadProducts();
        }
    }
}