<%@ Page Title="" Language="C#" MasterPageFile="~/User/Main.Master" AutoEventWireup="true" CodeBehind="ResumeBuild.aspx.cs" Inherits="OnlineJob.User.ResumeBuild" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <section>
        <div class="container pt-50 pb-40">
    <div class="row">
    <div class="col-12 pb-20">
         <asp:Label ID="lblmsg" runat="server" Visible="false"></asp:Label>
    </div>
        </div>
   <div class="container pt-50 pb-40">
    <div class="row">
        <div class="col-12">
            <h2 class="contact-title">Build Resume</h2>
        </div>
    </div>


    <div class="col-lg-12">
        <div class="form-contact contact_form">   
        <div class="row">
                            <div class="col-12">
                                <h6>Personal Information</h6>
                            </div>
              <div class="col-md-6 col-sm-12">
          <div class="form-group">
          <label>Full name</label>
        <asp:TextBox ID="txtfullnm" runat="server" CssClass="form-control col-lg-12" placeholder="Surname Name Fathername" ></asp:TextBox>
            </div>
                  </div>

                <div class="col-md-6 col-sm-12">
                    <div class="form-group">
                        <label>Username</label>
                        <asp:TextBox ID="txtusername" runat="server" CssClass="form-control col-lg-12" placeholder="Enter Unique username"></asp:TextBox>
                 </div>
                </div>
            <div class="col-md-6 col-sm-12">
                            <div class="form-group">
                <label>Address</label>
<asp:TextBox ID="txtaddress" runat="server" CssClass="form-control" placeholder="Address" TextMode="MultiLine" required></asp:TextBox>
        </div>
                </div>
            <div class="col-md-6 col-sm-12">
                  <div class="form-group">
        <label>Mobile Number</label>
<asp:TextBox ID="txtmobile" runat="server" CssClass="form-control col-lg-12" placeholder="Mobile" TextMode="Number"></asp:TextBox>

                 </div>       
            </div>
            
            <div class="col-md-6 col-sm-12">
                        <div class="form-group">
       <label>Email</label>
           <asp:Textbox ID="txtemail" runat="server" CssClass="form-control col-lg-12" placeholder="Email" TextMode="Email"></asp:Textbox>
       </div>
                </div>
            
            <div class="col-md-6 col-sm-12">
                <div class="form-group">
                     <label>Country</label>
  <asp:DropDownList ID="ddlcountry" runat="server" DataSourceID="SqlDataSource1" CssClass="form-control w-100" AppendDataBoundItems="true"
      DataTextField="CountryName" DataValueField="CountryName">
      <asp:ListItem Value="0">Select Country</asp:ListItem>
  </asp:DropDownList>
      <asp:RequiredFieldValidator runat="server" ErrorMessage="Country is Required" ControlToValidate="ddlcountry" ForeColor="Red" Display="Dynamic" SetFocusOnError="true" Font-Size="Small" InitialValue="0"></asp:RequiredFieldValidator>

  <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:cs %>" SelectCommand="SELECT [CountryName] FROM [Country]"></asp:SqlDataSource> </div>
            </div>
            
            <div class="col-12">
                <h6>Education/Resume Infromation</h6>
            </div>
    
            <div class="col-md-6 col-sm-12">
            <div class="form-group">
       <label>10th Percentage/Grade</label>
           <asp:Textbox ID="txtTenth" runat="server" CssClass="form-control col-lg-12" placeholder="Ex: 90%"></asp:Textbox>
       </div>
       </div>
          
               <div class="col-md-6 col-sm-12">
     <div class="form-group">
<label>12th Percentage/Grade</label>
    <asp:Textbox ID="txtTwelth" runat="server" CssClass="form-control col-lg-12" placeholder="Ex: 90%"  ></asp:Textbox>
</div>
</div>
               <div class="col-md-6 col-sm-12">
     <div class="form-group">
<label>Graduation with Pointet/Grade </label>
    <asp:Textbox ID="txtGraduation" runat="server" CssClass="form-control col-lg-12" placeholder="Ex: BTech with 80%"  ></asp:Textbox>
</div>
</div>
                           <div class="col-md-6 col-sm-12">
     <div class="form-group">
<label>Post-graduation with Pointet/Grade </label>
    <asp:Textbox ID="txtpost" runat="server" CssClass="form-control col-lg-12" placeholder="Ex: MCA with 80%" ></asp:Textbox>
</div>
</div>
               <div class="col-md-6 col-sm-12">
     <div class="form-group">
<label>PHD with Percentage/Grade</label>
    <asp:Textbox ID="txtphd" runat="server" CssClass="form-control col-lg-12" placeholder="PHD with grade"  ></asp:Textbox>
</div>
</div>
          
                       <div class="col-md-6 col-sm-12">
     <div class="form-group">
<label>Job profile/Works on</label>
    <asp:Textbox ID="txtwork" runat="server" CssClass="form-control col-lg-12" placeholder="Job profile"  ></asp:Textbox>
</div>
</div>
                 <div class="col-md-6 col-sm-12">
     <div class="form-group">
<label>Work Experience</label>
    <asp:Textbox ID="txtexperience" runat="server" CssClass="form-control col-lg-12" placeholder="Work Experience"  ></asp:Textbox>
</div>
</div>
          
                 <div class="col-md-6 col-sm-12">
     <div class="form-group">
<label>Resume</label>
    <asp:FileUpload ID="fuResume" runat="server" CssClass="form-control pt-2" ToolTip=".doc, .docx, .pdf edxtension only" />
     </div>
</div>    
      </div>
            <div class="form-group mt-3">
                <asp:Button ID="btnUpdate" runat="server" CssClass="button button-contactForm boxed-btn mr-4" Text="Update" OnClick="btnUpdate_Click" />
                <%-- <button type="submit" class="button button-contactForm boxed-btn">Send</button>--%>
            </div>
            </div>
        <%--       </form>--%>
    </div>
          </div> 
          
</section>
</asp:Content>
