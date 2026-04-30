<%@ Page Title="" Language="C#" MasterPageFile="~/User/Main.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="OnlineJob.User.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section>
    <div class="container pt-50 pb-40">
    <div class="row">
        <div class="col-12 pb-20">
        <asp:Label ID="lblmsg" runat="server" Visible="false"></asp:Label>
        </div>
        <div class="col-12">
            <h2 class="contact-title text-center">Sign in</h2>
        </div>
        <div class="col-lg-6 mx-auto">
            <div class="form-contact contact_form">
                <div class="row">
                    <div class="col-12">
                        <div class="form-group">
                            <label>Username</label>
                             <asp:TextBox ID="txtusername" runat="server" CssClass="form-control w-100" placeholder="Enter Unique username" required></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-12">
                        <div class="form-group">
                            <label>Password</label>
                        
                            <asp:TextBox ID="txtpass" runat="server" CssClass="form-control w-100" placeholder="Enter Password" required TextMode="Password"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-12">

                        <div class="form-group">
                            <label>Login Type</label>
                            <asp:DropDownList ID="ddlLogintype" runat="server" CssClass="form-control w-100">
                                <asp:ListItem Value="0">Select Login Type</asp:ListItem>
                                <asp:ListItem>Admin</asp:ListItem>
                                <asp:ListItem>User</asp:ListItem>
                            </asp:DropDownList>
                             <asp:RequiredFieldValidator runat="server" ErrorMessage="Login type is Required" ControlToValidate="ddlLogintype" ForeColor="Red" Display="Dynamic" SetFocusOnError="true" Font-Size="Small" InitialValue="0"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                </div>
                <div class="form-group mt-3">
                    <asp:Button ID="btnlogin" runat="server" Text="Login" CssClass="button button-contactForm boxed-btn mr-4" OnClick="btnlogin_Click" /> 
                    <span class="clickLink"><a href="../User/Register.aspx">New user? Click here...</a></span>
                   
                        </div>
            </div>
        </div>
    </div>
     </div>
</section>
</asp:Content>
