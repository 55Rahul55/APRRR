using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Net;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;
using System.Web.Script.Serialization;
using System.Web.UI;
using Newtonsoft.Json;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class SameApplication : System.Web.UI.Page
    {


        protected void Page_Load(object sender, EventArgs e)
        {
            GetSameApplication();
        }
        public static DataTable ListToDataTable<T>(List<T> items)
        {
            DataTable dataTable = new DataTable(typeof(T).Name);
            //Get all the properties by using reflection   
            PropertyInfo[] Props = typeof(T).GetProperties(BindingFlags.Public | BindingFlags.Instance);
            foreach (PropertyInfo prop in Props)
            {
                //Setting column names as Property names  
                dataTable.Columns.Add(prop.Name);
            }
            foreach (T item in items)
            {
                var values = new object[Props.Length];
                for (int i = 0; i < Props.Length; i++)
                {

                    values[i] = Props[i].GetValue(item, null);
                }

                dataTable.Rows.Add(values);
            }
        
            return dataTable;
        }
        private void GetSameApplication()
        {
            try
            {
                var serilizerobj = new JavaScriptSerializer();
                serilizerobj.MaxJsonLength = Int32.MaxValue;

                //string JsonVlaues = benid;

                #region webapistart
                //ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 
                //                                    | SecurityProtocolType.Tls11 
                //                                    | SecurityProtocolType.Tls 
                //                                    | (SecurityProtocolType)768 
                //                                    | (SecurityProtocolType)3072;

                ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls | (SecurityProtocolType)768
                    | (SecurityProtocolType)3072 | SecurityProtocolType.Ssl3;





                HttpWebRequest webRequest;
                //   string requestparameters = JsonVlaues;


                webRequest = (HttpWebRequest)WebRequest.Create("https://uat-apcrda.aptonline.in:8443/APRR_WebApi/APRRPackages/Get_Cattle_Mstr");




                webRequest.Method = "GET";
                webRequest.ContentType = "application/json";
                //   byte[] bytearray = Encoding.UTF8.GetBytes(requestparameters);
                //   webRequest.ContentLength = bytearray.Length;
                //  webRequest.KeepAlive = true;
                webRequest.Credentials = new NetworkCredential("ApR&R", "ApR&R$#");
                //using (Stream requestStream = webRequest.GetRequestStream())
                //{
                //    //  requestStream.Write(bytearray, 0, bytearray.Length);
                //    requestStream.Close();
                //}
                string encoded = System.Convert.ToBase64String(Encoding.GetEncoding("UTF-8").GetBytes("ApR&R" + ":" + "ApR&R$#"));

                webRequest.Headers.Add("Authorization", "Basic " + encoded);

                using (WebResponse response = webRequest.GetResponse())
                {

                    // Result=response
                    using (Stream responseStream = response.GetResponseStream())
                    {


                        StreamReader rdr = new StreamReader(responseStream, Encoding.UTF8);
                        String Json = rdr.ReadToEnd();

                        if (Json.Length > 0)
                        {
                            //List<sameparams> obj_layoutlistList = (List<sameparams>)serilizerobj.Deserialize<List<LayoutDalParams>>(Json);
                            //List<sameparams> obj_samelistList = (List<sameparams>)serilizerobj.Deserialize<List<sameparams>>(Json);
                            List<sameparams> obj_samelistList = (List<sameparams>)serilizerobj.Deserialize<List<sameparams>>(Json);
                            // Responseparams objdt = JsonConvert.DeserializeObject<Responseparams>(Json);

                            sameparams obparams = JsonConvert.DeserializeObject<sameparams>(Json);
                            //DataTable obj_samelistList = obparams.dt_result;
                            if (obparams != null)
                            {
                                if (obparams.GetDetails.Rows.Count > 0)
                                //if(obj_samelistList.Count > 0)
                                {
                                    // DataTable dt_sameList = ListToDataTable(obj_samelistList);
                                    //  DataTable dt_sameList = ListToDataTable( obj_samelistList);
                                    if (obparams.GetDetails.Rows.Count > 0)
                                    {
                                        DataTable dt_result = (obparams.GetDetails);
                                        if (dt_result.Rows.Count > 0)
                                        {
                                            ddlSameList.DataSource = obparams.GetDetails;

                                            ddlSameList.DataTextField = "CattleName";
                                            ddlSameList.DataValueField = "CattleID";
                                            ddlSameList.DataBind();
                                            ddlSameList.Items.Insert(0, new ListItem("Select Cattle ", ""));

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





    public class sameparams
    {
        public string Status { get; set; }

        public string Code { get; set; }

        public string MSG { get; set; }

        public DataTable GetDetails { get; set; }
    }

}



#endregion