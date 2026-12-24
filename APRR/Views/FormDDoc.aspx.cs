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
    public partial class FormDDoc : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {
                    string pnid = Request.QueryString["pnid"];
                    string pid = Request.QueryString["pid"];
                    string reqid = Request.QueryString["reqid"];
                    string type = Request.QueryString["type"];
                    string url = Request.QueryString["url"];
                    DataSet dtGet =   objbal.Get_Details_From_D_DOC(pid, reqid, pnid, type);
                    if (dtGet.Tables[0].Rows.Count>0)
                    {
                        lblCommitteedate.Text = dtGet.Tables[0].Rows[0]["Calling_ClaimDate"].ToString();
                        lblcommitteeplace.Text = dtGet.Tables[0].Rows[0]["Calling_ClaimPlace"].ToString();
                        lblGazettePageNo.Text = dtGet.Tables[0].Rows[0]["Gazette_PageNo"].ToString();
                        lblgodate.Text = dtGet.Tables[0].Rows[0]["PublishedDate_Gazette"].ToString();
                        lblpnextent.Text = dtGet.Tables[0].Rows[0]["Extent_Under_FormC"].ToString();
                        lbltime.Text = dtGet.Tables[0].Rows[0]["Time_Type"].ToString();
                        lblpurpose.Text = dtGet.Tables[1].Rows[0]["PurposeOfAcquisition"].ToString();
                        lblprojectname.Text= dtGet.Tables[1].Rows[0]["NameOfProject"].ToString().ToUpper();
                        lblprojectnamebody.Text= dtGet.Tables[1].Rows[0]["NameOfProject"].ToString().ToUpper();
                        DataSet ds = objbal.GetPNDataDynamic18ACT(pnid);
                        if (ds.Tables[0].Rows.Count > 0)
                        {
                            lblmandalag.Text = ds.Tables[0].Rows[0]["MandalName"].ToString();
                            lblvillageag.Text = ds.Tables[0].Rows[0]["VillageName"].ToString();
                            lbldist.Text = ds.Tables[0].Rows[0]["DistName"].ToString();
                            lblvillagehead.Text= ds.Tables[0].Rows[0]["VillageName"].ToString();
                        }
                        else
                        {
                            if (ds.Tables[1].Rows.Count > 0)
                            {
                                lblmandalag.Text = ds.Tables[1].Rows[0]["MandalName"].ToString();
                                lblvillageag.Text = ds.Tables[1].Rows[0]["VillageName"].ToString();
                                lbldist.Text = ds.Tables[1].Rows[0]["DistName"].ToString();
                                lblvillagehead.Text = ds.Tables[1].Rows[0]["VillageName"].ToString();
                            }
                        }
                        BindReports(pnid);
                            QRCodeGeneration(pnid, url, pid, reqid, type);
                    }
                }
            }
            catch (Exception)
            {

              
            }
        }

        private void QRCodeGeneration(string PNID, string url,string pid,string appid,string type)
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

        public void BindReports(string pnid)
        {
            try
            {
                decimal GTotSaleExtent = 0, GAreaUnderRequisition = 0;
                UsersBAL objbal = new UsersBAL();
                DataSet ds = new DataSet();
                GridView gv = new GridView();
                ds = objbal.GetPNDataDynamic18ACT(pnid);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    // lblAcquire.Text= ds.Tables[2].Rows[0].ItemArray[0].ToString();
                    lblmandalag.Text = ds.Tables[0].Rows[0]["MandalName"].ToString();
                    lblvillageag.Text = ds.Tables[0].Rows[0]["VillageName"].ToString();
                    //lblmandal.Text = ds.Tables[0].Rows[0]["MandalName"].ToString();
                    //lblvillage.Text = ds.Tables[0].Rows[0]["VillageName"].ToString();

                    //lblmandal1cons.Text = ds.Tables[0].Rows[0]["MandalName"].ToString();
                    //lblmandal2cons.Text = ds.Tables[0].Rows[0]["MandalName"].ToString();
                    //lblvillage1cons.Text = ds.Tables[0].Rows[0]["VillageName"].ToString();
                    List<DataTable> lstagris = SplitDataTableTomultipleAgri(ds.Tables[0], 25);

                    if (lstagris[0].Rows.Count > 0)
                    {
                        divagri.Visible = true;
                        if (lstagris.Count > 0)
                        {
                            foreach (DataRow ext in ds.Tables[0].Rows)
                            {
                                GTotSaleExtent += Convert.ToDecimal(ext["RSR_SubDivisionExtent"].ToString());
                                GAreaUnderRequisition += Convert.ToDecimal(ext["AreaUnderRequisition"].ToString());
                            }
                            int totaltabs = lstagris.Count - 1;
                            lstagri.DataSource = lstagris;
                            lstagri.DataBind();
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
                        divagri.Visible = false;
                    }
                }
                if (ds.Tables[1].Rows.Count > 0)
                {
                    List<DataTable> lstnonagrirec = SplitDataTableTomultipleAgri(ds.Tables[1], 25);
                    if (lstnonagrirec[0].Rows.Count > 0)
                    {
                        divnonagri.Visible = true;
                        if (lstnonagrirec.Count > 0)
                        {
                            GTotSaleExtent = 0; GAreaUnderRequisition = 0;
                            foreach (DataRow ext in ds.Tables[1].Rows)
                            {
                                GTotSaleExtent += Convert.ToDecimal(ext["RSR_SubDivisionExtent"].ToString());
                                GAreaUnderRequisition += Convert.ToDecimal(ext["AreaUnderRequisition"].ToString());
                            }
                            //lblmandalnonag.Text = ds.Tables[1].Rows[0]["MandalName"].ToString();
                            //lblvillagenonag.Text = ds.Tables[1].Rows[0]["VillageName"].ToString();
                            int totaltabs = lstnonagrirec.Count - 1;
                            lstnonagri.DataSource = lstnonagrirec;
                            lstnonagri.DataBind();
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
                        divnonagri.Visible = false;
                    }
                }
                else
                {
                    divnonagri.Visible = false;
                }


            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }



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

        //private string QRCodeGeneration(string PNID, string HASH, string qrpath,string)
        //{
        //    string path = string.Empty;
        //    try
        //    {
        //        UsersBAL objbal = new UsersBAL();
        //        DataSet dt = objbal.GET_Form6A(ddlappno.SelectedValue.ToString());
        //        string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + PNID.Trim() + "&ty=PN");
        //        Uri gen = new Uri(websiteurl);
        //        string fpath = qrpath + "\\" + PNID + DateTime.Now.ToString("yyyyy_MM_dd_hh_mm_ss_ffff") + "_HashQR.jpeg";
        //        QRCodeGenerator ObjMain = new QRCodeGenerator();
        //        QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);
        //        ObjQR = ObjMain.CreateQrCode("PN ID :" + PNID.Trim() + "\n" + "District Name :" + dt.Tables[0].Rows[0]["DistName"].ToString().ToUpper() + "\n" + "Click Below URL" + "\n" + gen.ToString() + "\n" + "Blockchain Hashcode :" + HASH, QRCoder.QRCodeGenerator.ECCLevel.Q, true);


        //        //    ObjQR = ObjMain.CreateQrCode("PN ID :" + PNID.Trim() + "\n" + "HASH :" + HASH , QRCoder.QRCodeGenerator.ECCLevel.Q, true);

        //        System.Drawing.Bitmap imgBit = ObjQR.GetGraphic(6, "#000000", "#fefae4");
        //        using (MemoryStream stream = new MemoryStream())
        //        {
        //            //  imgqr.
        //            imgBit.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
        //            imgBit.Save(fpath);
        //            //  imgqr.ImageUrl = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
        //            //if (File.Exists(path))
        //            //{
        //            //    File.Delete(path);
        //            //}

        //            //imgBit.Save(path);
        //            stream.Close();
        //        }
        //        return fpath;


        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}
    }
}