using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DrugEraPharma
{
    public partial class Product : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["DrugEraCon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProducts();
            }
        }

        private void LoadProducts()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT * FROM Products", con);

                con.Open();

                rptProducts.DataSource = cmd.ExecuteReader();

                rptProducts.DataBind();

                con.Close();
            }
        }

        protected void rptProducts_ItemDataBound(object sender,
            RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item ||
                e.Item.ItemType == ListItemType.AlternatingItem)
            {
                int stock = Convert.ToInt32(
                    DataBinder.Eval(e.Item.DataItem, "Stock"));

                HyperLink btnCart =
                    (HyperLink)e.Item.FindControl("btnCart");

                Label lblStock =
                    (Label)e.Item.FindControl("lblStock");

                if (stock <= 0)
                {
                    btnCart.Enabled = false;

                    btnCart.Text = "Out Of Stock";

                    btnCart.CssClass =
                        "btn btn-danger btn-custom";

                    lblStock.Text = "0";
                }
            }
        }
    }
}