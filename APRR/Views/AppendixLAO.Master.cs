using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class AppendixLAO : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                

                if (Session["LoginUserName"] == null)
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {
                        
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        string userid = Session["LoginUserName"].ToString();
                        lblUserName.Text = portalUser.DesignationUI;

                        #region " Last Login Info "
                        UsersBAL objbal = new UsersBAL();
                        DataTable dt = new DataTable();
                        dt = objbal.GetUserLastLoginInfo(userid);
                        //string IsPWDExpiry = "";
                        if (dt.Rows.Count > 0 && !string.IsNullOrEmpty(dt.Rows[0]["Login_Date"].ToString()))
                        {
                            lblLastLoginInfo.Text = dt.Rows[0]["Login_Date"].ToString().Trim();
                        }
                        else
                        {
                            lblLastLoginInfo.Text = "";
                        }

                        #endregion





                    }

                }

            }
            catch (Exception)
            {

                throw;
            }





        }
    }
}