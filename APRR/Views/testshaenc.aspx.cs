using System;
using System.Data;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Security.Cryptography;
using DAL;

namespace APRR.Views
{
    public partial class testshaenc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnsave_Click(object sender, EventArgs e)
        {

            //string hashtxt = GetencText(txtaadhaar.Text);
            string hashtxt = Sha256ENC.Value;
            TokenEncryDAL obj = new TokenEncryDAL();
            DataTable dt = obj.Inserthash(txtaadhaar.Text, hashtxt);
            if (dt.Rows[0]["ID"].ToString() == "1")
            {
                lblmsg.Text = "success";
                //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Saved!','Submitted Successfully','success');", true);
                //return;
            }
             
                
            else
            {
                lblmsg.Text = "fail";
                //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed','Data Insertion Failed','Error');", true);
                //return;
            }
                
        }

        public static string GetencText(string txt)
        {
            byte[] bytes = Encoding.UTF8.GetBytes(txt);
            SHA256Managed hashstring = new SHA256Managed();
        
            byte[] hash = hashstring.ComputeHash(bytes);
            string Hstring = string.Empty;

            foreach (byte x in hash)
            {
                Hstring += String.Format("{0:x2}", x);
            }
            return Hstring;
        }


    }
}