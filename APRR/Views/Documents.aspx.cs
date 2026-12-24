using APRR.Utillities;
using BAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class Documents : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Appendix1Bal bal = new Appendix1Bal();
            string type = string.Empty,PNID=string.Empty,PID=string.Empty,DDID=string.Empty;string ID = string.Empty, RowID = string.Empty;

            if (Request.QueryString["?enc"] != "")
            {
                string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                string path = QStringEncDecrypt.Decrypt(encryptedqstring);
                if (path.Contains("ID"))
                {
                    string[] QueryStringparameters = path.Split(new char[] { '&' });

                    if (QueryStringparameters != null)
                    {
                        ID = QueryStringparameters[0].Split('=')[1].ToString().Trim();

                        type = QueryStringparameters[1].Split('=')[1].ToString().Trim();
                        if (type.ToUpper() == "PN")
                        {
                            DataSet ds = bal.GetPNDDPATHS(ID, "PN");
                            iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["PNFinal_FilePath"].ToString());

                        }
                        else if  (type.ToUpper() == "DD")
                        {
                          
                            DataSet ds = bal.GetPNDDPATHS(ID, "DD");
                            iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["DDFinal_FilePath"].ToString());
                        }
                       
                        else if (type.ToUpper() == "FormD")
                        {
                            UsersBAL ubal = new UsersBAL();
                           DataTable dt=  ubal.Get_Details_From_D_DOC_File(ID);
                          
                            iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + dt.Rows[0]["FormDDoc_Filepath"].ToString());
                        }
                        else if (type.ToUpper() == "FORMGIII")
                        {
                            UsersBAL ubal = new UsersBAL();
                           

                            iframe1.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ID);
                        }
                    }
                    else
                    {
                        Response.Redirect("/APRR/Views/Login.aspx");
                    }
                  
               
                   
                }
                else
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
            }
        }
    }
}