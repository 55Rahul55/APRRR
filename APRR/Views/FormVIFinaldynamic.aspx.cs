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
using System.Xml;
using System.Net;
using System.Web.Services;
using BAL;
using DAL;
using System.Diagnostics;
using APRR.Utillities;
using System.Web.Script.Serialization;
using QRCoder;

namespace APRR.Views
{
    public partial class FormVIFinaldynamic : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {

                    //trNonAG1.Visible = false;
                    //trNonAG2.Visible = false;



                    DataSet dtData = new DataSet();
                    string pnid = Request.QueryString["pnid"];
                    string pid = Request.QueryString["pid"];
                    string url = Request.QueryString["URL"];
                    dtData = objbal.GET_Form6A(pid);
                    if (dtData.Tables[0].Rows.Count > 0)
                    {
                        lblpnid.Text = pnid;
                       // lblcdate.Text = DateTime.Now.ToString("dd/MM/yyyy");

                        lblAcquire.Text = dtData.Tables[0].Rows[0]["DistName"].ToString().ToUpper();
                        lbldistrict.Text = dtData.Tables[0].Rows[0]["DistName"].ToString().ToUpper();
                        lbldistcol.Text = dtData.Tables[0].Rows[0]["CollectorName"].ToString();
                        lblcol2.Text = dtData.Tables[0].Rows[0]["DistName"].ToString();
                        lblcol3.Text = dtData.Tables[0].Rows[0]["DistName"].ToString();
                        //lblRcNo.Text = dtData.Tables[0].Rows[0]["RC.No"].ToString();
                        lblDate.Text = dtData.Tables[0].Rows[0]["DateCol"].ToString().Split(' ')[0];
                        lblcdate.Text = dtData.Tables[0].Rows[0]["DateCol"].ToString().Split(' ')[0];
                        lblfamilycount.Text = dtData.Tables[0].Rows[0]["NoOFLandAcquisition"].ToString();
                        if (dtData.Tables[2].Rows[0]["Exemption_Flag"].ToString() == "Y")
                        {
                            lblsocialimpactreport.Text = "SIA Exempted";

                        }
                        else if (dtData.Tables[2].Rows[0]["NonExemption_Flag"].ToString() == "Y")
                        {
                            lblsocialimpactreport.Text = "SIA Non Exempted";
                        }
                        lblprojectname.Text = dtData.Tables[2].Rows[0]["Project_Name"].ToString().ToUpper();
                        //lblsocialimpactreport.Text = dtData.Tables[0].Rows[0]["SummaryOfSocialImpactAssessmentRTP"].ToString();
                        // lblsocialimpactsection4.Text = dtData.Tables[0].Rows[0]["UnderSubSaction-(4)OF(40)Act DC- Study under Sact-4ActBeExempted"].ToString() == "" ? "___________" : dtData.Tables[0].Rows[0]["UnderSubSaction-(4)OF(40)Act DC- Study under Sact-4ActBeExempted"].ToString();
                        lblsocialimpactsection4.Text = dtData.Tables[0].Rows[0]["Saction-43(1)Act JC AdminstratorIssused"].ToString() + " : Dt: " + dtData.Tables[0].Rows[0]["Saction-43(1)Act JC AdminstratorIssused Date"].ToString();

                        lbldisplacementreason.Text = dtData.Tables[0].Rows[0]["ReasonsForDisplacement"].ToString();
                        lblgono.Text = dtData.Tables[0].Rows[0]["Saction-43(1)Act JC AdminstratorIssused"].ToString();
                        lblsec43date.Text = dtData.Tables[0].Rows[0]["Saction-43(1)Act JC AdminstratorIssused Date"].ToString();
                        lblpurpose.Text = dtData.Tables[0].Rows[0]["Saction-43(1)Act JC AdminstratorIssused Date"].ToString();
                        lblDistrictName.Text = dtData.Tables[0].Rows[0]["DistName"].ToString();
                        lblPlace.Text = dtData.Tables[0].Rows[0]["DistName"].ToString();
                        lblpurpose.Text = dtData.Tables[1].Rows[0]["PurposeOfAcquisition"].ToString();
                       // QRCodeGeneration(pnid, dtData.Tables[0].Rows[0]["DistName"].ToString(), url);
                    }
                    //string Date = Request.QueryString["Date"];
                    //lblRcNo.Text = Request.QueryString["RcNo"];
                    //lblDate.Text = Request.QueryString["Date"];

                    BindReports(pnid);

                }
            }
            catch (Exception)
            {

                throw;
            }


            //   string ProjectID = "CRR00024";

        }

        private void QRCodeGeneration(string PNID, string dist, string url)
        {
            string path = string.Empty;
            try
            {

                QRCodeGenerator ObjMain = new QRCodeGenerator();
                QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);


                ObjQR = ObjMain.CreateQrCode("PN ID :" + PNID.Trim() + "\n" + "District Name :" + dist.ToUpper() + "\n" + "Click Below URL" + "\n" + url, QRCoder.QRCodeGenerator.ECCLevel.Q, true);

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
        protected void gvAgri1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                /*  if (e.Row.RowIndex == 2)
                  {
                      e.Row.Cells[0].ColumnSpan = 4;
                      e.Row.Cells.RemoveAt(1);
                      e.Row.Cells.RemoveAt(1);

                  }*/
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
                ds = objbal.GetPNDataDynamic(pnid);
                if (ds.Tables[0].Rows.Count > 0)
                {

                    lblmandalag.Text = ds.Tables[0].Rows[0]["MandalName"].ToString();
                    lblvillageag.Text = ds.Tables[0].Rows[0]["VillageName"].ToString();
                    lblmandal1cons.Text = ds.Tables[0].Rows[0]["MandalName"].ToString();
                    lblmandal2cons.Text = ds.Tables[0].Rows[0]["MandalName"].ToString();
                    lblvillage1cons.Text = ds.Tables[0].Rows[0]["VillageName"].ToString();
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
                            lblmandalnonag.Text = ds.Tables[1].Rows[0]["MandalName"].ToString();
                            lblvillagenonag.Text = ds.Tables[1].Rows[0]["VillageName"].ToString();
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

        public class ModelUser
        {
            #region Model

            public string SurveyNo { get; set; }
            public string SubDivision { get; set; }
            public string TotalExtent { get; set; }
            public string ExtentUnderAcquisition { get; set; }
            public string ClassificationLand { get; set; }
            public string CatagoryOFLand { get; set; }
            public string NameofPattadhar { get; set; }
            public string East { get; set; }
            public string West { get; set; }
            public string North { get; set; }
            public string South { get; set; }
            public string DetailesofTreesStructuresetcIfAny { get; set; }
            #endregion Model
        }
        public List<ModelUser> DataTableToList(DataTable dt)
        {
            List<ModelUser> modelList = new List<ModelUser>();
            int rowsCount = dt.Rows.Count;
            if (rowsCount > 0)
            {
                ModelUser model;
                for (int i = 0; i < rowsCount; i++)
                {
                    model = new ModelUser();


                    model.SurveyNo = dt.Rows[i]["SurveyNo"].ToString();
                    model.SubDivision = dt.Rows[i]["SubDivision"].ToString();
                    model.TotalExtent = dt.Rows[i]["TotalExtent"].ToString();
                    model.ExtentUnderAcquisition = dt.Rows[i]["Extent Under Acquisition"].ToString();

                    model.ClassificationLand = dt.Rows[i]["ClassificationLand"].ToString();
                    model.CatagoryOFLand = dt.Rows[i]["Catagory OF Land"].ToString();
                    model.NameofPattadhar = dt.Rows[i]["NameofPattadhar"].ToString();
                    model.East = dt.Rows[i]["East"].ToString();

                    model.West = dt.Rows[i]["West"].ToString();
                    model.North = dt.Rows[i]["North"].ToString();
                    model.South = dt.Rows[i]["South"].ToString();
                    model.DetailesofTreesStructuresetcIfAny = dt.Rows[i]["Detailes of Trees,Structures etc If Any"].ToString();

                    modelList.Add(model);
                }
            }
            return modelList;
        }
        decimal TotSaleExtent = 0, TotSaleVal = 0, TotSaleValPerAcre = 0;
        protected void gvAgri1_RowDataBound1(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    TotSaleExtent += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "RSR_SubDivisionExtent"));

                }
                if (e.Row.RowType == DataControlRowType.Footer)
                {
                    Label lblTotalSale_Extent_Accres = (Label)e.Row.FindControl("lblTotalSale_Extent_Accres");
                    lblTotalSale_Extent_Accres.Text = TotSaleExtent.ToString();


                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        //  [WebMethod]
        //public static string GetData(string PId)
        //  {
        //      List<ListItem> lstmandal = new List<ListItem>();
        //      string json = "";
        //      JavaScriptSerializer jsSerializer = new JavaScriptSerializer();
        //      List<Dictionary<string, object>> parentRow = new List<Dictionary<string, object>>();
        //      try
        //      {
        //          try
        //          {
        //             // DataTable dt =  BAL.getGuestByGuestID(guest_id);

        //              UsersBAL objbal = new UsersBAL();
        //             // DataTable dt = objbal.GetData(PId);
        //              // DataSet ds= objbal.GetData(PId);
        //              Dictionary<string, object> childRow;
        //              foreach (DataRow row in dt.Rows)
        //              {
        //                  childRow = new Dictionary<string, object>();
        //                  foreach (DataColumn col in dt.Columns)
        //                  {
        //                      childRow.Add(col.ColumnName, row[col]);
        //                  }
        //                  parentRow.Add(childRow);
        //              }
        //              return jsSerializer.Serialize(parentRow);
        //          }
        //          catch (Exception ex)
        //          {
        //              ex.Message.ToString();

        //          }


        //      }
        //      catch (Exception ex)
        //      {
        //          throw;

        //      }

        //      return jsSerializer.Serialize(parentRow);

        //  }
    }
}