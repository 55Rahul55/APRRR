using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class ResetPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (Session["PortalUser"] == null)
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {
                        #region " Browser History "
                        HttpBrowserCapabilities getbrowser = Request.Browser;
                        try
                        {
                            string Type = getbrowser.Type;
                            string browsername = getbrowser.Browser;
                            string version = getbrowser.Version;
                            string Platform = getbrowser.Platform;
                            string formurl = HttpContext.Current.Request.Url.AbsoluteUri;
                            HttpRequest request = base.Request;
                            string IPAddress = request.UserHostAddress;

                            bool Result = false;
                            BrowserHistoryBAL TAction = new BrowserHistoryBAL();
                            Result = TAction.InsertBrowserDetails(Type, browsername, version, IPAddress.Trim(), Platform, formurl, "ResetPassword");
                        }
                        catch (Exception ex)
                        {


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
        protected void btnReset_Click(object sender, EventArgs e)
        {

            try
            {
                if (Session["CaptchaImageText"] != null)
                {
                    string captchac = Session["CaptchaImageText"].ToString().ToUpper();
                    try
                    {
                        UsersBAL objUsersBal = new UsersBAL();
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        if (portalUser != null)
                        {
                            string result = objUsersBal.ResetPassword(txtUserID.Text.Trim());
                            if (result == "1")
                            {
                               

                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success!','Password Reset Successfully for " + txtUserID.Text.ToUpper() + " ','success');", true);
                                txtUserID.Text = "";
                                txtCaptchaCode.Text = "";
                            }
                            else if (result == "2")
                            {
                                txtCaptchaCode.Text = "";
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Enter User ID Not Found, Please Enter Correct User ID','error');", true);
                                
                            }
                            else
                            {
                                txtCaptchaCode.Text = "";
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Unable to Reset Password','error');", true);

                            }
                        }
                        else
                        {
                            txtCaptchaCode.Text = "";
                            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('Please Enter Correct Captcha')", true);
                            return;
                        }

                    }
                    catch (Exception)
                    {

                        throw;
                    }
                }
                else
                {
                    txtCaptchaCode.Text = "";
                    ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('Please Enter Correct Captcha')", true);
                    return;
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }


    }
}
