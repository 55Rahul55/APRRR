using BAL;
using QRCoder;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class FormGIIIDoc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UsersBAL ub = new UsersBAL();
            string IDK = Request.QueryString["IDK"];
            string PID = Request.QueryString["PID"];
            string pnid = Request.QueryString["PNID"];
            string appid = Request.QueryString["appid"];
            string type = Request.QueryString["type"];
            string url = Request.QueryString["url"];
            DataSet ds = ub.Get_Details_From_GIII_DOC(PID, appid, pnid, type, IDK);
            if (ds.Tables[0].Rows.Count>0)
            {
                string dayext = DisplayWithSuffix(DateTime.Now.Day);
                lblday.Text =dayext;
                lblmonth.Text = DateTime.Now.ToString("MMMM");
                lblyear.Text = DateTime.Now.Year.ToString();
                lblprojectname.Text = ds.Tables[2].Rows[0]["Project_Name"].ToString();
                lblownername.Text = ds.Tables[2].Rows[0]["Agent_Dept_Name"].ToString();
                lbldistrict.Text = ds.Tables[1].Rows[0]["DistName"].ToString();
                lbldistrictag.Text = ds.Tables[1].Rows[0]["DistName"].ToString();
                lblmandalag.Text = ds.Tables[1].Rows[0]["MandalName"].ToString();
                lblvillageag.Text = ds.Tables[1].Rows[0]["VillageName"].ToString();
                lbldistrict1.Text = ds.Tables[1].Rows[0]["DistName"].ToString();
                lblmandal.Text= ds.Tables[1].Rows[0]["MandalName"].ToString();
                lblvillage.Text= ds.Tables[1].Rows[0]["VillageName"].ToString();
                lblextent.Text= ds.Tables[1].Rows[0]["AreaUnderRequisition"].ToString();
                lblgono.Text = ds.Tables[0].Rows[0]["Gazzette_no"].ToString();
                lblpubdate.Text= ds.Tables[0].Rows[0]["Publication_Date_NewsPaper_1"].ToString();
                lblpubnews.Text= ds.Tables[0].Rows[0]["Name_of_the_NewsPaper_1"].ToString();
                lblagreedamt.Text = ds.Tables[3].Rows[0]["Agreed_Amount"].ToString();
                lbltotalamtext.Text = ds.Tables[3].Rows[0]["Amount_per_Total_Extent"].ToString();
                gvAgri5rec.DataSource = ds.Tables[1];

                gvAgri5rec.DataBind();
                QRCodeGeneration(pnid, url, appid, "", "");
            }
        }
        public string DisplayWithSuffix(int num)
        {
            string number = num.ToString();
            if (number.EndsWith("11")) return number + "th";
            if (number.EndsWith("12")) return number + "th";
            if (number.EndsWith("13")) return number + "th";
            if (number.EndsWith("1")) return number + "st";
            if (number.EndsWith("2")) return number + "nd";
            if (number.EndsWith("3")) return number + "rd";
            return number + "th";
        }
        private void QRCodeGeneration(string PNID, string url, string appid, string DDID, string FORMG)
        {
            string path = string.Empty;
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataSet dtData = new DataSet();
                dtData = objbal.Get_Form6A18ACT(appid);

                //string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + PNID.Trim() + "&ty=FormD");
                // Uri gen = new Uri(websiteurl);
                QRCodeGenerator ObjMain = new QRCodeGenerator();
                QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);


                ObjQR = ObjMain.CreateQrCode("Form-C No :" + PNID.Trim() + "\n" + "District Name :" + dtData.Tables[0].Rows[0]["DistName"].ToString().ToUpper() + "\n" + "Click Below URL" + "\n" + url, QRCoder.QRCodeGenerator.ECCLevel.Q, true);

                System.Drawing.Bitmap imgBit = ObjQR.GetGraphic(6, "#000000", "#fefae4");
                using (MemoryStream stream = new MemoryStream())
                {
                    //  imgqr.
                    imgBit.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
                    imgqr.ImageUrl = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
                    //if (File.Exists(path))
                    //{
                    //    File.Delete(path);
                    //}

                    //imgBit.Save(path);
                    stream.Close();
                }



            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}