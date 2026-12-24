using APRR.Utillities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class FormA1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {

                    //if (Request.QueryString["t"] != "")
                    //{

                    if (Request != null && Request.QueryString["?enc"] != null)
                    {
                        string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                        string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                        string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                        if (QueryStringparameters != null)
                        {
                            string[] ary = QueryStringparameters[0].Split('|');
                            if (ary != null && ary.Length > 0)
                            {
                                string ReqisitionNo = ary[0];
                                string ProjectID = ary[1];
                                string ProjectName = ary[2];

                                lblProjectName.Text = ProjectName;
                            }
                        }

                    }






                        //string [] ary = Request.QueryString["t"].Split('|');
                        //if (ary!=null && ary.Length>0)
                        //{
                        //    string ReqisitionNo = ary[0];
                        //    string ProjectID = ary[1];
                        //    string ProjectName = ary[2];

                        //    lblProjectName.Text = ProjectName;
                        //}
                    //}
                }

            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}