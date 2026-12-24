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
    public partial class ChangePWD : System.Web.UI.Page
    {
        string UserID = string.Empty;
        string Dbpassword = string.Empty;
        
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "alert('Your password has expired.Please change it.');", true);
                string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                if (QueryStringparameters != null)
                {
                    UserID = QueryStringparameters[0].Split('=')[1].ToString().Trim();
                    Dbpassword = QueryStringparameters[1].Split('=')[1].ToString().Trim();
                    hfUserid.Value = UserID;
                    hfDBPassword.Value = Dbpassword;
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {

                if (Session["PWDCaptchaImageText"] != null)
                {
                    string captchac = Session["PWDCaptchaImageText"].ToString().ToUpper();
                    UsersBAL objUsersBal = new UsersBAL();
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    string UserID = hfUserid.Value;//Convert.ToString(Session["LoginUserName"]);  //.ToString();//txtMobileNo.Text;
                    string dbPassword = hfDBPassword.Value.ToUpper(); ; 
                    //string dbPassword = portalUser.Password.ToUpper();// dtUserDetails.Rows[0]["password"].ToString();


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
                        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('Please Enter Correct Captcha')", true);
                        return;
                    }
                }
                else
                {
                    txtCaptchaCode.Text = "";
                    ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('Please Enter Correct Captcha')", true);
                    return;
                }
                //}
                //else
                //{
                //    txtCaptchaCode.Text = "";
                //    txtConfirmPassword.Text = "";
                //    txtNewPassword.Text = "";
                //    txtCurrentPassword.Text = "";
                //    ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('Please Enter Valid Old Password')", true);
                //    return;

                //}
            }

            catch (Exception)
            {

                throw;
            }
        }
    }
}