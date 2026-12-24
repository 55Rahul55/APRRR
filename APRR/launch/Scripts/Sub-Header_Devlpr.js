//var username = '<%=Session["Username"]%>';
//alert(username);
document.write(
"<table width='1002' border='0' align='center' cellspacing='0' cellpadding='0'>" +
	"<tr>" +
    "<td>" +
      "<table width='100%' border='0' cellspacing='0' cellpadding='0'>" +
          "<tr>" +
            "<td colspan='2' style='background-image:url(/NREDCAP/Images/top-tab.jpg); background-repeat:repeat-x; background-position:top; text-align:left; height:35px;'>" +
                "<div id='myslidemenu' class='jqueryslidemenu'>" +
						"<ul>" +
							"<LI> <a href='/NREDCAP/UserInterface/Developer/Home.aspx' class='top-lnk'>Home</a>" +                                           
                            "<LI> <a href='#' class='top-lnk'>Project Application</a>" +
                                "<ul>" +
							"<LI> <a href='/NREDCAP/UserInterface/Developer/SolarPowerRegistration.aspx' class='top-lnk'>Solar Power</a>" +
                            "<LI> <a href='/NREDCAP/UserInterface/Developer/WindApplicationForm.aspx' class='top-lnk'>Wind Power</a>" +
                           
                        "</ul>" +
                         "<LI> <a href='/NREDCAP/UserInterface/Portal/ChangePassword.aspx' class='top-lnk'>Change Password</a>" +
                          "<LI> <a href='/NREDCAP/UserInterface/Logout.aspx' class='top-lnk'>Logout</a>" +
                            "</LI>" +
                        "</ul>" +
                    "</div>" +
            "</td>" +
              "<td colspan='2' style='background-image:url(/NREDCAP/Images/top-tab.jpg); background-repeat:repeat-x; background-position:top; text-align:right; height:35px;'>" +


//                 username+


            "</td>" +
          "</tr>" +
        "</table>" +
    "</td>" +
  "</tr>" +
"</table>"
);

