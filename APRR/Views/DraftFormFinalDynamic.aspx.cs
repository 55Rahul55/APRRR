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
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class DraftFormFinalDynamic : System.Web.UI.Page
    {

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
                        string url = Request.QueryString["URL"];
                        lblddid.Text = Autoddid;
                     
                        //lblDate2.Text = Date;
                        //divAG1.Visible = false;
                        //divAG2.Visible = false;
                        //divAG3.Visible = false;
                        //divAG4.Visible = false;
                        //divAG5.Visible = false;

                        //divNonAG1.Visible = false;
                        //divNonAG2.Visible = false;
                        //divNonAG3.Visible = false;
                        //divNonAG4.Visible = false;
                        //divNonAG5.Visible = false;
                        Abstractdiv.Visible = true;
                        divgvAbstract.Visible = true;
                        BindLAOReports(Pid, Did, pnid, idk, Autoddid, url);
                        // BindLAOReports(ProjectId, DistId);

                    }

                }

            }
            catch (Exception)
            {

                throw;
            }

        }


        private void QRCodeGeneration(string PNID, string dist, string DDID,string URL)
        {
            string path = string.Empty;
            try
            {

                QRCodeGenerator ObjMain = new QRCodeGenerator();
                QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);

                ObjQR = ObjMain.CreateQrCode("DD ID :" + DDID.Trim() + "\n" + "PN ID :" + PNID.Trim() + "\n" + "District Name :" + dist.ToUpper() + "\n" + "Click Below URL" + "\n" + URL, QRCoder.QRCodeGenerator.ECCLevel.Q, true);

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
        public void FillEmptyLabels(string purpose)
        {
            string DataField = "Test";
           // lblDistrictCol1.Text = DataField;
            //lblVillage.Text = DataField;
            //lblMandal.Text = DataField;
            //lblDistrict3.Text = DataField;
          

            //lblDistrictCol2.Text = DataField;
            //lblAcres2.Text = DataField;
            lblPurpose2.Text = purpose;

            /// lblDistrictCol3.Text = DataField;
            //lblAcquisition.Text = DataField;

         
            //lblPlace.Text = DataField;
            //lblViz.Text = DataField;
            //lblDate2.Text = DataField;
        }


        public void BindLAOReports(string ProjectID, string DistId, string pnid, string idk, string Autoddid,string url)

        {
            decimal GTotSaleExtent = 0, GAreaUnderRequisition = 0;
            try
            {
                DataSet ds = new DataSet();
                UsersBAL ubal = new UsersBAL();
                GridView gv = new GridView();
                DataTable dts = ubal.GetRCNODate(idk);
                if (dts.Rows.Count > 0)
                {
                  
                    // lblRcNo.Text = dt.Rows[0]["RC_No"].ToString();
                    lblDate.Text = dts.Rows[0]["Date"].ToString();
                    lblDate2.Text = dts.Rows[0]["Date"].ToString();
                    lblPurpose.Text = dts.Rows[0]["PurposeOfLand_Acquisition"].ToString();
                    lblPurpose2.Text = dts.Rows[0]["PurposeOfLand_Acquisition"].ToString();
                    // FillEmptyLabels(dts.Rows[0]["PurposeOfLand_Acquisition"].ToString());
                }

                ds = ubal.GetAppendixReportsDataLAODynamic(ProjectID, DistId, pnid, Autoddid);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    lblprojectname.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lbldesignation.Text = ds.Tables[0].Rows[0]["Designation"].ToString();
                    lblAcres.Text = ds.Tables[0].Rows[0]["Acres"].ToString();
                    lblAcres2.Text = ds.Tables[0].Rows[0]["Acres"].ToString();
                }
                if (ds.Tables[7].Rows.Count > 0)
                {
                    List<DataTable> lstagris = SplitDataTableTomultipleAgri(ds.Tables[7], 25);
                    if (lstagris[0].Rows.Count>0)
                    {
                        divagrihead.Visible = true;
                        if (lstagris.Count > 0)
                        {
                            int totaltabs = lstagris.Count - 1;
                            GTotSaleExtent = 0; GAreaUnderRequisition = 0;
                            lstagri.DataSource = lstagris;
                            lstagri.DataBind();
                            foreach (DataRow ext in ds.Tables[7].Rows)
                            {
                                GTotSaleExtent += Convert.ToDecimal(ext["RSR_SubDivisionExtent"].ToString());
                                GAreaUnderRequisition += Convert.ToDecimal(ext["AreaUnderRequisition"].ToString());
                            }
                            for (int i = 0; i < lstagri.Items.Count; i++)
                            {
                                if (lstagris[i].Rows.Count > 0)
                                {
                                    decimal TotSaleExtent = 0, AreaUnderRequisition = 0;
                                    DataTable dt = new DataTable();
                                    dt = lstagris[i];
                                    foreach (DataRow ext in dt.Rows)
                                    {
                                        TotSaleExtent += Convert.ToDecimal(ext["RSR_SubDivisionExtent"].ToString());
                                        AreaUnderRequisition += Convert.ToDecimal(ext["AreaUnderRequisition"].ToString());
                                    }
                                    DataRow dr = dt.NewRow();
                                    dr["RSR_SubDivision"] = "Total:";
                                    dr["RSR_SubDivisionExtent"] = TotSaleExtent;
                                    dr["AreaUnderRequisition"] = AreaUnderRequisition;
                                    dt.Rows.InsertAt(dr, dt.Rows.Count + 1);
                                    if (totaltabs == i)
                                    {
                                        DataRow gdr = dt.NewRow();
                                        gdr["RSR_SubDivision"] = "Grand Total:";
                                        gdr["RSR_SubDivisionExtent"] = GTotSaleExtent;
                                        gdr["AreaUnderRequisition"] = GAreaUnderRequisition;
                                        dt.Rows.InsertAt(gdr, dt.Rows.Count + 1);
                                    }
                                    gv = (GridView)(lstagri.Items[i].FindControl("gvAgri1"));

                                    gv.DataSource = dt;
                                    gv.DataBind();
                                }

                            }
                        }
                    }
                    else
                    {
                        divagrihead.Visible = false;
                    }
              
                }
                if (ds.Tables[8].Rows.Count > 0)
                {
                    List<DataTable> lstnonagrirec = SplitDataTableTomultipleAgri(ds.Tables[8], 25);
                    if (lstnonagrirec[0].Rows.Count>0)
                    {
                        divnonagrihead.Visible = true;
                        if (lstnonagrirec.Count > 0)
                        {
                            int totaltabs = lstnonagrirec.Count - 1;
                            lstnonagri.DataSource = lstnonagrirec;
                            lstnonagri.DataBind();
                            GTotSaleExtent = 0; GAreaUnderRequisition = 0;
                            foreach (DataRow ext in ds.Tables[8].Rows)
                            {
                                GTotSaleExtent += Convert.ToDecimal(ext["RSR_SubDivisionExtent"].ToString());
                                GAreaUnderRequisition += Convert.ToDecimal(ext["AreaUnderRequisition"].ToString());
                            }
                            for (int i = 0; i < lstnonagri.Items.Count; i++)
                            {
                                if (lstnonagrirec[i].Rows.Count > 0)
                                {
                                    decimal TotSaleExtent = 0, AreaUnderRequisition = 0;

                                    DataTable dt = new DataTable();
                                    dt = lstnonagrirec[i];
                                    foreach (DataRow ext in dt.Rows)
                                    {
                                        TotSaleExtent += Convert.ToDecimal(ext["RSR_SubDivisionExtent"].ToString());
                                        AreaUnderRequisition += Convert.ToDecimal(ext["AreaUnderRequisition"].ToString());
                                    }
                                    DataRow dr = dt.NewRow();
                                    dr["RSR_SubDivision"] = "Total:";
                                    dr["RSR_SubDivisionExtent"] = TotSaleExtent;
                                    dr["AreaUnderRequisition"] = AreaUnderRequisition;
                                    dt.Rows.InsertAt(dr, dt.Rows.Count + 1);
                                    if (totaltabs == i)
                                    {
                                        DataRow gdr = dt.NewRow();
                                        gdr["RSR_SubDivision"] = "Grand Total:";
                                        gdr["RSR_SubDivisionExtent"] = GTotSaleExtent;
                                        gdr["AreaUnderRequisition"] = GAreaUnderRequisition;
                                        dt.Rows.InsertAt(gdr, dt.Rows.Count + 1);
                                    }
                                    gv = (GridView)(lstnonagri.Items[i].FindControl("gvNonAgri1"));

                                    gv.DataSource = dt;
                                    gv.DataBind();
                                }

                            }
                        }
                    }
                    else
                    {
                        divnonagrihead.Visible = false;
                    }
                   
                }

                #region " Abstract Report "


                //if (ds.Tables[9].Rows.Count > 0)
                //{
                //    Abstractdiv.Visible = true;
                //    divgvAbstract.Visible = true;
                //    gvAbstract.DataSource = ds.Tables[9];
                //    gvAbstract.DataBind();
                //    string distname = ds.Tables[9].Rows[0]["DistName"].ToString();
                //    lbldistrict.Text= ds.Tables[9].Rows[0]["DistName"].ToString();
                //    lblDistrictCol1.Text = ds.Tables[9].Rows[0]["DistName"].ToString();
                //    lblDistrictCol3.Text = ds.Tables[9].Rows[0]["DistName"].ToString();
                //    Label3.Text= ds.Tables[9].Rows[0]["DistName"].ToString();
                //    lblMandal.Text = ds.Tables[9].Rows[0]["MandalName"].ToString();
                //    lblVillage.Text = ds.Tables[9].Rows[0]["VillageName"].ToString();
                //    lblmandal1cons.Text = ds.Tables[9].Rows[0]["MandalName"].ToString();
                //    lblmandal2cons.Text = ds.Tables[9].Rows[0]["MandalName"].ToString();
                //    lblvillage1cons.Text = ds.Tables[9].Rows[0]["VillageName"].ToString();
                //    lblDistrictCol2.Text = ds.Tables[9].Rows[0]["DistName"].ToString();
                //    lblDistrictColname.Text = ds.Tables[9].Rows[0]["DistName"].ToString();
                //    QRCodeGeneration(pnid, distname, Autoddid,url);
                //    //lblDistrictName.Text = ds.Tables[17].Rows[0]["DistName"].ToString();
                //    //lblDistrict2.Text = ds.Tables[17].Rows[0]["DistName"].ToString();

                //}

                DataSet ads = ubal.GetAbstarctDDDynamic(ProjectID, DistId, "", "");
                if (ads.Tables[1].Rows.Count > 0)
                {
                    Abstractdiv.Visible = true;
                    divgvAbstract.Visible = true;
                    Label4.Text = "PDFs: "+ads.Tables[0].Rows[0]["PDFs"].ToString() +" PAFs :" +ads.Tables[0].Rows[0]["PAFs"].ToString();
                    gvAbstract.DataSource = ads.Tables[1];
                    gvAbstract.DataBind();
                    string distname = ds.Tables[9].Rows[0]["DistName"].ToString();
                    lbldistrict.Text = ds.Tables[9].Rows[0]["DistName"].ToString();
                    lblDistrictCol1.Text = ds.Tables[9].Rows[0]["DistName"].ToString();
                    lblDistrictCol3.Text = ds.Tables[9].Rows[0]["DistName"].ToString();
                    Label3.Text = ds.Tables[9].Rows[0]["DistName"].ToString();
                    lblMandal.Text = ds.Tables[9].Rows[0]["MandalName"].ToString();
                    lblVillage.Text = ds.Tables[9].Rows[0]["VillageName"].ToString();
                    lblmandal1cons.Text = ds.Tables[9].Rows[0]["MandalName"].ToString();
                    lblmandal2cons.Text = ds.Tables[9].Rows[0]["MandalName"].ToString();
                    lblvillage1cons.Text = ds.Tables[9].Rows[0]["VillageName"].ToString();
                    lblDistrictCol2.Text = ds.Tables[9].Rows[0]["DistName"].ToString();
                    lblDistrictColname.Text = ds.Tables[9].Rows[0]["DistName"].ToString();
                    QRCodeGeneration(pnid, distname, Autoddid, url);
                    //lblDistrictName.Text = ds.Tables[17].Rows[0]["DistName"].ToString();
                   lblDistrict2.Text = ds.Tables[9].Rows[0]["DistName"].ToString();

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

        //private void BindAgriculture(DataTable dt1, DataTable dt2, DataTable dt3, DataTable dt4, DataTable dt5)
        //{
        //    try
        //    {
        //        #region " AG1 "
        //        if (dt1.Rows.Count > 0)
        //        {
        //            AG1div.Visible = true;
        //            divAG1.Visible = true;
        //            gvAgri1.DataSource = dt1;
        //            gvAgri1.DataBind();
        //        }
        //        else
        //        {
        //            gvAgri1.DataSource = null;
        //            gvAgri1.DataBind();
        //            divAG1.Visible = false;
        //        }

        //        #endregion

        //        #region " AG2 "
        //        if (dt2.Rows.Count > 0)
        //        {
        //            divAG2.Visible = true;
        //            gvAgri2.DataSource = dt2;
        //            gvAgri2.DataBind();
        //        }
        //        else
        //        {
        //            gvAgri2.DataSource = null;
        //            gvAgri2.DataBind();
        //            divAG2.Visible = false;
        //        }

        //        #endregion

        //        #region " AG3 "
        //        if (dt3.Rows.Count > 0)
        //        {
        //            divAG3.Visible = true;
        //            gvAgri3.DataSource = dt3;
        //            gvAgri3.DataBind();
        //        }
        //        else
        //        {
        //            gvAgri3.DataSource = null;
        //            gvAgri3.DataBind();
        //            divAG3.Visible = false;
        //        }

        //        #endregion

        //        #region " AG4 "
        //        if (dt4.Rows.Count > 0)
        //        {
        //            divAG4.Visible = true;
        //            gvAgri4.DataSource = dt4;
        //            gvAgri4.DataBind();
        //        }
        //        else
        //        {
        //            gvAgri4.DataSource = null;
        //            gvAgri4.DataBind();
        //            divAG4.Visible = false;
        //        }

        //        #endregion

        //        #region " AG5 "
        //        if (dt5.Rows.Count > 0)
        //        {
        //            divAG5.Visible = true;
        //            gvAgri5.DataSource = dt5;
        //            gvAgri5.DataBind();
        //        }
        //        else
        //        {
        //            gvAgri5.DataSource = null;
        //            gvAgri5.DataBind();
        //            divAG5.Visible = false;
        //        }

        //        #endregion
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        //private void BindNonAgriculture(DataTable dt1, DataTable dt2, DataTable dt3, DataTable dt4, DataTable dt5)
        //{
        //    try
        //    {
        //        #region " Non AG1 "
        //        if (dt1.Rows.Count > 0)
        //        {
        //            divNonAG1.Visible = true;
        //            gvNonAgri1.DataSource = dt1;
        //            gvNonAgri1.DataBind();
        //        }
        //        else
        //        {
        //            gvNonAgri1.DataSource = null;
        //            gvNonAgri1.DataBind();
        //            divNonAG1.Visible = false;
        //        }

        //        #endregion

        //        #region " Non AG2 "
        //        if (dt2.Rows.Count > 0)
        //        {
        //            divNonAG2.Visible = true;
        //            gvNonAgri2.DataSource = dt2;
        //            gvNonAgri2.DataBind();
        //        }
        //        else
        //        {
        //            gvNonAgri2.DataSource = null;
        //            gvNonAgri2.DataBind();
        //            divNonAG2.Visible = false;
        //        }

        //        #endregion

        //        #region " Non AG3 "
        //        if (dt3.Rows.Count > 0)
        //        {
        //            divNonAG3.Visible = true;
        //            gvNonAgri3.DataSource = dt3;
        //            gvNonAgri3.DataBind();
        //        }
        //        else
        //        {
        //            gvNonAgri3.DataSource = null;
        //            gvNonAgri3.DataBind();
        //            divNonAG3.Visible = false;
        //        }

        //        #endregion

        //        #region " Non AG4 "
        //        if (dt4.Rows.Count > 0)
        //        {
        //            divNonAG4.Visible = true;
        //            gvNonAgri4.DataSource = dt4;
        //            gvNonAgri4.DataBind();
        //        }
        //        else
        //        {
        //            gvNonAgri4.DataSource = null;
        //            gvNonAgri4.DataBind();
        //            divNonAG4.Visible = false;
        //        }

        //        #endregion

        //        #region " Non AG5 "
        //        if (dt5.Rows.Count > 0)
        //        {
        //            divNonAG5.Visible = true;
        //            gvNonAgri5.DataSource = dt5;
        //            gvNonAgri5.DataBind();
        //        }
        //        else
        //        {
        //            gvNonAgri5.DataSource = null;
        //            gvNonAgri5.DataBind();
        //            divNonAG5.Visible = false;
        //        }

        //        #endregion
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}

        public List<DataTable> SplitDataTableTomultipleAgri(DataTable originalTable, int batchSize)
        {
            List<DataTable> dts = new List<DataTable>();
            DataTable dt = new DataTable();
            dt = originalTable.Clone();
            int j = 0;
            int k = 1;
            if (originalTable.Rows.Count <= batchSize)
            {
                dt.TableName = "Table_" + k;
                dt = originalTable.Copy();
                dts.Add(dt.Copy());
            }
            else
            {
                for (int i = 0; i < originalTable.Rows.Count; i++)
                {
                    dt.NewRow();
                    dt.ImportRow(originalTable.Rows[i]);
                    if ((i + 1) == originalTable.Rows.Count)
                    {
                        dt.TableName = "Table_" + k;
                        dts.Add(dt.Copy());
                        dt.Rows.Clear();
                        k++;
                    }
                    else if (++j == batchSize)
                    {
                        dt.TableName = "Table_" + k;
                        dts.Add(dt.Copy());
                        dt.Rows.Clear();
                        k++;
                        j = 0;
                    }
                }
            }

            return dts;
        }
    }
}