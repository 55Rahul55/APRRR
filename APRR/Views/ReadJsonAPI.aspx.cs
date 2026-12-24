using System;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Script.Serialization;
using System.Net;
using System.Data;
using System.Reflection;

namespace APRR.Views
{
    public partial class ReadJsonAPI : System.Web.UI.Page
    {
     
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
                    if (!IsPostBack)
                    {
                        ReadDataFromWebAPI();
                    }

               
                }

            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }


        public class sameparams
        {
            public string Status { get; set; }

            public string Code { get; set; }

            public string MSG { get; set; }

            public DataTable dt_result { get; set; }
        }
        private void ReadDataFromWebAPI()
        {
            try
            {
                var serilizerobj = new javascriptSerializer();
                serilizerobj.MaxJsonLength = Int32.MaxValue;

                ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls | (SecurityProtocolType)768
                    | (SecurityProtocolType)3072 | SecurityProtocolType.Ssl3;



                HttpWebRequest webRequest;

                webRequest = (HttpWebRequest)WebRequest.Create("https://uat-apcrda.aptonline.in:8443/APRR_WebApi/APRRPackages/Get_Cattle_Mstr");

                webRequest.Method = "GET";
                webRequest.ContentType = "application/json";

                webRequest.Credentials = new NetworkCredential("ApR&R", "ApR&R$#");

                using (Stream requestStream = webRequest.GetRequestStream())
                {
                    requestStream.Close();

                }
                using (WebResponse response = webRequest.GetResponse())
                {
                    using (Stream responseStream = response.GetResponseStream())
                    {
                        StreamReader rdr = new StreamReader(responseStream, Encoding.UTF8);
                        String Json = rdr.ReadToEnd();

                        if (Json.Length > 0)
                        {
                            // List<sameparams> obj_samelistList = (List<sameparams>)serilizerobj.Deserialize<List<sameparams>>(Json);
                            sameparams obparams = new System.Web.Script.Serialization.JavaScriptSerializer().Deserialize<sameparams>(Json);
                            DataTable obj_samelistList = obparams.dt_result;
                            if (obj_samelistList != null)
                            {
                                if (obj_samelistList.Rows.Count > 0)
                                //if(obj_samelistList.Count > 0)
                                {
                                    // DataTable dt_sameList = ListToDataTable(obj_samelistList);
                                    DataTable dt_sameList = (obj_samelistList);
                                    if (dt_sameList.Rows.Count > 0)
                                    {
                                        DataTable dt_result = (dt_sameList);
                                        if (dt_result.Rows.Count > 0)
                                        {
                                            ddlSameList.DataSource = dt_sameList;
                                            ddlSameList.DataTextField = "CattleName";
                                            ddlSameList.DataValueField = "CattleID";
                                            ddlSameList.DataBind();
                                        }


                                        else
                                        {
                                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Inserted Failed','Data not inserted ','Error');", true);
                                        }

                                        //  string msg = dt_result.Rows[0]["Msg"].ToString().Trim();



                                    }



                                    else
                                    {
                                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed',' list not converting to datatable','Error');", true);
                                    }
                                }
                                else ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed',' Response is empty list','Error');", true);
                            }
                        }



                        else
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed',' Response is null','Error');", true);

                        }
                    }//res

                }//req

            }

            catch (Exception ex)
            {

                ex.Message.ToString();
            }

        }
    }
}