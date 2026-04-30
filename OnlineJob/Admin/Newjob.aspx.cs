using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;

namespace OnlineJob.Admin
{
    public partial class Newjob : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        string str = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;
        string query;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"] == null)
            {
                Response.Redirect("../User/Login.aspx");
            }

            Session["title"] = "Add Job";

            if (!IsPostBack)
            {
                fillData();
            }
        }

        private void fillData()
        {
            if (Request.QueryString["id"] != null)
            {
                con = new SqlConnection(str);
                query = "Select * from Jobs where JobId='" + Request.QueryString["id"] + "'";
                cmd = new SqlCommand(query, con);
                con.Open();
                SqlDataReader sdr = cmd.ExecuteReader();
                if (sdr.HasRows)
                {
                    while (sdr.Read())
                    {
                        txtjobtitle.Text = sdr["Title"].ToString();
                        txtjobpost.Text = sdr["NoOfPost"].ToString();
                        txtdescription.Text = sdr["Description"].ToString();
                        txtqualification.Text = sdr["Qualification"].ToString();
                        txtexperience.Text = sdr["Experience"].ToString();
                        txtspecial.Text = sdr["Specialization"].ToString();
                        txtlastdate.Text = Convert.ToDateTime(sdr["LastDateToApply"]).ToString("yyyy-MM-dd");
                        txtsalary.Text = sdr["Salary"].ToString();
                        ddljobtype.SelectedValue = sdr["JobType"].ToString();
                        txtcompany.Text = sdr["CompanyName"].ToString();
                        txtwebsite.Text = sdr["Website"].ToString();
                        txtEmail.Text = sdr["Email"].ToString();
                        txtaddress.Text = sdr["Address"].ToString();
                        ddlcountry.SelectedValue = sdr["Country"].ToString();
                        txtstate.Text = sdr["State"].ToString();
                        btnadd.Text = "Update";
                        linkBack.Visible = true;
                        Session["title"] = "Edit Job";
                    }
                }
                else

                {
                    lblmsg.Text = "Job not found...!";
                    lblmsg.CssClass = "alert alert-danger";
                }
                sdr.Close();
                con.Close();
            }
        }


        protected void btnadd_Click(object sender, EventArgs e)
        {

            try
            {
                string type, concatQuery, imagePath = string.Empty;
                con = new SqlConnection(str);
                //                bool isValidToExecute = false;


                if (Request.QueryString["id"] != null)
                {
                   
                    type = "Updated";

                    // 🔹 Handle Image
                    if (fucompanylogo.HasFile)
                    {
                        if (Utils.IsValidExtension(fucompanylogo.FileName))
                        {
                            string ext = Path.GetExtension(fucompanylogo.FileName);
                            string fileName = Guid.NewGuid().ToString() + ext;
                            imagePath = "Images/" + fileName;
                            fucompanylogo.SaveAs(Server.MapPath("~/Images/") + fileName);
                        }
                        else
                        {
                            lblmsg.Text = "Only .jpg, .jpeg, .png files allowed";
                            lblmsg.CssClass = "alert alert-danger";
                            return;
                        }
                    }
                    else
                    {
                        // keep existing image
                        imagePath = "";
                    }

                    query = @"UPDATE Jobs SET
        Title=@Title,
        NoOfPost=@NoOfPost,
        Description=@Description,
        Qualification=@Qualification,
        Experience=@Experience,
        Specialization=@Specialization,
        LastDateToApply=@LastDateToApply,
        Salary=@Salary,
        JobType=@JobType,
        CompanyName=@CompanyName,
        CompanyImage = ISNULL(NULLIF(@CompanyImage,''), CompanyImage),
        Website=@Website,
        Email=@Email,
        Address=@Address,
        Country=@Country,
        State=@State
        WHERE JobId=@id";

                    con = new SqlConnection(str);
                    cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@Title", txtjobtitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@NoOfPost", Convert.ToInt32(txtjobpost.Text));
                    cmd.Parameters.AddWithValue("@Description", txtdescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@Qualification", txtqualification.Text.Trim());
                    cmd.Parameters.AddWithValue("@Experience", txtexperience.Text.Trim());
                    cmd.Parameters.AddWithValue("@Specialization", txtspecial.Text.Trim());
                    cmd.Parameters.AddWithValue("@LastDateToApply", Convert.ToDateTime(txtlastdate.Text));
                    cmd.Parameters.AddWithValue("@Salary", txtsalary.Text.Trim());
                    cmd.Parameters.AddWithValue("@JobType", ddljobtype.SelectedValue);
                    cmd.Parameters.AddWithValue("@CompanyName", txtcompany.Text.Trim());
                    cmd.Parameters.AddWithValue("@CompanyImage", imagePath);
                    cmd.Parameters.AddWithValue("@Website", txtwebsite.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", txtaddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@Country", ddlcountry.SelectedValue);
                    cmd.Parameters.AddWithValue("@State", txtstate.Text.Trim());
                    cmd.Parameters.AddWithValue("@id", Request.QueryString["id"]);

                    con.Open();
                    int res = cmd.ExecuteNonQuery();
                    con.Close();

                    if (res > 0)
                    {
                        lblmsg.Text = "Job Updated Successfully!";
                        lblmsg.CssClass = "alert alert-success";
                    }
                    else
                    {
                        lblmsg.Text = "Update Failed!";
                        lblmsg.CssClass = "alert alert-danger";
                    }
                }
            
                else
                {
                     query = @"INSERT INTO Jobs
        (Title, NoOfPost, Description, Qualification, Experience, Specialization,
         LastDateToApply, Salary, JobType, CompanyName, CompanyImage, Website,
         Email, Address, Country, State, CreateDate)
        VALUES
        (@Title,@NoOfPost,@Description,@Qualification,@Experience,@Specialization,
         @LastDateToApply,@Salary,@JobType,@CompanyName,@CompanyImage,@Website,
         @Email,@Address,@Country,@State,@CreateDate)";
                    type = "Saved";
                    con = new SqlConnection(str);
                    cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@Title", txtjobtitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@NoOfPost", Convert.ToInt32(txtjobpost.Text));
                    cmd.Parameters.AddWithValue("@Description", txtdescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@Qualification", txtqualification.Text.Trim());
                    cmd.Parameters.AddWithValue("@Experience", txtexperience.Text.Trim());
                    cmd.Parameters.AddWithValue("@Specialization", txtspecial.Text.Trim());
                    cmd.Parameters.AddWithValue("@LastDateToApply", Convert.ToDateTime(txtlastdate.Text));
                    cmd.Parameters.AddWithValue("@Salary", txtsalary.Text.Trim());
                    cmd.Parameters.AddWithValue("@JobType", ddljobtype.SelectedValue);
                    cmd.Parameters.AddWithValue("@CompanyName", txtcompany.Text.Trim());
                    cmd.Parameters.AddWithValue("@Website", txtwebsite.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", txtaddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@Country", ddlcountry.SelectedValue);
                    cmd.Parameters.AddWithValue("@State", txtstate.Text.Trim());
                    cmd.Parameters.AddWithValue("@CreateDate", DateTime.Now);

                    // 🔹 File Upload
                    if (fucompanylogo.HasFile)
                    {
                        if (Utils.IsValidExtension(fucompanylogo.FileName))
                        {
                            string ext = Path.GetExtension(fucompanylogo.FileName);
                            string fileName = Guid.NewGuid().ToString() + ext;
                            imagePath = "Images/" + fileName;

                            fucompanylogo.SaveAs(Server.MapPath("~/Images/") + fileName);
                        }
                        else
                        {
                            lblmsg.Text = "Only .jpg, .jpeg, .png files allowed";
                            lblmsg.CssClass = "alert alert-danger";
                            return;
                        }
                    }

                    cmd.Parameters.AddWithValue("@CompanyImage", imagePath);

                    con.Open();
                    int res = cmd.ExecuteNonQuery();

                    if (res > 0)
                    {
                        lblmsg.Text = "Job" +type+ " successfully!";
                        lblmsg.CssClass = "alert alert-success";
                        clear();
                    }
                    else
                    {
                        lblmsg.Text = "Failed "+type+" save job!";
                        lblmsg.CssClass = "alert alert-danger";
                    }
                }
            }

              
            catch (Exception ex)
            {
                lblmsg.Text = ex.Message;
                lblmsg.CssClass = "alert alert-danger";
            }
            finally
            {
                con.Close();
            }
        }

        //private bool IsValidExtension(string fileName)
        //{
        //    string ext = Path.GetExtension(fileName).ToLower();
        //    return ext == ".jpg" || ext == ".jpeg" || ext == ".png";
        //}

        private void clear()
        {
            txtjobtitle.Text = string.Empty;
            txtjobpost.Text = string.Empty;
            txtdescription.Text = string.Empty;
            txtqualification.Text = string.Empty;
            txtexperience.Text = string.Empty;
            txtspecial.Text = string.Empty;
            txtlastdate.Text = string.Empty;
            txtsalary.Text = string.Empty;
            txtcompany.Text = string.Empty;
            txtwebsite.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtaddress.Text = string.Empty;
            txtstate.Text = string.Empty;
            ddljobtype.ClearSelection();
            ddlcountry.ClearSelection();
        }

    }
}