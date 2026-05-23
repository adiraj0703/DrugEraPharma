using System;

namespace DrugEraPharma
{
    public partial class DrugEra : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                lnkLogout.Visible = false;
            }
            else
            {
                lnkLogout.Visible = true;
            }
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();

            Session.Abandon();

            Response.Write(

                "<script>" +

                "alert('Logout Successfully!');" +

                "window.location='Login.aspx';" +

                "</script>");
        }
    }
}