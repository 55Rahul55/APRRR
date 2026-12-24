using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace APRR.Views
{
    public partial class ViewRegDetailsDocs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                   
                    if (Session["PortalUser"] == null)
                    {
                        if (Request != null && Request.QueryString["?enc"] != null)
                        {
                            string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                            string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                            string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                            if (QueryStringparameters != null && QueryStringparameters.Length > 0)
                            {
                                //string ReachID = QueryStringparameters[0];
                                //string IndentID = QueryStringparameters[1];

                                string fpath = QueryStringparameters[0];// dtAG.Rows[0]["Accurate_Extent_Filepath"].ToString().Trim();

                                //string fpath = "F:" + dbpath.Substring(18);
                                //Response.Write(fpath);
                                //string fpath = "F:\\APRRDOCS\\Appendix1\\" + ProjectID + "\\"++"\\.pdf";  //F:\APRRDOCS\Appendix1\CRR00001\Agriculture
                                iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + fpath);
                            }
                        }

                    }
                    else
                    {
                        if (Request != null && Request.QueryString["?enc"] != null)
                        {
                            string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                            string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                            string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                            if (QueryStringparameters != null && QueryStringparameters.Length > 0)
                            {
                                //string ReachID = QueryStringparameters[0];
                                //string IndentID = QueryStringparameters[1];

                                string fpath = QueryStringparameters[0];// dtAG.Rows[0]["Accurate_Extent_Filepath"].ToString().Trim();

                                //string fpath = "F:" + dbpath.Substring(18);
                                //Response.Write(fpath);
                                //string fpath = "F:\\APRRDOCS\\Appendix1\\" + ProjectID + "\\"++"\\.pdf";  //F:\APRRDOCS\Appendix1\CRR00001\Agriculture
                                iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + fpath);
                            }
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
}