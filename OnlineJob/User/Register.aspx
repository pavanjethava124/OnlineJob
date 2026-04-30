<%@ Page Title="" Language="C#" MasterPageFile="~/User/Main.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="OnlineJob.User.Register" %>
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
    <div class="col-12">
        <h2 class="contact-title text-center">Sign up</h2>
    </div>
    <div class="col-lg-6 mx-auto">
        <div class="form-contact contact_form">   
        <div class="row">
                            <div class="col-12">
                                <h6>Login Information</h6>
                            </div>
                <div class="col-12">
                    <div class="form-group">
                        <label>Username</label>
                        <asp:TextBox ID="txtusername" runat="server" CssClass="form-control w-100" placeholder="Enter Unique username" required></asp:TextBox>
                 </div>
                </div>
                <div class="col-sm-6">
                    <div class="form-group">
                        <label>Password</label>
                            <asp:TextBox ID="txtpass" runat="server" CssClass="form-control w-100" placeholder="Enter Password" required TextMode="Password"></asp:TextBox>
             </div>
                </div>
                <div class="col-sm-6">
                    <div class="form-group">
                <label>Confirm Password</label>
                        <asp:TextBox ID="conpass" runat="server" CssClass="form-control w-100" placeholder="Confirm pass"  TextMode="Password" required></asp:TextBox>
                    <asp:CompareValidator ID="CompareValidator1" runat="server" ErrorMessage="Both Password not same" ControlToCompare="txtpass" ControlToValidate="conpass" ForeColor="Red"></asp:CompareValidator>    
                    </div>
                </div>
            <div class="col-12">
                <h6>Personal Infromation</h6>
            </div>
            <div class="col-12">
                    <div class="form-group">
                    <label>Full name</label>
            <asp:TextBox ID="txtfullnm" runat="server" CssClass="form-control w-100" placeholder="Surname Name Fathername" required></asp:TextBox>
             <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Name must be in character" ForeColor="Red"
                Display="Dynamic" SetFocusOnError="true" Font-Size="Small" ValidationExpression="^[a-zA-Z\s]+$" ControlToValidate="txtfullnm"></asp:RegularExpressionValidator>       
                    </div>
                    <div class="form-group">
        <label>Address</label>
<asp:TextBox ID="txtaddress" runat="server" CssClass="form-control w-100" placeholder="Address" TextMode="MultiLine" required></asp:TextBox>
        </div>
                        <div class="form-group">
        <label>Mobile Number</label>
<asp:TextBox ID="txtmobile" runat="server" CssClass="form-control w-100" placeholder="Mobile" required TextMode="Number"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ErrorMessage="Mobile number only 10 digits" ControlToValidate="txtmobile" ForeColor="Red" ValidationExpression="^[0-9]{10}$"></asp:RegularExpressionValidator> </div>
                
           <div class="form-group">
        <label>Email</label>
            <asp:Textbox ID="txtemail" runat="server" CssClass="form-control w-100" placeholder="Email" required TextMode="Email"></asp:Textbox>
 <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Please enter proper email" ForeColor="Red"
    Display="Dynamic" SetFocusOnError="true" Font-Size="Small" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ControlToValidate="txtemail"></asp:RegularExpressionValidator>       
        </div>
                
                    
            </div>
            </div>
            <div class="col-12">
                <div class="form-group">
                    <label>Country</label>
                    <asp:DropDownList ID="ddlcountry" runat="server" DataSourceID="SqlDataSource1" CssClass="form-control w-100" AppendDataBoundItems="true"
                        DataTextField="CountryName" DataValueField="CountryName">
                        <asp:ListItem Value="0">Select Country</asp:ListItem>
                    </asp:DropDownList>
                        <asp:RequiredFieldValidator runat="server" ErrorMessage="Country is Required" ControlToValidate="ddlcountry" ForeColor="Red" Display="Dynamic" SetFocusOnError="true" Font-Size="Small" InitialValue="0"></asp:RequiredFieldValidator>
                  
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:cs %>" SelectCommand="SELECT [CountryName] FROM [Country]"></asp:SqlDataSource>
                </div>
            </div>
            
            <div class="form-group mt-3">
                <asp:Button ID="btnregister" runat="server" CssClass="button button-contactForm boxed-btn mr-4" Text="register" OnClick="btnregister_Click" />
               <span class="clickLink"><a href="../User/Login.aspx">Already Register? Click Here...</a></span>
                <%-- <button type="submit" class="button button-contactForm boxed-btn">Send</button>--%>
            </div>
            </div>
        <%--       </form>--%>
    </div>
          </div>      
</section>
</asp:Content>
