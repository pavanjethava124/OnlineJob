<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="OnlineJob.Admin.Dashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.12.1/css/all.min.css" />
    <style>
        .card {
            background-color: #fff;
            border-radius: 10px;
            border: none;
            position: relative;
            margin-bottom: 30px;
            box-shadow: 0 0.46875rem 2.1875rem rgba(90,97,105,0.1), 0 0.9375rem 1.40625rem rgba(90,97,105,0.1), 0 0.25rem 0.53125rem rgba(90,97,105,0.12), 0 0.125rem 0.1875rem rgba(90,97,105,0.1);
        }

        .l-bg-cherry {
            background: linear-gradient(to right, #493240, #f09) !important;
            color: #fff;
        }

        .l-bg-blue-dark {
            background: linear-gradient(to right, #373b44, #4286f4) !important;
            color: #fff;
        }

        .l-bg-green-dark {
            background: linear-gradient(to right, #0a504a, #38ef7d) !important;
            color: #fff;
        }

        .l-bg-orange-dark {
            background: linear-gradient(to right, #a86008, #ffba56) !important;
            color: #fff;
        }
                .l-bg-yellow {
    background: linear-gradient(to right, #0a504a, #289cf5) !important;
    color: #fff;
}

        .card .card-statistic-3 .card-icon-large .fas, .card .card-statistic-3 .card-icon-large .far, .card .card-statistic-3 .card-icon-large .fab, .card .card-statistic-3 .card-icon-large .fal {
            font-size: 110px;
        }

        .card .card-statistic-3 .card-icon {
            text-align: center;
            line-height: 50px;
            margin-left: 15px;
            color: #000;
            position: absolute;
            right: -5px;
            top: 20px;
            opacity: 0.1;
        }

        .l-bg-cyan {
            background: linear-gradient(135deg, #289cf5, #84c0ec) !important;
            color: #fff;
        }

        .l-bg-green {
            background: linear-gradient(135deg, #23bdb8 0%, #43e794 100%) !important;
            color: #fff;
        }

        .l-bg-orange {
            background: linear-gradient(to right, #f9900e, #ffba56) !important;
            color: #fff;
        }

        .l-bg-cyan {
            background: linear-gradient(135deg, #289cf5, #84c0ec) !important;
            color: #fff;
        }
     
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
           <div class="container pt-4">
    <div class="row">
        <div class="col-12 pb-3">
            <h2 class="text-center">Dashboard</h2>
        </div>

        <div class="col-md-10 mx-auto">
            <div class="row">

                <!-- Total Users -->
                <div class="col-xl-3 col-lg-6">
                    <div class="card l-bg-cherry">
                        <div class="card-icon card-icon-large">

                            <i class="fas fa-users pr-2"></i>
                        </div>
                        <div class="mb-4">
                            <h5 class="card-title mb-0">Total Users</h5>
                        </div>
                        <div class="d-flex align-items-center mb-2">
                            <div class="col-8">
                                <h2 class="mb-0">
                                    <%Response.Write(Session["Users"]); %>
                                </h2>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Total Jobs -->
                <div class="col-xl-3 col-lg-6">
                    <div class="card l-bg-blue-dark">
                        <div class="card-icon card-icon-large">
                            <i class="fas fa-briefcase pr-2"></i>
                        </div>
                        <div class="mb-4">
                            <h5 class="card-title mb-0">Total Jobs</h5>
                        </div>
                        <div class="d-flex align-items-center mb-2">
                            <div class="col-8">
                                <h2 class="mb-0">
                              <%Response.Write(Session["Jobs"]); %>    
                                </h2>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Applied Jobs -->
                <div class="col-xl-3 col-lg-6">
                    <div class="card l-bg-green-dark">
                        <div class="card-icon card-icon-large">
                            <i class="fas fa-check-square pr-2"></i>
                        </div>
                        <div class="mb-4">
                            <h5 class="card-title mb-0">Applied Jobs</h5>
                        </div>
                        <div class="d-flex align-items-center mb-2">
                            <div class="col-8">
                                <h2 class="mb-0">
                                    <%Response.Write(Session["AppliedJobs"]); %>
                                </h2>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Contacted Users -->
                <div class="col-xl-3 col-lg-6">
                    <div class="card l-bg-orange-dark">
                        <div class="card-icon card-icon-large">
                            <i class="fas fa-comments pr-2"></i>
                        </div>
                        <div class="mb-4">
                            <h5 class="card-title mb-0">Contacted Users</h5>
                        </div>
                        <div class="d-flex align-items-center mb-2">
                            <div class="col-8">
                                <h2 class="mb-0">
                                    <%Response.Write(Session["Contact"]); %>
                                </h2>
                            </div>
                        </div>
                    </div>
                </div>

                  <div class="col-xl-3 col-lg-6">
      <div class="card l-bg-yellow">
          <div class="card-icon card-icon-large">
              <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-stars" viewBox="0 0 16 16">
  <path d="M7.657 6.247c.11-.33.576-.33.686 0l.645 1.937a2.89 2.89 0 0 0 1.829 1.828l1.936.645c.33.11.33.576 0 .686l-1.937.645a2.89 2.89 0 0 0-1.828 1.829l-.645 1.936a.361.361 0 0 1-.686 0l-.645-1.937a2.89 2.89 0 0 0-1.828-1.828l-1.937-.645a.361.361 0 0 1 0-.686l1.937-.645a2.89 2.89 0 0 0 1.828-1.828zM3.794 1.148a.217.217 0 0 1 .412 0l.387 1.162c.173.518.579.924 1.097 1.097l1.162.387a.217.217 0 0 1 0 .412l-1.162.387A1.73 1.73 0 0 0 4.593 5.69l-.387 1.162a.217.217 0 0 1-.412 0L3.407 5.69A1.73 1.73 0 0 0 2.31 4.593l-1.162-.387a.217.217 0 0 1 0-.412l1.162-.387A1.73 1.73 0 0 0 3.407 2.31zM10.863.099a.145.145 0 0 1 .274 0l.258.774c.115.346.386.617.732.732l.774.258a.145.145 0 0 1 0 .274l-.774.258a1.16 1.16 0 0 0-.732.732l-.258.774a.145.145 0 0 1-.274 0l-.258-.774a1.16 1.16 0 0 0-.732-.732L9.1 2.137a.145.145 0 0 1 0-.274l.774-.258c.346-.115.617-.386.732-.732z"/>
</svg>
           <i class="bi bi-stars"></i>
          </div>
          <div class="mb-4">
              <h5 class="card-title mb-0">Feedbacked Users</h5>
          </div>
          <div class="d-flex align-items-center mb-2">
              <div class="col-8">
                  <h2 class="mb-0">
                      <%Response.Write(Session["rating"]); %>
                  </h2>
              </div>
          </div>
      </div>
  </div>

            </div> <!-- row -->
        </div> <!-- col-md-10 -->

    </div> <!-- main row -->
</div> <!-- container -->
</asp:Content>
