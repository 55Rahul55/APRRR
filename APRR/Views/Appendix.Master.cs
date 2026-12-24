using APRR.Utillities;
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
    public partial class Appendix : System.Web.UI.MasterPage
    {
        MenuBAL wbal = new MenuBAL();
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
                    #region " Concurrent Login User Check "

                    UsersBAL objbal = new UsersBAL();
                    string seessionid = this.Session.SessionID;
                    string userid = Session["LoginUserName"].ToString();
                    DataTable dtStatus = objbal.GetUserLoginStatus(userid.Trim(), seessionid.Trim());

                    if (dtStatus.Rows.Count > 0)
                    {
                        if (dtStatus.Rows[0]["Login_Status"].ToString().Trim() == "N")
                        {
                            //Response.Redirect("/APRR/Views/Login.aspx");
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Error!',
                            text: 'Your session is currently active in another browser / system. Please try logging in again.',
                            icon: 'error'

                            }).then((value) => {
                                window.location ='/APRR/Views/Login.aspx';
                            });", true);
                        }
                    }

                    #endregion
                    if (!IsPostBack)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //string userid = Session["LoginUserName"].ToString();
                        // lbluser.Text = portalUser.UserID;
                        //UserRole = portalUser.RoleID.ToString();
                        string ispasswordFlag = (string)HttpContext.Current.Session["IscHPWD"].ToString();

                        lblUserName.Text = portalUser.DesignationUI;

                        #region " Last Login Info "
                        //UsersBAL objbal = new UsersBAL();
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
                        //if (Request.QueryString["?enc"] != null)
                        //{
                        //    //Session["Apptype"] = "O";
                        //    string Appnp = Session["Appno"].ToString();
                        //    Hyap1A.NavigateUrl = "~/Views/Appendix1.aspx?" + QStringEncDecrypt.Encrypt("apendix=" + Appnp);
                        //    Hyap1b.NavigateUrl = "~/Views/Appendix1NonAgriculture.aspx?" + QStringEncDecrypt.Encrypt("apendix=" + Appnp);
                        //    Hyap2.NavigateUrl = "~/Views/Appendix2.aspx?" + QStringEncDecrypt.Encrypt("apendix=" + Appnp);
                        //    Hyap3.NavigateUrl = "~/Views/Appendix3.aspx?" + QStringEncDecrypt.Encrypt("apendix=" + Appnp);
                        //}
                        //else
                        //{
                        //    Session.Remove("AppNo");
                        //    Session["Apptype"] = "N";
                        //    Hyap1A.NavigateUrl = "~/Views/Appendix1.aspx";
                        //    Hyap1b.NavigateUrl = "~/Views/Appendix1NonAgriculture.aspx";
                        //    Hyap2.NavigateUrl = "~/Views/Appendix2.aspx";
                        //    Hyap3.NavigateUrl = "~/Views/Appendix3.aspx";
                        //}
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