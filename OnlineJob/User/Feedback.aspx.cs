using AjaxControlToolkit;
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
    public partial class Feedback : System.Web.UI.Page
    {

        SqlConnection con;
        SqlCommand cmd;
        string str = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;

        static string rating;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Rating2_Changed(object sender, AjaxControlToolkit.RatingEventArgs e)
        {
            rating = e.Value.ToString();
            Label1.Text = "You have rated our website points:" + e.Value.ToString(); ;
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {
                con = new SqlConnection(str);
                string query = @"INSERT INTO rating (name, email, phone, city, rating)
           VALUES (@name, @email, @phone, @city, @rating)";

                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@name", name.Value.Trim());
                cmd.Parameters.AddWithValue("@email", email.Value.Trim());
                cmd.Parameters.AddWithValue("@phone", phone.Value.Trim());
                cmd.Parameters.AddWithValue("@city", city.Value.Trim());
                cmd.Parameters.AddWithValue("@rating", Convert.ToInt32(rating.ToString()));


                con.Open();
                int r = cmd.ExecuteNonQuery();
                if (r > 0)
                {
                    lblmsg.Visible = true;
                    lblmsg.Text = "Thanks for your feedback....";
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
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "')</script>");
            }
            finally
            {
                con.Close();
            }
            //SqlCommand cmd = new SqlCommand("insert into rating(name,email,phone,city,rating)values('" + TextBox1.Text + "','" + TextBox2.Text + "','" + TextBox3.Text + "','" + TextBox4.Text + "','" + Convert.ToInt32(rating.ToString()) + "')", con);
            //cmd.ExecuteNonQuery();
            //Response.Write("<script>alert('Rating send sucess..')</script>");
            //TextBox1.Text = "";
            //TextBox2.Text = "";
            //TextBox3.Text = "";
            //TextBox4.Text = "";
            ////   rating = "";

            //con.Close();

        }

        private void clear()
        {
            name.Value = string.Empty;
            email.Value = string.Empty;
            phone.Value = string.Empty;
            city.Value = string.Empty;
            Rating2.CurrentRating = 0;
            Label1.Text = "";
            Label2.Text = "";
        }
    }
}