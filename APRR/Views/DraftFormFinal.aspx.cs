using APRR.Utillities;
using BAL;
using DAL;
using QRCoder;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;

namespace APRR.Views
{
    public partial class DraftFormFinal : System.Web.UI.Page
    {
        //string ProjectId = "CRR00006";
        //string DistId = "5";
        //string RegistrationID = "202211000001";
        //string RCNO = "4545";
        //string Date = "4545";


        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {


                if (!IsPostBack)
                {
                    if (Request.QueryString["Pid"] != "" && Request.QueryString["Did"] != "" && Request.QueryString["PNID"] != "" && Request.QueryString["Autoddid"] != "")
                    {
                        // string rc = Request.QueryString["RCNO"];
                        //  string qdate = Request.QueryString["Date"].ToString();
                        string pnid = Request.QueryString["PNID"];
                        string Pid = Request.QueryString["Pid"];
                        string Did = Request.QueryString["Did"];
                        string idk = Request.QueryString["idk"];
                        string Autoddid = Request.QueryString["Autoddid"];
                        lblddid.Text = Autoddid;
                        FillEmptyLabels();
                        //lblDate2.Text = Date;
                        divAG1.Visible = false;
                        divAG2.Visible = false;
                        divAG3.Visible = false;
                        divAG4.Visible = false;
                        divAG5.Visible = false;

                        divNonAG1.Visible = false;
                        divNonAG2.Visible = false;
                        divNonAG3.Visible = false;
                        divNonAG4.Visible = false;
                        divNonAG5.Visible = false;
                        Abstractdiv.Visible = true;
                        divgvAbstract.Visible = true;
                        BindLAOReports(Pid, Did, pnid, idk, Autoddid);
                        // BindLAOReports(ProjectId, DistId);

                    }

                }

            }
            catch (Exception)
            {

                throw;
            }

        }


        private void QRCodeGeneration(string PNID, string dist,string DDID)
        {
            string path = string.Empty;
            try
            {

                QRCodeGenerator ObjMain = new QRCodeGenerator();
                QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);

                ObjQR = ObjMain.CreateQrCode("DD ID :"+DDID.Trim() + "\n" + "PN ID :" + PNID.Trim() + "\n" + "District Name :" + dist.ToUpper(), QRCoder.QRCodeGenerator.ECCLevel.Q, true);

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
        public void FillEmptyLabels()
        {
            string DataField = "Test";
            lblDistrictCol1.Text = DataField;
            //lblVillage.Text = DataField;
            //lblMandal.Text = DataField;
            //lblDistrict3.Text = DataField;
            lblPurpose.Text = DataField;

            //lblDistrictCol2.Text = DataField;
            //lblAcres2.Text = DataField;
            lblPurpose2.Text = DataField;

            /// lblDistrictCol3.Text = DataField;
            //lblAcquisition.Text = DataField;

            lblPurpose2.Text = DataField;
            //lblPlace.Text = DataField;
            //lblViz.Text = DataField;
            //lblDate2.Text = DataField;
        }


        public void BindLAOReports(string ProjectID, string DistId, string pnid, string idk, string Autoddid)

        {
            try
            {
                DataSet ds = new DataSet();
                UsersBAL ubal = new UsersBAL();
                DataTable dt = ubal.GetRCNODate(idk);
                if (dt.Rows.Count > 0)
                {
                    lblRcNo.Text = dt.Rows[0]["RC_No"].ToString();
                    lblDate.Text = dt.Rows[0]["Date"].ToString();
                    lblDate2.Text = dt.Rows[0]["Date"].ToString();
                }

                ds = ubal.GetAppendixReportsDataLAO(ProjectID, DistId, pnid, Autoddid);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    lblAcres.Text = ds.Tables[0].Rows[0]["Acres"].ToString();
                    lblAcres2.Text = ds.Tables[0].Rows[0]["Acres"].ToString();
                }

                #region " AG "

                DataTable dt1 = new DataTable();
                DataTable dt2 = new DataTable();
                DataTable dt3 = new DataTable();
                DataTable dt4 = new DataTable();
                DataTable dt5 = new DataTable();

                AG1div.Visible = false;
                AG2div.Visible = false;
                AG3div.Visible = false;
                AG4div.Visible = false;
                AG5div.Visible = false;

                if (ds.Tables.Count > 7)
                {
                    dt1 = ds.Tables[7];
                    dt2 = ds.Tables[8];
                    dt3 = ds.Tables[9];
                    dt4 = ds.Tables[10];
                    dt5 = ds.Tables[11];
                    if (dt1.Rows.Count > 0)
                    {
                        AG1div.Visible = true;
                        divAG1.Visible = true;
                    }
                    if (dt2.Rows.Count > 0)
                    {

                        AG2div.Visible = true;
                        divAG2.Visible = true;
                    }
                    if (dt3.Rows.Count > 0)
                    {
                        AG3div.Visible = true;
                        divAG3.Visible = true;
                    }
                    if (dt4.Rows.Count > 0)
                    {
                        AG4div.Visible = true;
                        divAG4.Visible = true;
                    }
                    if (dt5.Rows.Count > 0)
                    {
                        AG5div.Visible = true;
                        divAG5.Visible = true;
                    }

                    BindAgriculture(dt1, dt2, dt3, dt4, dt5);
                }
                #endregion

                #region " Non AG "

                DataTable dtNonAG1 = new DataTable();
                DataTable dtNonAG2 = new DataTable();
                DataTable dtNonAG3 = new DataTable();
                DataTable dtNonAG4 = new DataTable();
                DataTable dtNonAG5 = new DataTable();

                NAG1div.Visible = false;
                NAG2div.Visible = false;
                NAG3div.Visible = false;
                NAG4div.Visible = false;
                NAG5div.Visible = false;

                if (ds.Tables.Count > 11)
                {
                    dtNonAG1 = ds.Tables[12];
                    dtNonAG2 = ds.Tables[13];
                    dtNonAG3 = ds.Tables[14];
                    dtNonAG4 = ds.Tables[15];
                    dtNonAG5 = ds.Tables[16];

                    if (dtNonAG1.Rows.Count > 0)
                    {
                        NAG1div.Visible = true;
                        divNonAG1.Visible = true;
                    }
                    if (dtNonAG2.Rows.Count > 0)
                    {
                        NAG2div.Visible = true;
                        divNonAG2.Visible = true;
                    }
                    if (dtNonAG3.Rows.Count > 0)
                    {
                        NAG3div.Visible = true;
                        divNonAG3.Visible = true;
                    }
                    if (dtNonAG4.Rows.Count > 0)
                    {
                        NAG4div.Visible = true;
                        divNonAG4.Visible = true;
                    }
                    if (dtNonAG5.Rows.Count > 0)
                    {
                        NAG5div.Visible = true;
                        divNonAG5.Visible = true;
                    }


                    BindNonAgriculture(dtNonAG1, dtNonAG2, dtNonAG3, dtNonAG4, dtNonAG5);
                }
                #endregion
                #region " Abstract Report "


                if (ds.Tables[17].Rows.Count > 0)
                {
                    Abstractdiv.Visible = true;
                    divgvAbstract.Visible = true;
                    gvAbstract.DataSource = ds.Tables[17];
                    gvAbstract.DataBind();
                    string distname = ds.Tables[17].Rows[0]["DistName"].ToString();
                    lblDistrictCol1.Text = ds.Tables[17].Rows[0]["DistName"].ToString();
                    lblMandal.Text = ds.Tables[17].Rows[0]["MandalName"].ToString();
                    lblVillage.Text = ds.Tables[17].Rows[0]["VillageName"].ToString();
                    lblDistrictCol2.Text = ds.Tables[17].Rows[0]["DistName"].ToString();
                    lblDistrictColname.Text = ds.Tables[17].Rows[0]["DistName"].ToString();
                    QRCodeGeneration(pnid, distname, Autoddid);
                    //lblDistrictName.Text = ds.Tables[17].Rows[0]["DistName"].ToString();
                    //lblDistrict2.Text = ds.Tables[17].Rows[0]["DistName"].ToString();

                }
                else
                {
                    gvAbstract.Visible = false;
                    //Abstractdiv.Visible = false;
                    //divgvAbstract.Visible = false;
                    gvAbstract.DataSource = null;
                    gvAbstract.DataBind();
                }
                #endregion




            }
            catch (Exception)
            {

                throw;
            }

        }

        private void BindAgriculture(DataTable dt1, DataTable dt2, DataTable dt3, DataTable dt4, DataTable dt5)
        {
            try
            {
                #region " AG1 "
                if (dt1.Rows.Count > 0)
                {
                    AG1div.Visible = true;
                    divAG1.Visible = true;
                    gvAgri1.DataSource = dt1;
                    gvAgri1.DataBind();
                }
                else
                {
                    gvAgri1.DataSource = null;
                    gvAgri1.DataBind();
                    divAG1.Visible = false;
                }

                #endregion

                #region " AG2 "
                if (dt2.Rows.Count > 0)
                {
                    divAG2.Visible = true;
                    gvAgri2.DataSource = dt2;
                    gvAgri2.DataBind();
                }
                else
                {
                    gvAgri2.DataSource = null;
                    gvAgri2.DataBind();
                    divAG2.Visible = false;
                }

                #endregion

                #region " AG3 "
                if (dt3.Rows.Count > 0)
                {
                    divAG3.Visible = true;
                    gvAgri3.DataSource = dt3;
                    gvAgri3.DataBind();
                }
                else
                {
                    gvAgri3.DataSource = null;
                    gvAgri3.DataBind();
                    divAG3.Visible = false;
                }

                #endregion

                #region " AG4 "
                if (dt4.Rows.Count > 0)
                {
                    divAG4.Visible = true;
                    gvAgri4.DataSource = dt4;
                    gvAgri4.DataBind();
                }
                else
                {
                    gvAgri4.DataSource = null;
                    gvAgri4.DataBind();
                    divAG4.Visible = false;
                }

                #endregion

                #region " AG5 "
                if (dt5.Rows.Count > 0)
                {
                    divAG5.Visible = true;
                    gvAgri5.DataSource = dt5;
                    gvAgri5.DataBind();
                }
                else
                {
                    gvAgri5.DataSource = null;
                    gvAgri5.DataBind();
                    divAG5.Visible = false;
                }

                #endregion
            }
            catch (Exception)
            {

                throw;
            }
        }

        private void BindNonAgriculture(DataTable dt1, DataTable dt2, DataTable dt3, DataTable dt4, DataTable dt5)
        {
            try
            {
                #region " Non AG1 "
                if (dt1.Rows.Count > 0)
                {
                    divNonAG1.Visible = true;
                    gvNonAgri1.DataSource = dt1;
                    gvNonAgri1.DataBind();
                }
                else
                {
                    gvNonAgri1.DataSource = null;
                    gvNonAgri1.DataBind();
                    divNonAG1.Visible = false;
                }

                #endregion

                #region " Non AG2 "
                if (dt2.Rows.Count > 0)
                {
                    divNonAG2.Visible = true;
                    gvNonAgri2.DataSource = dt2;
                    gvNonAgri2.DataBind();
                }
                else
                {
                    gvNonAgri2.DataSource = null;
                    gvNonAgri2.DataBind();
                    divNonAG2.Visible = false;
                }

                #endregion

                #region " Non AG3 "
                if (dt3.Rows.Count > 0)
                {
                    divNonAG3.Visible = true;
                    gvNonAgri3.DataSource = dt3;
                    gvNonAgri3.DataBind();
                }
                else
                {
                    gvNonAgri3.DataSource = null;
                    gvNonAgri3.DataBind();
                    divNonAG3.Visible = false;
                }

                #endregion

                #region " Non AG4 "
                if (dt4.Rows.Count > 0)
                {
                    divNonAG4.Visible = true;
                    gvNonAgri4.DataSource = dt4;
                    gvNonAgri4.DataBind();
                }
                else
                {
                    gvNonAgri4.DataSource = null;
                    gvNonAgri4.DataBind();
                    divNonAG4.Visible = false;
                }

                #endregion

                #region " Non AG5 "
                if (dt5.Rows.Count > 0)
                {
                    divNonAG5.Visible = true;
                    gvNonAgri5.DataSource = dt5;
                    gvNonAgri5.DataBind();
                }
                else
                {
                    gvNonAgri5.DataSource = null;
                    gvNonAgri5.DataBind();
                    divNonAG5.Visible = false;
                }

                #endregion
            }
            catch (Exception)
            {

                throw;
            }
        }

    }
}