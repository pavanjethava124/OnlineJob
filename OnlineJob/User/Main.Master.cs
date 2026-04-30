using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OnlineJob.User
{
    public partial class Main : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] != null)
            {

                lbregister.Text = "Profile";
                lblogin.Text = "Logout";
            }
            else
            {
                lbregister.Text = "Register";
                lblogin.Text = "Login";
            }
        }



        protected void lblogin_Click(object sender, EventArgs e)
        {
            if (lblogin.Text == "Login")
            {
                Response.Redirect("Login.aspx");
            }
            else
            {
                Session.Abandon();
                Response.Redirect("Login.aspx");
            }
        }

        protected void lbregister_Click(object sender, EventArgs e)
        {
            if (lbregister.Text == "Profile")
            {
                Response.Redirect("Profile.aspx");
            }
            else
            {
                Response.Redirect("Register.aspx");
            }
        }
    }
}