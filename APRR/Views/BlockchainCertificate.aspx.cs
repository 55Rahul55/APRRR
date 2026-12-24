using APRR.Utillities;
using BAL;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class BlockchainCertificate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UsersBAL objBal = new UsersBAL();

            try
            {
                if (!IsPostBack)
                {
                    string ProjectID = "", DistID = "";
                    if (Request.QueryString["?enc"] != null)
                    {
                        string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                        string path = QStringEncDecrypt.Decrypt(encryptedqstring);
                        string[] QueryStringparameters = path.Split(new char[] { '&' });
                        if (QueryStringparameters != null)
                        {
                            string PNID = QueryStringparameters[0].Split('=')[1].ToString().Trim();
                           DataSet ds= objBal.New_Get_BC(PNID);
                            if (ds.Tables[0].Rows.Count>0)
                            {
                                lblProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                                imgqr.Src= ds.Tables[0].Rows[0]["QRPath"].ToString();
                                string hash = ds.Tables[0].Rows[0]["Hashcode"].ToString();
                                lblBlockchainCode.Text = hash;
                                //if (hash!="")
                                //{
                                //    var jsn = JsonConvert.DeserializeObject<JsonResp>(hash);
                                //    lblBlockchainCode.Text = jsn.validlist[0].txnrefno;
                                //}
                              
                                lblVerifiedDate.Text= ds.Tables[0].Rows[0]["Verifieddate"].ToString();
                                lblPNDate.Text = ds.Tables[0].Rows[0]["PNDate"].ToString();
                                lblPNID.Text = PNID;
                                lblExtent.Text = ds.Tables[1].Rows[0]["PN_Extent"].ToString(); ;
                            }

                        }
                    }


                }
            }
            catch (Exception)
            {


            }
            lblDate.Text = DateTime.Now.ToString("dd/MM/yyyy");
            //lblProjectName.Text = "POLAVARAM IRRIGATION PROJECT";
            //lblPNID.Text = "PN2023023001";
            //lblPNDate.Text = "15/04/2021";
            //lblExtent.Text = "327.34";
            ////lblBlockchainCode.Text = "";
            //lblVerifiedDate.Text = DateTime.Now.ToString("dd/MM/yyyy");
            // GetSHA256(@"E://KoppallePN.pdf");
            // GetMD5Hash(@"E://KoppallePN.pdf");
        }


        public  void GetMD5Hash(string path)
        {
            try
            {
                using (var md = MD5.Create())
                {
                    using (var stream = File.OpenRead(path))
                    {
                        var res = md.ComputeHash(stream);
                        string hashres = Encoding.Default.GetString(res);
                        StringBuilder sb = new StringBuilder();

                        foreach (byte singlebyte in res)
                        {
                            sb.Append(singlebyte.ToString("x2"));
                        }
                        lblBlockchainCode.Text = sb.ToString();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }


        public  void GetSHA256(string path)
        {
            try
            {
                using (SHA256 sha = SHA256.Create())
                {
                    using (FileStream file = File.OpenRead(path))
                    {
                        string sharesult = Convert.ToBase64String(sha.ComputeHash(file));
                        lblBlockchainCode.Text = sharesult;
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
    }

    public class JsonRespcert
    {
        public List<Validlistcert> validlist { get; set; }
        public List<object> inValidlist { get; set; }
    }

    public class Validlistcert
    {
        public string certid { get; set; }
        public string txnrefno { get; set; }
    }
}