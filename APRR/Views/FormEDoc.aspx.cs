using APRR.Utillities;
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
    public partial class FormEDoc : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {
                  
                    string type = Request.QueryString["type"];
                    string IDK = Request.QueryString["IDK"];
                    string name= Request.QueryString["name"];
                    string appid = Request.QueryString["appid"];
                    DataSet dtGet = objbal.Get_Details_From_E_DOC("", appid, IDK, type);
                  //  DataSet dtGetp = objbal.Get_Details_From_D_DOC("", appid, "", type);
                    if (dtGet.Tables[0].Rows.Count > 0)
                    {
                        //lblName lblRelation lblSurveyNo lblVillage lblPurpose lblDistrict lblMandal lblPaidAmount 
                        //lblSignDate lblDesignationName lblDate
                        lblName.Text = dtGet.Tables[0].Rows[0]["NameOfPattadhar"].ToString();
                        lblRelation.Text = dtGet.Tables[0].Rows[0]["Father_HusbandName"].ToString();
                        lblSurveyNo.Text = dtGet.Tables[0].Rows[0]["RSR_SurveyNo"].ToString();
                        lblVillage.Text = dtGet.Tables[0].Rows[0]["VillageName"].ToString();
                        lblMandal.Text = dtGet.Tables[0].Rows[0]["MandalName"].ToString();
                        lblDistrict.Text = dtGet.Tables[0].Rows[0]["DistName"].ToString();
                        lblPurpose.Text = dtGet.Tables[1].Rows[0]["PurposeOfAcquisition"].ToString();
                        lblPaidto.Text = dtGet.Tables[0].Rows[0]["NameOfPattadhar"].ToString();
                        lblSignDate.Text = DateTime.Now.ToString("dd/MM/yyyy");
                        lblDesignationName.Text = name +" "+"(LAO)";
                        lblDate.Text = DateTime.Now.ToString("dd/MM/yyyy");

                    }
                  //  QRCodeGeneration(pnid, url, pid, reqid, type);

                }
            }
            catch (Exception)
            {


            }
        }
        private void QRCodeGeneration(string PNID, string url, string pid, string appid, string type)
        {
            string path = string.Empty;
            try
            {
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
                  //  imgqr.ImageUrl = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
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