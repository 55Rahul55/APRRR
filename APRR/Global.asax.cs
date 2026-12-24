using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.Security;
using System.Web.SessionState;
using System.Web.UI;
using BAL;
using DAL;

namespace APRR
{
    public class Global : System.Web.HttpApplication
    {



        protected void Application_Start(object sender, EventArgs e)
        {

            //  Application["UsersLoggedIn"] = new System.Collections.Generic.List<string>();
        }
        void Application_Error(object sender, EventArgs e)
        {
            // Code that runs when an unhandled error occurs

            //Exception exc = Server.GetLastError().GetBaseException();
            //if (exc is Microsoft.Reporting.WebForms.AspNetSessionExpiredException)
            //{
            //    Server.ClearError();

            //    Response.Redirect("/Views/logout.aspx", true);
            //}


            Exception exc = Server.GetLastError().GetBaseException();
            if (exc is Microsoft.Reporting.WebForms.AspNetSessionExpiredException)
            {
                Server.ClearError();
                //Response.Redirect("MUDAUserinterface/LoginForm.aspx", true);
                Response.Redirect("/APRR/Views/Login.aspx", false);
            }


            Response.TrySkipIisCustomErrors = true;
            Response.Redirect("~/Error.aspx");

        }
        void Session_Start(object sender, EventArgs e)
        {
            // Code that runs when a new session is started

            SessionStateSection sessionState = (SessionStateSection)ConfigurationManager.GetSection("system.web/sessionState");
            string sidCookieName = sessionState.CookieName;

            if (Request.Cookies[sidCookieName] != null)
            {
                HttpCookie sidCookie = Response.Cookies[sidCookieName];
                sidCookie.Value = Session.SessionID;
                sidCookie.HttpOnly = true;
                sidCookie.Secure = true;
                sidCookie.Path = "/";
            }
            Session.Timeout = 30;

        }
        void Session_End(object sender, EventArgs e)
        {
            // Code that runs when a session ends. 
            // Note: The Session_End event is raised only when the sessionstate mode
            // is set to InProc in the Web.config file. If session mode is set to StateServer 
            // or SQLServer, the event is not raised.
            ///////////////     Response.Redirect("/Views/logout.aspx", true);
            //

            Response.Redirect("/APRR/Views/Login.aspx", false);


        }

        protected void Application_PreSendRequestHeaders()
        {
            Response.Headers.Remove("Server");
            Response.Headers.Remove("X-AspNet-Version");
            Response.Headers.Remove("X-AspNetMvc-Version");


        }
        protected void Application_BeginRequest(object sender, EventArgs e)
        {
            var app = sender as HttpApplication;
            if (app != null && app.Context != null)
            {
                app.Context.Response.Headers.Remove("Server");
            }

            // Check if request is for robots.txt
            if (Request.Url.AbsolutePath.ToLower().EndsWith("robots.txt"))
            {
                // Redirect to the main domain (use your actual domain)
                Response.Redirect("/APRR/Views/Home.aspx", true);
            }
        }


        //protected void Application_BeginRequest(object sender, EventArgs e)
        //{
        //    // Check if request is for robots.txt
        //    if (Request.Url.AbsolutePath.ToLower().EndsWith("robots.txt"))
        //    {
        //        // Redirect to the main domain (use your actual domain)
        //        Response.Redirect("https://www.example.com/robots.txt", true);
        //    }
        //}


        /* protected void Session_End(object sender, EventArgs e)
         {
             // NOTE: you might want to call this from the .Logout() method - aswell -, to speed things up
             UsersDAL portalUser = new UsersDAL();
             UsersBAL objbal = new UsersBAL();
             // string userLoggedIn = (String)HttpContext.Current.Session["LoginUserName"];
             string userLoggedIn = Session["UserLoggedIn"] == null ? string.Empty : (string)Session["UserLoggedIn"];
             if (userLoggedIn.Length > 0)
             {
                 System.Collections.Generic.List<string> d = Application["UsersLoggedIn"]
                     as System.Collections.Generic.List<string>;
                 if (d != null)
                 {
                     lock (d)
                     {
                         d.Remove(userLoggedIn);
                     }
                 }
             }
         }*/
        //protected void Application_Start(object sender, EventArgs e)
        //{
        //    //string JQueryVer = "1.7.1";
        //    //ScriptManager.ScriptResourceMapping.AddDefinition("jquery", new ScriptResourceDefinition
        //    //{
        //    //    Path = "~/Scripts/jquery-" + JQueryVer + ".min.js",
        //    //    DebugPath = "~/Scripts/jquery-" + JQueryVer + ".js",
        //    //    CdnPath = "http://ajax.aspnetcdn.com/ajax/jQuery/jquery-" + JQueryVer + ".min.js",
        //    //    CdnDebugPath = "http://ajax.aspnetcdn.com/ajax/jQuery/jquery-" + JQueryVer + ".js",
        //    //    CdnSupportsSecureConnection = true,
        //    //    LoadSuccessExpression = "window.jQuery"
        //    //});
        //  //  Application["UsersLoggedIn"] = new System.Collections.Generic.List<string>();
        //}
    }
}