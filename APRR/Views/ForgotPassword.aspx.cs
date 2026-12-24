using APRR.Utillities;
using BAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        #region AntiForgery Variables
        private const string AntiXsrfTokenKey = "__AntiXsrfToken";
        private const string AntiXsrfUserNameKey = "__AntiXsrfUserName";
        private string _antiXsrfTokenValue;
        #endregion
        #region For AntiForgery
        protected void Page_Init(object sender, EventArgs e)
        {
            var requestCookie = Request.Cookies[AntiXsrfTokenKey];
            Guid requestCookieGuidValue;

            //If the CSRF cookie is found, parse the token from the cookie.
            if (requestCookie != null && Guid.TryParse(requestCookie.Value, out requestCookieGuidValue))
            {
                _antiXsrfTokenValue = requestCookie.Value;
                Page.ViewStateUserKey = _antiXsrfTokenValue;
            }
            else
            {
                _antiXsrfTokenValue = Guid.NewGuid().ToString("N");

                Page.ViewStateUserKey = _antiXsrfTokenValue;

                var responseCookie = new HttpCookie(AntiXsrfTokenKey)
                {
                    HttpOnly = true,
                    Value = _antiXsrfTokenValue
                };

                if (FormsAuthentication.RequireSSL && Request.IsSecureConnection)
                    responseCookie.Secure = true;
                Response.Cookies.Set(responseCookie);
            }

            Page.PreLoad += AntiForgery_PreLoad;
        }
        #endregion

        protected void AntiForgery_PreLoad(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ViewState[AntiXsrfTokenKey] = Page.ViewStateUserKey;
                ViewState[AntiXsrfUserNameKey] = Context.User.Identity.Name ?? String.Empty;
            }
            else
            {
                if ((string)ViewState[AntiXsrfTokenKey] != _antiXsrfTokenValue || (string)ViewState[AntiXsrfUserNameKey] != (Context.User.Identity.Name ?? String.Empty))
                {
                    throw new InvalidOperationException("Invalid Operation");
                }
            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                //btnResend.Visible = false;
                if (!IsPostBack)
                {
                    divOTP.Visible = false;
                    btnotp.Visible = true;
                }
            }
            catch (Exception ex)
            {

                throw;
            }
            
            
        }



        protected void btnupdate_Click(object sender, EventArgs e)
        {


            try
            {
                UsersBAL objUsersBal = new UsersBAL();
                //  ViewState["OTPForgetPWD"] = "12345";

                //   bool validationflag = false;
                // validationflag = CheckValidations();
                //string CaptchaCode = Convert.ToString(this.Session["CaptchaImageText"]);
                //  btnotp.Visible = true;
                if (Session["CaptchaImageText"]!=null)
                {
                    //if (txtCaptchaCode.Text == CaptchaCode)
                    //{
                    //string Captchatext = Session["CaptchaImageText"] != null ? Session["CaptchaImageText"].ToString() : "";
                    if (Session["CaptchaImageText"].ToString().Trim().ToUpper() == txtCaptchaImgCode.Text.Trim().ToUpper())
                    {

                        //if (txtOTP.Text == "12345")
                        if(ViewState["OTP"]!=null && ViewState["OTP"].ToString().Trim()==txtOTP.Text.Trim())
                        {
                            int result = objUsersBal.UserPasswordReset(txtname.Text.Trim());
                            if (result > 0)
                            {
                                //ViewState["OTPForgetPWD"] = null;
                                //    divOTP.Visible = false;
                                //ScriptManager.RegisterStartupScript(this, GetType(), "myModal", "$('#exampleModal').modal().show();", true);
                                //ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Password Reseted Successfully');", true);
                                //lblMessage.Text = "Password Reseted Successfully";
                                //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Failed to Update Profile Details');", true);
                                //  ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "$('#exampleModal').modal().show(); ", true);
                                //ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "MyFunction()", true);
                                //ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "OpenModalpopup()", true);
                                //ScriptManager.RegisterStartupScript(this, GetType(), "myModal", "ShowModal()", true);
                                ClearValues();
                                //return;

                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", @"Swal.fire({
                                        title: 'Updated!',
                                        text: 'Password reset Successfully',
                                        icon: 'success'
            
                                    }).then((value) => {
                                        window.location ='/APRR/Views/Login.aspx';
                                    });", true);

                            }

                        }
                        else
                        {
                            //int OTPresult=objuserbal.UpdateOTPCount(txtname.Text.Trim());
                            //int OTPPrecount = Convert.ToInt32(ViewState["OTPCount"]);
                            //int OTPNewcount = OTPPrecount + 1;
                            //ViewState["OTPCount"] = OTPNewcount;

                            txtOTP.Focus();
                            //ViewState["OTP"] = null;
                            // lblMessage.Text = "Please Enter valid OTP";
                            ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Please Enter Valid OTP ');", true);
                            return;
                        }
                    }
                    else
                    {

                        txtOTP.Focus();

                        //  lblMessage.Text = "Please Enter valid OTP";
                        ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Please Enter Valid Captcha');", true);
                        return;
                    }
                }


                else
                {

                    txtCaptchaImgCode.Text = "";
                    txtCaptchaImgCode.Focus();
                    //lblMessage.Text = "Captcha Code is not Valid";
                    ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Please Enter Valid Captcha');", true);
                    return;
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        private void ClearValues()
        {
            try
            {
                txtname.Text = "";
                txtmbl.Text = "";
                txtOTP.Text = "";
                txtCaptchaImgCode.Text = "";
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }
        public class UserMobile
        {
            public string MobileNumber { get; set; }
        }


        [WebMethod]
        // [ScriptMethod(UseHttpGet = true)]
        public static List<UserMobile> GetUserMobileNumber(string UserName)
        {
            List<UserMobile> lst = new List<UserMobile>();
            string jsonResult = "";
            try
            {
                UsersBAL bal = new UsersBAL();
                DataTable dtMobile = new DataTable();// bal.GetUser_MobileDetails(UserName);
                if (dtMobile.Rows.Count > 0)
                {
                    foreach (DataRow row in dtMobile.Rows)
                    {
                        UserMobile umobile = new UserMobile();
                        umobile.MobileNumber = row["Phone_No"].ToString();
                        lst.Add(umobile);

                    }

                }
            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
            return lst;
        }

        protected void btnResend_Click(object sender, EventArgs e)
        {
            try
            {
                if (txtmbl.Text != "")
                {
                    Random randonNumber = new Random();
                    string OTP = randonNumber.Next(0, 1000000).ToString("D6");
                    HttpContext.Current.Session["OTP"] = OTP;
                    ViewState["OTP"] = OTP;
                    string msg = string.Format(SMSTemplates.Forgetpwd, OTP);
                    SendSMSService.Sendmessage(msg, txtmbl.Text);
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        protected void txtname_TextChanged(object sender, EventArgs e)
        {
            try
            {
                UsersBAL bal = new UsersBAL();
                DataTable dtMobile = bal.GetUser_MobileDetails(txtname.Text.Trim());
                if (dtMobile.Rows.Count > 0)
                {
                    txtmbl.Text = dtMobile.Rows[0]["Phone_No"].ToString();
                }
            }

            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }

        protected void btnotp_Click(object sender, EventArgs e)
        {
            try
            {
                btnotp.Visible = false;
                divOTP.Visible = true;
                //ScriptManager.RegisterStartupScript(this, GetType(), "AlertCode111", "alert('Hi');", true);
                //ScriptManager.RegisterClientScriptBlock(this.Page, this.GetType(), "script", "alert('Hi');", true);
                if (txtmbl.Text != "")
                {
                    Random randonNumber = new Random();
                    string OTP = randonNumber.Next(0, 1000000).ToString("D6");
                    HttpContext.Current.Session["OTP"] = OTP;
                    ViewState["OTP"] = OTP;
                    string msg = string.Format(SMSTemplates.Forgetpwd, OTP);
                    SendSMSService.Sendmessage(msg, txtmbl.Text);
                }
            }
            catch (Exception ex)
            {

                throw;
            }
           
           
        }

        
    }
}

