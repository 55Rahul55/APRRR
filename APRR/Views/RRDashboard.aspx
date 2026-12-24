<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RRDashboard.aspx.cs" Inherits="APRR.Views.RRDashboard"  %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="keywords" content="" />
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <link rel="stylesheet" href="/APRR/assets/css/all.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/flaticon.css" />
    <link rel="stylesheet" href="/APRR/assets/css/animate.min.css" />
    <script src="../assets/js/ValidationJScript.js"></script>
    <link href="/APRR/assets/DataTables/datatables.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="/APRR/assets/css/buttons.dataTables.min.css" />
    <%--<link rel="stylesheet" href="/APRR/assets/css/bootstrap.min.css" />--%>
    <link href="/APRR/assets/bootstrap/bootstrap.min.css" rel="stylesheet" />
    <link href="../assets/assets/libs/sweetalert2/sweetalert2.min.css" rel="stylesheet" />
    <script src="../assets/assets/libs/spectrum-colorpicker2/sweetalert2.min.js"></script>
    <link rel="stylesheet" href="/APRR/assets/css/jquery.fancybox.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/perfect-scrollbar.css" />
    <script src="../assets/assets/libs/spectrum-colorpicker2/SwalContent.js"></script>
    <link rel="stylesheet" href="/APRR/assets/css/slick.css" />
    <link rel="stylesheet" href="/APRR/assets/css/style.css" />
    <link rel="stylesheet" href="/APRR/assets/css/responsive.css" />
    <link rel="stylesheet" href="/APRR/assets/css/color.css" />

    <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <link href="../assets/css/latest-style.css" rel="stylesheet" />


    <style>
        .pull-right1 {
            position: relative;
            left: 96%;
            bottom: 15px;
            height: 0px;
            /* -webkit-transform:rotate(270deg);
        transform:rotate(270deg)*/
        }
    </style>


    <style>
        .form-label {
            font-weight: bold;
        }

        .form-control {
            margin-bottom: 20px;
        }

        .form-label {
            font-weight: 600;
            font-size: 14px;
        }

        #fileproject {
            margin-bottom: 5px !important;
        }

        #txtotp {
            margin-bottom: 0px !important;
        }
    </style>

    <style>
        .formmainheading {
            font-size: 12px;
            padding: 6px 10px;
            border-radius: 40px;
            margin: 0px 12px;
            display: inline-block;
        }
    </style>

    <style>
        /*header {
            height: 150px;
        }*/

        .contacts {
            text-align: center;
            color: #fff;
            margin: 10px 0px;
            background: #003f6f;
            margin-top: 50px !important;
        }

        .card table tr td:first-child, .card table tr td:last-child {
            text-align: center;
        }

        .card table thead {
            color: #fff;
            background: #003f6f;
        }

        body {
            min-height: 100vh;
        }
    </style>
    <style>
        /*only for before login css requiring body*/
        .header-right-btns > ul > li:hover > a {
            color: #fff !important;
        }

        @media (min-width: 968px) {

            .header-right-btns.headertoggle {
                display: flex !important;
                gap: 40px;
            }

                .header-right-btns.headertoggle > ul.list-unstyled {
                    background-color: #ff5e15;
                    padding: 0px 10px;
                    border-radius: 40px;
                }

                .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children a {
                    color: #fff;
                    line-height: 30px;
                    font-weight: 400;
                }

                .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children ul {
                    min-width: 250px !important;
                }
        }

        @media (max-width: 768px) {
            .header-right-btns.headertoggle {
                display: flex !important;
            }
        }

        @media (max-width: 968px) {
            .header-right-btns.headertoggle {
                display: block;
                gap: 40px;
            }

                .header-right-btns.headertoggle ul.list-unstyled {
                    background-color: #ff5e15;
                    padding: 0px 5px;
                    border-radius: 40px;
                }

                    .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children a {
                        color: #fff;
                        line-height: 30px;
                        font-weight: 400;
                    }

                    .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children ul {
                        min-width: 250px !important;
                    }
        }
    </style>
    <style>
        .table-striped > tbody > tr:nth-of-type(odd) > * {
            background-color: #f5f5f5 !important;
        }

        .table-striped > tbody > tr:nth-of-type(even) > * {
            background-color: rgba(0,0, 0, 0.075) !important;
        }
    </style>
    <style>
        .para {
            word-break: break-all;
        }

        .form-control {
            background-color: transparent;
        }

        header .menu-wrap {
            background-image: linear-gradient(90deg, rgba(0, 63, 111) 36%,rgba(75, 209, 80)) 100%);
        }

        .solutions-list > li > h4 {
            color: #fff;
        }

        @media (min-width: 768px) {
            .logo {
                min-height: 50px;
            }
        }

        @media (min-width: 769px) {
            .logo {
                min-height: 115px;
            }
        }

        @media(max-width:480px) {
            .left-img {
                width: 50% !important;
            }

            .right-img {
                width: 50% !important;
            }
        }

        p {
            text-align: justify;
            text-justify: inter-word;
        }

        @media screen and (max-width:968px) {
            .menu-wrap {
                padding: 23px !important;
                margin-top: 0px !important;
            }

            nav .list-unstyled {
                z-index: 1111;
            }
        }
    </style>
    <style>
        /*only for before login css requiring body*/
        .header-right-btns > ul > li:hover > a {
            color: #fff !important;
        }

        @media (min-width: 968px) {

            .header-right-btns.headertoggle {
                display: flex !important;
                gap: 40px;
            }

                .header-right-btns.headertoggle > ul.list-unstyled {
                    background-color: #ff5e15;
                    padding: 0px 10px;
                    border-radius: 40px;
                }

                .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children a {
                    color: #fff;
                    line-height: 30px;
                    font-weight: 400;
                }

                .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children ul {
                    min-width: 250px !important;
                }
        }

        @media (max-width: 768px) {
            .header-right-btns.headertoggle {
                display: flex !important;
            }
        }

        @media (max-width: 968px) {
            .header-right-btns.headertoggle {
                display: block;
                gap: 40px;
            }

                .header-right-btns.headertoggle ul.list-unstyled {
                    background-color: #ff5e15;
                    padding: 0px 5px;
                    border-radius: 40px;
                }

                    .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children a {
                        color: #fff;
                        line-height: 30px;
                        font-weight: 400;
                    }

                    .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children ul {
                        min-width: 250px !important;
                    }
        }

        .grid_temp {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
        }

            .grid_temp table {
                /*background: linear-gradient(90deg, #68b1ff 0%, #2c90fd 101.95%);*/
                /*background: linear-gradient(90deg, #92c7ff 0%, #4ba1ff 101.95%);*/
                padding: 10px;
                margin: 10px;
                box-shadow: 0px 0px 10px #bbbbbb;
                border-radius: 5px;
               
            }
            table thead tr:first-child{
                background:#003f6f;
            }

                .grid_temp table tr td:first-child {
                    padding: 15px;
                    text-align: start;
                }

                .grid_temp table tr td:nth-child(2) {
                    text-align: end;
                    padding: 15px;
                }

                .grid_temp table tr td a {
                    color: #003f6f;
                    font-weight: 600;
                    background:#c3c3c3;
                    padding:4px 16px;
                    border-radius:30px;
                }

        .formlabel {
            width: 42%;
            margin-top: 6px;
            font-size: 16px;
            font-weight:700;
        }

        .mainfooter {
            display: none;
        }

        #grdhabitationgrid_filter {
            margin-right: 55px;
        }
    </style>

    <script>
        function SetScroll(){

            //$("#divhabgrid")
            debugger;
            //alert("Hi");
            //const element = document.getElementById("divhabgrid");
            
            setTimeout(function () {
                //$("#btnLogin").focus();
                document.getElementById("divhabgrid").scrollIntoView();
            }, 500)
            //alert("Hi after");
        }
    </script>




</head>

<body>
    <form id="form1" runat="server">

        <div>

            <main>
                <script src="/APRR/assets/js/header.js"></script>
                <asp:HiddenField ID="distid" runat="server" />
                <asp:HiddenField ID="manid" runat="server" />
                <asp:HiddenField ID="habitation" runat="server" />
                <asp:ScriptManager ID="ScriptManager1" runat="server">
                </asp:ScriptManager>
                <asp:UpdatePanel ID="up1" runat="server" class="container">
                    <ContentTemplate>
                        <section <%--style="background: url('../assets/images/login_bg.jpg')"--%>>
                            <div class="container">
                                <div class="registrationform">
                                    <div>
                                        <h4 style="background: #245076; color: #fff !important; text-align: center; padding: 5px; border-radius: 5px">Rehabilitation and Resettlement</h4>
                                    </div>
                                    <div class="row" style="margin: 0;">
                                        <div class="col-xs-12 col-sm-4 col-md-3">
                                        </div>
                                        <div class="col-xs-12 col-sm-4 col-md-5 d-flex">
                                            <label class="formlabel">Project Name <span style="color: red">*</span> :</label>

                                            <asp:DropDownList ID="ddlprojectname" runat="server" CssClass="form-control" Style="font-size: 15px">
                                                <asp:ListItem Value="CRR00002" Text="Polavaram Irrigation Project"></asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                        <div class="col-xs-12 col-sm-4 col-md-1">
                                            <asp:Button ID="btngetdetails" runat="server" OnClick="btngetdetails_Click" CssClass="btn btn-primary" Text="Get Details" />
                                        </div>
                                        <div class="col-xs-12 col-sm-4 col-md-2" style="text-align: center">
                                            <a href="DashboardMenu.aspx" class="btn btn-primary"><i class="fa fa-arrow-left" aria-hidden="true">&nbsp Back</i></a>

                                        </div>
                                    </div>

                                    <%--</div>--%>


                                    <div>
                                        <h5 style="background: #003f6f; color: #fff; padding: 5px 15px; width: 12%; text-align: center; border-radius: 20px; display: inline-block;">PDF'S</h5>
                                    </div>


                                    <div class="grid_temp">
                                        <asp:Repeater ID="Repeater1" runat="server">
                                            <ItemTemplate>

                                                <table>
                                                    <tr>
                                                        <td>
                                                            <asp:Label ID="lblname" runat="server">Total PDF's</asp:Label>
                                                        </td>
                                                        <td>
                                                            <%#DataBinder.Eval(Container.DataItem,"Total_PDF_Count") %>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </div>

                                    <div>
                                        <h5 style="background: #003f6f; color: #fff; padding: 5px 15px; border-radius: 20px; width: 12%; text-align: center; display: inline-block;">Districts</h5>
                                    </div>


                                    <div class="grid_temp">
                                        <asp:Repeater ID="rpt1" runat="server" OnItemCommand="rpt1_ItemCommand">
                                            <ItemTemplate>
                                                <%--DISTRICTID	DistName	PDF_Count--%>
                                                <table>
                                                    <tr>
                                                        <td>
                                                            <asp:Label ID="lbldistid" runat="server" Visible="false" Text='<%# Eval("DISTRICTID")%>'></asp:Label>
                                                            <asp:LinkButton ID="lnk1" runat="server" Text='<%# Eval("DistName")%>' CommandName="district" CommandArgument='<%# Eval("DISTRICTID")%>'></asp:LinkButton>
                                                        </td>
                                                        <td>
                                                            <%#DataBinder.Eval(Container.DataItem,"PDF_Count") %>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </div>

                                    <div>
                                        <h5 id="mandals" runat="server" style="background:#003f6f; color: #fff; padding: 5px 15px; width: 12%; text-align: center; border-radius: 20px; display: inline-block;">Mandals</h5>
                                    </div>


                                    <div class="grid_temp">
                                        <asp:Repeater ID="Repeater2" runat="server" OnItemCommand="Repeater2_ItemCommand">
                                            <ItemTemplate>
                                                <%--DISTRICTID	DistName	MANDALID	MandalName	PDF_Count--%>
                                                <table>
                                                    <tr>
                                                        <td>
                                                            <asp:Label ID="lbldistid" runat="server" Visible="false" Text='<%# Eval("DISTRICTID")%>'></asp:Label>
                                                            <asp:Label ID="lblmanid" runat="server" Visible="false" Text='<%# Eval("MANDALID")%>'></asp:Label>
                                                            <asp:LinkButton ID="lnk1" runat="server" Text='<%# Eval("MandalName")%>' CommandName="mandal" CommandArgument='<%# Eval("DISTRICTID") + "," + Eval("MANDALID")+ "," + Eval("MandalName") %>'></asp:LinkButton>
                                                        </td>
                                                        <td>
                                                            <%#DataBinder.Eval(Container.DataItem,"PDF_Count") %>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </div>

                                    <div>
                                        <h5 id="habitations" runat="server" style="background: #003f6f; color: #fff; padding: 5px 15px; border-radius: 20px; display: inline-block;">Habitations</h5>
                                    </div>


                                    <div class="grid_temp">
                                        <asp:Repeater ID="Repeater3" runat="server" OnItemCommand="Repeater3_ItemCommand">
                                            <ItemTemplate>
                                                <%--DISTRICTID	DistName	MANDALID	MandalName	HABITATION_NAME	PDF_Count--%>
                                                <table>
                                                    <tr>
                                                        <td>
                                                            <asp:Label ID="lbldistid" runat="server" Visible="false" Text='<%# Eval("DISTRICTID")%>'></asp:Label>
                                                            <asp:Label ID="lblmanid" runat="server" Visible="false" Text='<%# Eval("MANDALID")%>'></asp:Label>
                                                            <asp:LinkButton ID="lnk1" runat="server" Text='<%# Eval("HABITATION_NAME")%>' CommandName="Habitation" CommandArgument='<%# Eval("DISTRICTID") + "," + Eval("MANDALID")+ "," + Eval("HABITATION_NAME") %>'></asp:LinkButton>
                                                        </td>
                                                        <td>
                                                            <%#DataBinder.Eval(Container.DataItem,"PDF_Count") %>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </div>
                                    <br />
                                    <div id="divhabgrid" runat="server" visible="false" style="width: 100%; position: relative; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
                                        <%--<asp:ImageButton ID="btnexcel" runat="server" CssClass="btn btn-primary" ImageUrl="~/assets/images/ExcelICon2.png" src="../assets/images/Excel_icon.png" OnClick="btnexcel_Click" />--%>
                                        <%--<asp:img ID="btnexcel" runat="server" CssClass="btn btn-primary" Text="Download" OnClick="btnexcel_Click"  />--%>
                                        <div id="btnImage1" class="" style="position: relative; top:38px">
                                                            <asp:ImageButton ID="btnexcel" ImageUrl="~/assets/images/Excel_icon.png" OnClick="btnexcel_Click" runat="server" ToolTip="Click Here Download Excel" Width="45px" Height="45px" Style="position: absolute; bottom: 0; right: 0; z-index:3;" />
                                                        </div>
                                        
                                        
                                        <asp:GridView ID="grdhabitationgrid" ShowHeaderWhenEmpty="true" runat="server" Width="100%"
                                            AutoGenerateColumns="false" OnPreRender="grdhabitationgrid_PreRender" class="table table-bordered table-hover tbldatatable"
                                            HorizontalAlign="Center" Font-Bold="True">

                                            <Columns>

                                                <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="60px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                        <asp:TextBox ID="txtGrid" Visible="false" runat="server"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Name" HeaderStyle-Width="200px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblname" runat="server" Text='<%# Eval("NAME") %>' />
                                                        <%--<a href="#MOVEHERE"></a>--%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Father Name" HeaderStyle-Width="200px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblfatheName" runat="server" Text='<%# Eval("FATHER_NAME") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Colony Name" HeaderStyle-Width="200px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblcolonyname" runat="server" Text='<%# Eval("ColonyName") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Caste" HeaderStyle-Width="200px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblcaste" runat="server" Text='<%# Eval("Caste") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="AADHAR" HeaderStyle-Width="200px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblaadhar" runat="server" Text='<%# Eval("AADHAR") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>



                                            </Columns>
                                        </asp:GridView>
                                    </div>
                                </div>
                            </div>
                        </section>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="Repeater2" />
                        <%--<asp:PostBackTrigger ControlID="Repeater3" />--%>
                        <asp:PostBackTrigger ControlID="btnexcel" />
                    </Triggers>
                </asp:UpdatePanel>
                
                <%--<section>

                </section>--%>
            </main>

            <script src="/APRR/assets/js/footer.js"></script>

        </div>


    </form>
    <%--<script src="../assets/js/jquery.min.js"></script>
    <script src="../assets/js/bootstrap.min.js"></script>--%>
    <script src="../assets/bootstrap/jquery.min.js"></script>
    <script src="/APRR/assets/DataTables/datatables.min.js"></script>
    <script src="/APRR/assets/js/bootstrap.min.js"></script>
    <%--<script src="/APRR/assets/bootstrap/jquery.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>

    <script src="/APRR/assets/js/popper.min.js"></script>
    <script src="/APRR/assets/js/wow.min.js"></script>
    <script src="/APRR/assets/js/counterup.min.js"></script>
    <script src="/APRR/assets/js/jquery.fancybox.min.js"></script>
    <script src="/APRR/assets/js/perfect-scrollbar.min.js"></script>
    <script src="/APRR/assets/js/slick.min.js"></script>
    <script src="/APRR/assets/js/particles.min.js"></script>
    <%--<script src="/APRR/assets/js/particle-int.js"></script>--%>
    <script src="/APRR/Styles/Datatables/jquery.dataTables.min.js"></script>
    <script src="/APRR/assets/js/custom-scripts.js"></script>
    <%--<script src="/APRR/assets/js/main.js"></script>--%>
</body>

<style>
    .contacts {
        text-align: center;
        color: #fff;
        margin: 10px 0px;
        background: #003f6f;
    }

    .card table tr td:first-child, .card table tr td:last-child {
        text-align: center;
    }

    .card table thead {
        color: #fff;
        background: #003f6f;
    }

    body {
        min-height: 100vh;
    }
</style>



<script type="text/javascript">
    $(document).ready(function () {

        $('.tbldatatable').dataTable({
            "oLanguage": {
                "sEmptyTable": "No Records Found"
            },
            bPaginate: true,
            "pageLength": 100,
            "scrollY": 'auto',

        });
    });


</script>

<script type="text/javascript">
    //function scroll()
    //{
    //    const scrollButton = document.getElementById('Repeater3_lnk1_0');
    //    scrollButton.addEventListener('click', (e) => {
    //        e.preventDefault();

    //        window.scrollTo({
    //            top: 10000,
    //            behavior: 'smooth'
    //        });
    //    });
    //}
    const gridTables = document.querySelector('.grid_temp table a');
    gridTables.addEventListener('click', function(e) {
        e.preventDefault();
        console.log('hi');
    });
    
</script>


</html>

