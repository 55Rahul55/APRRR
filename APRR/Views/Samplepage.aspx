<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="Samplepage.aspx.cs" Inherits="APRR.Views.Samplepage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .formlabel {
            color: #fff !important;
        }
        .bg-1 {
            background-color: #384b8f;
        }
        .mainbodysec {
            padding-bottom: 55px;
        }
        .d-grid {
            display: grid;
            /*grid-template-columns: 160px 300px 160px 300px;*/
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
        }
    </style>

    <style>
       
    .stretch-card {
  display: -webkit-box;
  display: -ms-flexbox;
  display: flex;
  -webkit-box-align: stretch;
  -ms-flex-align: stretch;
  align-items: stretch;
  -webkit-box-pack: stretch;
  -ms-flex-pack: stretch;
  justify-content: stretch; }
  .stretch-card > .card {
    width: 100%;
    min-width: 100%; }


.grid-margin {
    margin-bottom: 1rem;
}

.card.card-img-holder {
    position: relative;
}
.stretch-card > .card {
    width: 100%;
    min-width: 100%;
}
.card {
    border: 0;
    background: #fff;
}
.bg-gradient-primary {
    background: -webkit-gradient(linear, left top, right top, from(#da8cff), to(#9a55ff)) !important;
    background: linear-gradient(to right, #da8cff, #9a55ff) !important;
}
.text-white {
    color: #ffffff !important;
}
.card {
  position: relative;
  display: -webkit-box;
  display: -ms-flexbox;
  display: flex;
  -webkit-box-orient: vertical;
  -webkit-box-direction: normal;
  -ms-flex-direction: column;
  flex-direction: column;
  min-width: 0;
  word-wrap: break-word;
  background-color: #fff;
  background-clip: border-box;
  /*border: 1px solid rgba(0, 0, 0, 0.125);*/
  border-radius: 0.3125rem; 
  padding: 0px !important;
}

.card .card-body {
    padding: 0.8rem 0.8rem;
}
.card-body {
    -webkit-box-flex: 1;
    -ms-flex: 1 1 auto;
    flex: 1 1 auto;
    min-height: 1px;
    padding: 1.25rem;
}
.card.card-img-holder .card-img-absolute {
    position: absolute;
    top: 0;
    right: 0;
    height: 100%;
}
.font-weight-normal {
    font-family: "ubuntu-regular", sans-serif;
}
.font-weight-normal {
    font-weight: 400 !important;
    color:#fff;
}
.mb-3 {
    margin-bottom: 1rem !important;
}
.float-right {
    float: right !important;
}
.gvdigital1 {
    font-family: 'DSDIGI' !important;
    margin-top: 0px;
    letter-spacing: 2px;
    font-weight: 600;
    font-size: 30px;
    vertical-align: middle;
    color:#fff;
}
.card-text:last-child {
    margin-bottom: 0;
    color:#fff;
}

.bg-gradient-danger {
    background: -webkit-gradient(linear, left top, right top, from(#ffbf96), to(#fe7096)) !important;
    background: linear-gradient(to right, #ffbf96, #fe7096) !important;
}
.bg-gradient-info {
    background: -webkit-gradient(linear, left top, right top, from(#90caf9), color-stop(99%, #047edf)) !important;
    background: linear-gradient(to right, #90caf9, #047edf 99%) !important;
}
.bg-gradient-success {
    background: -webkit-gradient(linear, left top, right top, from(#84d9d2), to(#07cdae)) !important;
    background: linear-gradient(to right, #84d9d2, #07cdae) !important;
}    
@font-face {
	font-family: 'DSDIGI';
	src: url('../assets/fonts/DSDIGI.eot');
	src: local('DSDIGI'), url('../assets/fonts/DSDIGI.woff') format('woff'), url('../assets/fonts/DSDIGI.ttf') format('truetype');
}
/* use this class to attach this font to any element i.e. <p class="fontsforweb_fontid_1091">Text with this font applied</p> */
.fontsforweb_fontid_1091 {
	font-family: 'DSDIGI' !important;
}


.digital{
	font-family: 'DSDIGI' !important;
	margin-top: 0px;
	letter-spacing:  2px;
	font-weight: 600;
	font-size: 30px;
    vertical-align: middle;
    color: #E84600;
}

.grid-margin1 {
    margin-bottom: 10px;
}

 .fs-12 {
            font-size: 20px !important;
}
.fs-10 {
    font-size: 11px !important;
}




.btn-process{
  font-size: 2rem;
  font-family: 'Montserrat', sans-serif;
  background-color: #256EFF;
  box-shadow:0px 15px 27px 2px rgba(37,110,255,0.28);
  border:none;
  outline:none;
  display: flex;
  align-items:center;
  justify-content: center;
  gap: 0.5rem;
  padding: 1rem 3rem;
  border-radius:1rem;
  color:#fff;
  cursor:pointer;
}
.btn-ring{
  display: none;
}
.btn-ring:after {
  content: "";
  display: block;
  width: 25px;
  height: 25px;
  margin: 8px;
  border-radius: 50%;
  border: 3px solid #fff;
  border-color: #fff transparent #fff transparent;
  animation: ring 1.2s linear infinite;
}
@keyframes ring {
  0% {
    transform: rotate(0deg);
  }
  100% {
    transform: rotate(360deg);
  }
}
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container-fluid">
        <div class="row" style="margin: 0px;">
            <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
                <asp:GridView ID="GridNew" runat="server" Width="100%"
                    AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                    HorizontalAlign="Center" OnRowDataBound="GridNew_RowDataBound"  >
                    <%--OnDataBound="GridNew_DataBound"--%> 
                    <%--OnRowCreated="GridNew_RowCreated"--%>

                    <Columns>

                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="ProjectName" HeaderText="Project Name" />
                         <asp:BoundField DataField="ProjectName" HeaderText="Total Land area Required" />
                        <asp:BoundField DataField="ProjectName" HeaderText="Agriculture" />
                        <asp:BoundField DataField="ProjectName" HeaderText="Non-Agriculture" />
                        <%--<asp:BoundField DataField="ProjectName" HeaderText="Project Name" />--%>
                        <%--   <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("ProjectName") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Name of  the Agency / Department" HeaderStyle-Width="250px">
                            <ItemTemplate>
                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("ProjectName") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Department" HeaderStyle-Width="200px">
                            <ItemTemplate>

                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("ProjectName") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>--%>
                    </Columns>
                </asp:GridView>

                <br />
                <%--<div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
                    <asp:GridView ID="GridView1"
                        runat="server" Width="100%"
                        AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                        HorizontalAlign="Center" OnDataBound="GridView1_DataBound">
                        <Columns>
                            <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                <ItemTemplate>
                                    <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("ProjectName") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                <ItemTemplate>
                                    <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("ProjectName") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                <ItemTemplate>
                                    <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("ProjectName") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                <ItemTemplate>
                                    <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("ProjectName") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                <ItemTemplate>
                                    <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("ProjectName") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>--%>
            </div>
        </div>
    </div>

</asp:Content>
