using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Services.Description;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace OnlineJob.User
{
    public partial class Register : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        string str = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnregister_Click(object sender, EventArgs e)
        {
            try
            {
                con = new SqlConnection(str);
                string query = @"INSERT INTO [User] (Username,Password,Name,Address,Mobile,Email,Country)
                 VALUES (@Username,@Password,@Name,@Address,@Mobile,@Email,@Country)"
                ;

                cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Username", txtusername.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", conpass.Text.Trim());
                cmd.Parameters.AddWithValue("@Name", txtfullnm.Text.Trim());
                cmd.Parameters.AddWithValue("@Address", txtaddress.Text.Trim());
                cmd.Parameters.AddWithValue("@Mobile", txtmobile.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtemail.Text.Trim());
                cmd.Parameters.AddWithValue("@Country", ddlcountry.SelectedValue);
                con.Open();
                int r = cmd.ExecuteNonQuery();
                if (r > 0)
                {
                    lblmsg.Visible = true;
                    lblmsg.Text = "Registered Successfully...";
                    lblmsg.CssClass = "alert alert-success";
                    clear();
                }
                else
                {
                    lblmsg.Visible = true;
                    lblmsg.Text = "Cannot save the record right now.Please try after sometime...";
                    lblmsg.CssClass = "alert alert-danger";

                }
            }
            catch (SqlException ex)
            {
                if (ex.Message.Contains("Violation of UNIQUE KEY Constraint"))
                {
                    lblmsg.Visible = true;
                    lblmsg.Text = "<b>"+txtusername.Text.Trim()+"</b> username already exists, try new one... ";
                    lblmsg.CssClass = "alert alert-danger";

                }
                else
                {
                    Response.Write("<script>alert('" + ex.Message + "')</script>");
                }
            }
            catch(Exception ex)
            {

                Response.Write("<script>alert('" + ex.Message + "')</script>");
            }
            finally
            {
                con.Close();            
            }
        }

        private void clear()
        {
            txtusername.Text = string.Empty;
            txtaddress.Text = string.Empty;
            txtemail.Text = string.Empty;
            txtmobile.Text = string.Empty;
            txtfullnm.Text = string.Empty;
            txtpass.Text = string.Empty;
            conpass.Text = string.Empty;
            ddlcountry.ClearSelection();
        }
    }
}