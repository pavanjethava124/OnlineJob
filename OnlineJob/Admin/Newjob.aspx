<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Newjob.aspx.cs" Inherits="OnlineJob.Admin.Newjob" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="background-image:url('../Images/bg.jpg'); height:720px; background-repeat:no-repeat;
background-size:cover; background-attachment:fixed;">

<%--    <div class="container pt-4 pb-4">

        <asp:Label ID="lblmsg" runat="server"></asp:Label>
        </div>--%>
        <div class="btn-toolbar justify-content-between mb-3">
            <div class="btn-group">
                <asp:Label ID="lblmsg" runat="server"></asp:Label>
                </div>
            <div class="input-group h-25">
                <asp:HyperLink ID="linkBack" runat="server" NavigateUrl="~/Admin/Joblist.aspx" CssClass="btn btn-secondary"
                    Visible="false">< Back</asp:HyperLink>
                </div>
            </div>

        <h3 class="text-center"><%Response.Write(Session["title"]); %></h3>

        <!-- Job Title -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Job Title</label>
               
                <asp:TextBox ID="txtjobtitle" runat="server" CssClass="form-control w-100"
                    placeholder="Ex: Web Designer" required></asp:TextBox>
           </div>
                 
        </div>

        <!-- Number of Posts -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Number of Posts</label>
                <asp:TextBox ID="txtjobpost" runat="server" CssClass="form-control w-100"
                    TextMode="Number" placeholder="Enter Number of Postion"  required></asp:TextBox>
            </div>
        </div>

        <!-- Description -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Description</label>
                <asp:TextBox ID="txtdescription" runat="server" CssClass="form-control w-100"
                    TextMode="MultiLine"  placeholder="Enter Job Description"  required></asp:TextBox>
            </div>
        </div>

        <!-- Qualification -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Qualification</label>
                <asp:TextBox ID="txtqualification" runat="server" CssClass="form-control w-100" placeholder="Ex:BCA,MCA,BTech,MBA" required></asp:TextBox>
            </div>
        </div>

        <!-- Experience -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Experience Required</label>
                <asp:TextBox ID="txtexperience" runat="server" CssClass="form-control w-100" placeholder="Ex: 2years,Freshers"  required></asp:TextBox>
            </div>
        </div>

        <!-- Specialization -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Specialization Required</label>
                <asp:TextBox ID="txtspecial" runat="server" CssClass="form-control w-100"
                    TextMode="MultiLine" placeholder="Enter Specialization" required></asp:TextBox>
            </div>
        </div>

        <!-- Last Date -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Last Date to Apply</label>
                <asp:TextBox ID="txtlastdate" runat="server" CssClass="form-control w-100"
                    TextMode="Date"  placeholder="Enter Last Date to Apply" required></asp:TextBox>
            </div>
        </div>

        <!-- Salary -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Salary</label>
                <asp:TextBox ID="txtsalary" runat="server" CssClass="form-control w-100"  placeholder="Ex: 10000/Month 2.5LPA"   required></asp:TextBox>
            </div>
        </div>

        <!-- Job Type -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Job Type</label>
                <asp:DropDownList ID="ddljobtype" runat="server" CssClass="form-control w-100">
                    <asp:ListItem Value="0">Select Job Type</asp:ListItem>
                    <asp:ListItem>Full Time</asp:ListItem>
                    <asp:ListItem>Part Time</asp:ListItem>
                    <asp:ListItem>Remote</asp:ListItem>
                    <asp:ListItem>Freelance</asp:ListItem>
                    <asp:ListItem>Programmer</asp:ListItem>
                </asp:DropDownList>

                <asp:RequiredFieldValidator runat="server"
                    ControlToValidate="ddljobtype"
                    InitialValue="0"
                    ErrorMessage="Job Type is required"
                    ForeColor="Red" />
            </div>
        </div>

        <!-- Company Name -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Company Name</label>
                <asp:TextBox ID="txtcompany" runat="server" CssClass="form-control w-100" placeholder="Enter Company/Organisation Name" required></asp:TextBox>
            </div>
        </div>

        <!-- Logo -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Company Logo</label>
                <asp:FileUpload ID="fucompanylogo" runat="server" CssClass="form-control w-100"  ToolTip=".jpg, .jpeg, .png extension only"  />
            </div>
        </div>

        <!-- Website -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Website</label>
                <asp:TextBox ID="txtwebsite" runat="server" placeholder="Enter Website" CssClass="form-control w-100"
                    TextMode="Url" required></asp:TextBox>
            </div>
        </div>

        <!-- Email -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control w-100"
                    TextMode="Email" placeholder="Enter Email" required></asp:TextBox>
            </div>
        </div>

        <!-- Address -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Address</label>
                <asp:TextBox ID="txtaddress" runat="server" CssClass="form-control w-100"
                     placeholder="Enter Work Location" TextMode="MultiLine" required></asp:TextBox>
            </div>
        </div>

        <!-- Country & State -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label>Country</label>
                  <asp:DropDownList ID="ddlcountry" runat="server" DataSourceID="SqlDataSource1" CssClass="form-control w-100" AppendDataBoundItems="true"
    DataTextField="CountryName" DataValueField="CountryName">
    <asp:ListItem Value="0">Select Country</asp:ListItem>
</asp:DropDownList>
    <asp:RequiredFieldValidator runat="server" ErrorMessage="Country is Required" ControlToValidate="ddlcountry" ForeColor="Red" Display="Dynamic" SetFocusOnError="true" Font-Size="Small" InitialValue="0"></asp:RequiredFieldValidator>
                  
<asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:cs %>" SelectCommand="SELECT [CountryName] FROM [Country]"></asp:SqlDataSource>
            </div>

            <div class="col-md-6">
                <label>State</label>
                <asp:TextBox ID="txtstate" runat="server" CssClass="form-control w-100"  placeholder="Enter State"  required></asp:TextBox>
            </div>
        </div>

        <!-- Button -->
        <div class="row pt-4">
            <div class="col-md-3">
                <asp:Button ID="btnadd" runat="server"
                    CssClass="btn btn-primary btn-block" BackColor="#7200cf"
                    Text="Add Job" OnClick="btnadd_Click" />
            </div>
        </div>

    </div>
    

         

</asp:Content>
