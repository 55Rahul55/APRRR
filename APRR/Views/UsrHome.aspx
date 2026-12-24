<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="UsrHome.aspx.cs" Inherits="APRR.Views.UsrHome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="../assets/js/jquery.3.6.0.min.js"></script>
    <script src="../assets/js/jquery.min.js"></script>
    <script type="text/javascript">
       /* $(document).ready(function () {
            if (+localStorage.tabCount > 0)
                alert("Already Open");
            else
                localStorage.tabCount = 0;

            localStorage.tabCount = +localStorage.tabCount + 1;
            window.onunload = function () {
                localStorage.tabCount = +localStorage.tabCount - 1;
            }
          
        });*/
        
        //function pageLoad() {
        //    //alert("PageLoad");
        //    debugger;
        //    sessionStorage.setItem('status', 'loggedIn');
        //}

        //$(window).on("blur focus", function (e) {
        //    debugger;
        //    //  alert("Ready");
        //    if (sessionStorage.getItem('status') != null) {
        //        window.location.href = "/APRR/Views/Login.aspx";
        //        return false;
        //    }
        //    else {

        //    }
        //});
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server" onload="return pageLoad();">
    <section class="contact-box" style="">
        <div class="container">
            <div class="d-flex justify-content-center aligin-items-center">
                <div class="text-center mt-5">
                    <%--<img src="../assets/images/hands.png" />--%>
                    <img src="../assets/images/APRR-Welcome1.jpg" />
                    <%--<h1><b>Welcome</b></h1>--%>
                </div>
            </div>
            <div class="row" style="display: none;">
                <p>asdfjaa;skdjf;ksdjf</p>
                <p>asdfjaa;skdjf;ksdjf</p>
                <p>asdfjaa;skdjf;ksdjf</p>
                <p>asdfjaa;skdjf;ksdjf</p>
                <p>asdfjaa;skdjf;ksdjf</p>
                <p>asdfjaa;skdjf;ksdjf</p>
                <p>asdfjaa;skdjf;ksdjf</p>
                <p>asdfjaa;skdjf;ksdjf</p>
                <p>asdfjaa;skdjf;ksdjf</p>
                <p>asdfjaa;skdjf;ksdjf</p>
                <p>asdfjaa;skdjf;ksdjf</p>
                <p>asdfjaa;skdjf;ksdjf</p>
            </div>
        </div>        
    </section>
    <%--<div class="d-flex justify-content-center aligin-items-center">
            <img src="../assets/images/hands.png" />
        </div>--%>
</asp:Content>
