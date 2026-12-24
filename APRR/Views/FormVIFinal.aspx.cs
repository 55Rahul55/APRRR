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
    public partial class FormVIFinal : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {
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

                    //trNonAG1.Visible = false;
                    //trNonAG2.Visible = false;



                    DataSet dtData = new DataSet();
                    string pnid = Request.QueryString["pnid"];
                    string pid = Request.QueryString["pid"];
                    dtData = objbal.GET_Form6A(pid);
                    if (dtData.Tables[0].Rows.Count > 0)
                    {
                        lblcdate.Text = DateTime.Now.ToString("dd/MM/yyyy");

                        lblAcquire.Text = dtData.Tables[0].Rows[0]["CollectorName"].ToString();
                        lbldistcol.Text = dtData.Tables[0].Rows[0]["CollectorName"].ToString();
                        lblcol2.Text = dtData.Tables[0].Rows[0]["CollectorName"].ToString();
                        lblcol3.Text = dtData.Tables[0].Rows[0]["CollectorName"].ToString();
                        lblRcNo.Text = dtData.Tables[0].Rows[0]["RC.No"].ToString();
                        lblDate.Text = dtData.Tables[0].Rows[0]["DateCol"].ToString().Split(' ')[0];
                        lblfamilycount.Text = dtData.Tables[0].Rows[0]["NoOFLandAcquisition"].ToString();
                        lblsocialimpactreport.Text = dtData.Tables[0].Rows[0]["SummaryOfSocialImpactAssessmentRTP"].ToString();
                        lblsocialimpactsection4.Text = dtData.Tables[0].Rows[0]["UnderSubSaction-(4)OF(40)Act DC- Study under Sact-4ActBeExempted"].ToString() == "" ? "___________" : dtData.Tables[0].Rows[0]["UnderSubSaction-(4)OF(40)Act DC- Study under Sact-4ActBeExempted"].ToString();
                        lbldisplacementreason.Text = dtData.Tables[0].Rows[0]["ReasonsForDisplacement"].ToString();
                        lblgono.Text = dtData.Tables[0].Rows[0]["Saction-43(1)Act JC AdminstratorIssused"].ToString();
                        lblsec43date.Text = dtData.Tables[0].Rows[0]["Saction-43(1)Act JC AdminstratorIssused Date"].ToString();
                        lblDistrictName.Text = dtData.Tables[0].Rows[0]["DistName"].ToString();
                        lblPlace.Text = dtData.Tables[0].Rows[0]["DistName"].ToString();
                        QRCodeGeneration(pid, dtData.Tables[0].Rows[0]["DistName"].ToString());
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

        private void QRCodeGeneration(string PNID, string dist)
        {
            string path = string.Empty;
            try
            {

                QRCodeGenerator ObjMain = new QRCodeGenerator();
                QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);

                ObjQR = ObjMain.CreateQrCode("PN ID :" + PNID.Trim() + "\n" + "District Name :" + dist.ToUpper(), QRCoder.QRCodeGenerator.ECCLevel.Q, true);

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

                UsersBAL objbal = new UsersBAL();
                DataSet ds = new DataSet();

                ds = objbal.GetPNData(pnid);
                //if (dtData.Tables[0].Rows.Count > 0)
                //{
                //    //divAG1.Visible = true;
                //    gvAgri1.DataSource = dtData.Tables[0];
                //    gvAgri1.DataBind();
                //}
                //else
                //{
                //    gvAgri1.Visible = false;
                //}



                #region " AG "

                DataTable dt1 = new DataTable();
                DataTable dt2 = new DataTable();
                DataTable dt3 = new DataTable();
                DataTable dt4 = new DataTable();
                DataTable dt5 = new DataTable();

                AG1.Visible = false;
                AG2.Visible = false;
                AG3.Visible = false;
                AG4.Visible = false;
                AG5.Visible = false;

                if (ds.Tables.Count > 4)
                {
                    dt1 = ds.Tables[0];
                    dt2 = ds.Tables[1];
                    dt3 = ds.Tables[2];
                    dt4 = ds.Tables[3];
                    dt5 = ds.Tables[4];
                    if (dt2.Rows.Count > 0)
                    {
                        AG1.Visible = true;
                    }
                    if (dt3.Rows.Count > 0)
                    {
                        AG2.Visible = true;
                    }
                    if (dt4.Rows.Count > 0)
                    {
                        AG3.Visible = true;
                    }
                    if (dt5.Rows.Count > 0)
                    {
                        AG4.Visible = true;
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

                NAG1.Visible = false;
                NAG2.Visible = false;
                NAG3.Visible = false;
                NAG4.Visible = false;

                if (ds.Tables.Count > 9)
                {
                    dtNonAG1 = ds.Tables[5];
                    dtNonAG2 = ds.Tables[6];
                    dtNonAG3 = ds.Tables[7];
                    dtNonAG4 = ds.Tables[8];
                    dtNonAG5 = ds.Tables[9];

                    if (dtNonAG1.Rows.Count > 0)
                    {
                        AG5.Visible = true;
                    }
                    if (dtNonAG2.Rows.Count > 0)
                    {
                        NAG1.Visible = true;
                    }
                    if (dtNonAG3.Rows.Count > 0)
                    {
                        NAG2.Visible = true;
                    }
                    if (dtNonAG4.Rows.Count > 0)
                    {
                        NAG3.Visible = true;
                    }
                    if (dtNonAG5.Rows.Count > 0)
                    {
                        NAG4.Visible = true;
                    }

                    //if (dtNonAG1.Rows.Count > 0)
                    //{
                    //    trNonAG1.Visible = true;
                    //    trNonAG2.Visible = true;
                    //}
                    BindNonAgriculture(dtNonAG1, dtNonAG2, dtNonAG3, dtNonAG4, dtNonAG5);
                }
                #endregion



            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
        }


        private void BindAgriculture(DataTable dt1, DataTable dt2, DataTable dt3, DataTable dt4, DataTable dt5)
        {
            try
            {
                #region " AG1 "
                if (dt1.Rows.Count > 0)
                {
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