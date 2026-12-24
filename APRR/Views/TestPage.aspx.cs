using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class TestPage : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
        Appendix1Bal objAppendix = new Appendix1Bal();
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                Page.MaintainScrollPositionOnPostBack = true;

                if (!IsPostBack)
                {

                    //string script = "$(document).ready(function () { $('[id*=ContentPlaceHolder1_btnGet]').click(); });";
                    //ClientScript.RegisterStartupScript(this.GetType(), "load", script, true);


                }

            }
            catch (Exception)
            {

                throw;
            }
        }


        protected void btnGet_Click(object sender, EventArgs e)
        {
            try
            {
                // Add Fake Delay to simulate long running process.
                System.Threading.Thread.Sleep(5000);
                Response.Write("Button Clicked");
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}
