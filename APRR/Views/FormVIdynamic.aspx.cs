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

namespace APRR.Views
{
    public partial class FormVIdynamic : System.Web.UI.Page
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
                    dtData = objbal.GET_Form6A(pid);
                    if (dtData.Tables[0].Rows.Count > 0)
                    {
                        lblpnid.Text = pnid;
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
                GridView gv = new GridView();
                ds = objbal.GetPNDataDynamic(pnid);
                if (ds.Tables[0].Rows.Count>0)
                {
                    List<DataTable> lstagris = SplitDataTableTomultipleAgri(ds.Tables[0], 25);
                    if (lstagris.Count > 0)
                    {
                        lstagri.DataSource = lstagris;
                        lstagri.DataBind();
                        for (int i = 0; i < lstagri.Items.Count; i++)
                        {
                            if (lstagris[i].Rows.Count > 0)
                            {
                                gv = (GridView)(lstagri.Items[i].FindControl("gvAgri1"));
                             
                                gv.DataSource = lstagris[i];
                                gv.DataBind();
                            }

                        }
                    }
                }
                if (ds.Tables[1].Rows.Count > 0)
                {
                    List<DataTable> lstnonagrirec = SplitDataTableTomultipleAgri(ds.Tables[1], 25);
                    if (lstnonagrirec.Count > 0)
                    {
                        lstnonagri.DataSource = lstnonagrirec;
                        lstnonagri.DataBind();
                        for (int i = 0; i < lstnonagri.Items.Count; i++)
                        {
                            if (lstnonagrirec[i].Rows.Count > 0)
                            {
                                gv = (GridView)(lstnonagri.Items[i].FindControl("gvNonAgri1"));

                                gv.DataSource = lstnonagrirec[i];
                                gv.DataBind();
                            }

                        }
                    }
                }

                #region " AG "




                #endregion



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