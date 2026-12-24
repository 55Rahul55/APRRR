using APRR.Utillities;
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
    public partial class ChangePassword : System.Web.UI.Page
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
                            Result = TAction.InsertBrowserDetails(Type, browsername, version, IPAddress.Trim(), Platform, formurl, "ChangePassword");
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
        protected void btnUpdate_Click(object sender, EventArgs e)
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
                            string UserID = portalUser.UserID;//Convert.ToString(Session["LoginUserName"]);  //.ToString();//txtMobileNo.Text;
                            string dbPassword = portalUser.Password.ToUpper();// dtUserDetails.Rows[0]["password"].ToString();
                            string oldPassword = System.Web.Security.FormsAuthentication.HashPasswordForStoringInConfigFile(txtCurrentPassword.Text, "md5");
                            string newPasswordEnc = System.Web.Security.FormsAuthentication.HashPasswordForStoringInConfigFile(txtNewPassword.Text, "md5");
                            if (this.txtCaptchaCode.Text.ToUpper() == captchac)
                            {
                                if (dbPassword == oldPassword)
                                {
                                    //string result;
                                    //result = objUsersBal.UpdatePasswordDetails(UserID, newPasswordEnc.ToLower());
                                    bool result = objUsersBal.UpdatePasswordDetails(UserID, newPasswordEnc.ToLower());
                                    if (result == true)
                                    {
                                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                            title: 'Success!',
                            text: 'Password Changed Successfully',
                            icon: 'success'

                        }).then((value) => {
                            window.location ='/APRR/Views/Login.aspx';
                        });", true);

                                        return;
                                    }
                                }
                                else
                                {
                                    txtCaptchaCode.Text = "";
                                    txtConfirmPassword.Text = "";
                                    txtNewPassword.Text = "";
                                    txtCurrentPassword.Text = "";
                                    ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('Please Enter Valid Old Password')", true);
                                    return;

                                }
                            }
                            else
                            {
                                txtCaptchaCode.Text = "";
                                // ErrorMessage.Text = "Please Enter Correct Captcha";
                                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('Please Enter Correct Captcha')", true);
                                return;
                            }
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
                    //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Please Enter Correct Captcha2');", true);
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