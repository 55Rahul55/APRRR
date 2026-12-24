using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class TestCFMS : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                DataCFMS();
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void DataCFMS()
        {
            try
            {

                //Webservice URL : https://qascfms.apcfss.in:44301/RESTAdapter/Expenditure/BillGeneration 
                //Username: expcmapp
                //Password : $expbill$17
                   ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;

                WebRequest req = WebRequest.Create(@"https://qascfms.apcfss.in:44301/RESTAdapter/Expenditure/BillGeneration");
                req.Method = "GET";
                //req.Headers["Authorization"] = "Basic " + Convert.ToBase64String(Encoding.Default.GetBytes("expcmapp:$expbill$17"));
                req.Credentials = new NetworkCredential("expcmapp", "$expbill$17");
                HttpWebResponse resp = req.GetResponse() as HttpWebResponse;

                lblresp.Text = resp.ToString();
                //var client = new RestClient("myWebApiRouteName");
                //var request = new RestRequest(Method.POST);
                //request.AddHeader("Postman-Token", "46c23eba-8ca6-4ede-b4fe-161473dc063a");
                //request.AddHeader("cache-control", "no-cache");
                //request.AddHeader("Content-Type", "application/json");
                //request.AddParameter("undefined", messageBody, ParameterType.RequestBody);

                //try
                //{
                //    IRestResponse response = client.Execute(request);
                //    Console.WriteLine(response.Content);
                //}
                //catch (Exception ex)
                //{
                //    Console.WriteLine(ex.Message);
                //}
            }
            catch (Exception ex)
            {




                throw;
            }
        }
    }
}