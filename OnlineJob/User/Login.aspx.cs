using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OnlineJob.User
{
    public partial class Login : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataReader sdr;
        string str = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;
        string username,password=string.Empty;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnlogin_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlLogintype.SelectedValue == "Admin")
                {
                    username = ConfigurationManager.AppSettings["username"];
                    password = ConfigurationManager.AppSettings["password"];
                    if (username == txtusername.Text.Trim() && password == txtpass.Text.Trim())
                    {
                        Session["admin"] = username;
                        Response.Redirect("../Admin/Dashboard.aspx", false);
                    }
                
                else
                {
                    showErrormsg("Admin");
                }
            }
            
            else
            {
                    con = new SqlConnection(str);
                    string query = @"Select * from [User] where Username=@Username and Password=@Password";

                    cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@Username", txtusername.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", txtpass.Text.Trim());
                    con.Open();
                    sdr = cmd.ExecuteReader();
                    if(sdr.Read())
                    {
                        Session["user"] = sdr["Username"].ToString();
                        Session["userId"] = sdr["UserId"].ToString();
                        Response.Redirect("Home.aspx", false);

                    }
                    else
                    {
                        showErrormsg("User");
                    }
                    con.Close();
                }
            }
            catch(Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "')</script>");
                con.Close();
            }
        }

        private void showErrormsg(string userType)
        {
            lblmsg.Visible = true;
            lblmsg.Text = "<b>" + userType + "</b> Credentital incorrect...";
            lblmsg.CssClass = "alert alert-danger";
        }
    }
}