using BAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class PasswordUpdate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var decryped = MachineKey.Decode(Request.QueryString["UserName"], MachineKeyProtection.All);
                var decryptedtext = Encoding.UTF8.GetString(decryped);

                txtrefnum.Text = decryptedtext;

            }


        }

        protected void btnupdate_Click(object sender, EventArgs e)
        {
            UsersBAL objuserbal = new UsersBAL();
            //UsersBAL objuserbal = new UsersBAL();
            string userid = txtrefnum.Text.Trim();

            string password = System.Web.Security.FormsAuthentication.HashPasswordForStoringInConfigFile(txtconpassword.Text, "md5");



            int result = objuserbal.Update_User_Details(userid, password);

            if (result > 0)
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Updated Successfully','success');", true);
                txtnewpassword.Text = "";
                txtconpassword.Text = "";
                return;
            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Updation Failed','Error');", true);
                return;
            }

        }
    }
}