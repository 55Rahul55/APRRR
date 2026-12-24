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
using System.Drawing;

namespace APRR.Views
{
    public partial class DownloadPdf : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //exec Get_Determinaion_MV '15','CRR00041','202212000056','PN202212080073','20'
            try
            {
                if (Session["LoginUserName"] == null)
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                        }

                        string DistID = "5", ProjectID = "CRR00048", RequisitionNo = "202212000073", PNID = "PN202212120095", DDID = "DD202212120020";
                        //string DistID = "7", ProjectID = "CRR00034", RequisitionNo = "202212000049", PNID = "PN202212100075", DDID = "DD202212120006";
                        //string DistID = "", ProjectID = "", RequisitionNo = "", PNID = "", DDID = "";
                        if (Session["MV"] != null)
                        {
                            string[] ary = Session["MV"].ToString().Split('|');
                            if (ary.Length > 0)
                            {
                                DistID = portalUser.District_ID;
                                ProjectID = ary[0];
                                hdnProjectID.Value = ProjectID;
                                RequisitionNo = ary[1];
                                PNID = ary[2];
                                DDID = ary[3];
                            }
                        }
                        StaticLandParcel();
                        //BindDistricts();

                        //ddlDistrict.ClearSelection();
                        //ddlDistrict.Items.FindByValue(DistID).Selected = true;
                        //ddlDistrict.Enabled = false;

                        //Appendix1Bal objbal = new Appendix1Bal();

                        //#region " Projects "
                        //DataTable dtProjects = new DataTable();
                        //ddlProjectName.Items.Clear();
                        //if (portalUser != null)
                        //{
                        //    dtProjects = objbal.GetProjectsAward(hfuserid.Value.Trim(), portalUser.District_ID.Trim());
                        //    if (dtProjects.Rows.Count > 0)
                        //    {
                        //        ddlProjectName.DataSource = dtProjects;
                        //        ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        //        ddlProjectName.DataValueField = "ProjectID";
                        //        ddlProjectName.DataBind();
                        //    }
                        //}
                        //ddlProjectName.Items.Insert(0, new ListItem("Select", ""));
                        //ddlProjectName.ClearSelection();
                        //ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                        //ddlProjectName.Enabled = false;
                        //#endregion

                        //#region " Req No "
                        //DataTable dtRenNo = new DataTable();
                        //ddlReqNo.Items.Clear();
                        //if (portalUser != null)
                        //{
                        //    dtRenNo = objbal.GetRequisitionNoAward(ddlProjectName.SelectedValue.Trim(), hfuserid.Value.Trim(), portalUser.District_ID.Trim());
                        //    if (dtRenNo.Rows.Count > 0)
                        //    {
                        //        ddlReqNo.DataSource = dtRenNo;
                        //        ddlReqNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        //        ddlReqNo.DataValueField = "Registration_ID";
                        //        ddlReqNo.DataBind();
                        //    }
                        //}
                        //ddlReqNo.Items.Insert(0, new ListItem("Select", ""));
                        //ddlReqNo.ClearSelection();
                        //ddlReqNo.Items.FindByValue(RequisitionNo).Selected = true;
                        //ddlReqNo.Enabled = false;
                        //#endregion

                        //#region " PN No "
                        //DataTable dtPN = new DataTable();
                        //ddlPN.Items.Clear();
                        //if (portalUser != null)
                        //{
                        //    dtPN = objbal.GetPNIDAward(hfuserid.Value.Trim(), ddlReqNo.SelectedValue.Trim(), portalUser.District_ID.Trim());
                        //    if (dtPN.Rows.Count > 0)
                        //    {
                        //        ddlPN.DataSource = dtPN;
                        //        ddlPN.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        //        ddlPN.DataValueField = "PNID";
                        //        ddlPN.DataBind();
                        //    }
                        //}
                        //ddlPN.Items.Insert(0, new ListItem("Select", ""));
                        //ddlPN.ClearSelection();
                        //ddlPN.Items.FindByValue(PNID).Selected = true;
                        //ddlPN.Enabled = false;
                        //#endregion

                        //#region " DD No "
                        //DataTable dtDD = new DataTable();
                        //ddlDDID.Items.Clear();
                        //if (portalUser != null)
                        //{
                        //    dtDD = objbal.GetDDAward(portalUser.District_ID.Trim(), ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
                        //                                ddlPN.SelectedValue.Trim());
                        //    if (dtDD.Rows.Count > 0)
                        //    {
                        //        ddlDDID.DataSource = dtDD;
                        //        ddlDDID.DataTextField = "DDID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        //        ddlDDID.DataValueField = "DDID";
                        //        ddlDDID.DataBind();
                        //    }
                        //}
                        //ddlDDID.Items.Insert(0, new ListItem("Select", ""));
                        //ddlDDID.ClearSelection();
                        //ddlDDID.Items.FindByValue(DDID).Selected = true;
                        //ddlDDID.Enabled = false;
                        //#endregion


                        //BindLandParcelFinalValuation(DistID, ProjectID, RequisitionNo, PNID, DDID);
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }


        public void BindDistricts()
        {

            UsersBAL objbal = new UsersBAL();
            DataTable dtDist = new DataTable();
            ddlDistrict.Items.Clear();
            try
            {
                dtDist = objbal.Get_Districts();
                if (dtDist.Rows.Count > 0)
                {
                    ddlDistrict.DataSource = dtDist;
                    ddlDistrict.DataTextField = "DistName"; //DistID	DistName	
                    ddlDistrict.DataValueField = "DistID";
                    ddlDistrict.DataBind();
                }
                ddlDistrict.Items.Insert(0, new ListItem("Select", ""));

            }
            catch (Exception ex)
            {


            }

        }

        public void BindLandParcelFinalValuation(string DistID, string ProjectID, string RequisitionNo, string PINID, string DDID)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();


                DataTable dtMV = new DataTable();

                dtMV = objbal.GetLandParcelWiseFinalMVValuation(DistID, ProjectID.Trim(), RequisitionNo, PINID.Trim(), DDID);

                if (dtMV.Rows.Count > 0)
                {
                    for (int i = 0; i < dtMV.Rows.Count; i++)
                    {
                        string SurveyNo = "";
                        SurveyNo = dtMV.Rows[i]["RSNo"].ToString();
                        hdnStatus.Value = SurveyNo;
                    }
                    grdFinalVal.DataSource = dtMV;
                    grdFinalVal.DataBind();


                }

                DataTable dtSurveyNo = new DataTable();
                ddlSurveyNo.Items.Clear();
                dtSurveyNo = objbal.GetSurveyNoAward(DistID, ProjectID.Trim(), RequisitionNo, PINID.Trim(), DDID.Trim());
                if (dtSurveyNo.Rows.Count > 0)
                {
                    ddlSurveyNo.DataSource = dtSurveyNo;
                    ddlSurveyNo.DataTextField = "RSR_SurveyNo"; //B.IDK,B.RSR_SurveyNo
                    ddlSurveyNo.DataValueField = "IDK";
                    ddlSurveyNo.DataBind();
                }
                ddlSurveyNo.Items.Insert(0, new ListItem("Select", ""));
                ddlSurveyNo.ClearSelection();
                ddlSurveyNo.Items.FindByText(hdnStatus.Value).Selected = true;
                ddlSurveyNo.Enabled = false;




            }
            catch (Exception ex)
            {

                throw ex;
            }
        }

        //protected void grdFinalVal_PreRender(object sender, EventArgs e)
        //{

        //    try
        //    {
        //        if (grdFinalVal.Rows.Count > 0)
        //        {
        //            grdFinalVal.UseAccessibleHeader = true;
        //            grdFinalVal.HeaderRow.TableSection = TableRowSection.TableHeader;
        //            grdFinalVal.FooterRow.TableSection = TableRowSection.TableFooter;

        //        }
        //    }
        //    catch (Exception)
        //    {

        //        throw;
        //    }
        //}
        protected void OnDataBound(object sender, EventArgs e)
        {
            GridViewRow row = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Normal);
            TableHeaderCell cell = new TableHeaderCell();
            cell.Text = "1";
            cell.ColumnSpan = 1;
            row.Controls.Add(cell);

            cell = new TableHeaderCell();
            cell.ColumnSpan = 2;
            cell.Text = "Employees";
            row.Controls.Add(cell);

            row.BackColor = ColorTranslator.FromHtml("#3AC0F2");
            grdFinalVal.HeaderRow.Parent.Controls.AddAt(0, row);
        }

        protected void btnPDF_Click(object sender, EventArgs e)
        {

        }
        public void StaticLandParcel()
        {
            //<% --Sl.No  R.S No  Type of land Extent in Acres Reg.Date(pn - 3 Years)  Doc.No / Year Doc.Type(Sale / agreement)  sale extent in Acres sale value Sale value per Acre Accepted/ Discounted    Remarks if it is Discounted--%>
            //RSNo Name_Address_IntrstedPersion  Extent_Under_LA_Accress Market_Value_Acre
            //                    Total_Market_Value Factor_Value Amount_Allowed_Trees Amount_Allowed_Crops
            //                    Compensition_Property Solatium Additional_Market_Values_12_Percentage
            //                   Total_Compensition
            DataTable dtParcel = new DataTable();
            dtParcel.Columns.AddRange(new DataColumn[12] { new DataColumn("RSNo"), new DataColumn("Name_Address_IntrstedPersion"),
                new DataColumn("Extent_Under_LA_Accress"), new DataColumn("Market_Value_Acre"), new DataColumn("Total_Market_Value"),
                new DataColumn("Factor_Value"), new DataColumn("Amount_Allowed_Trees"), new DataColumn("Amount_Allowed_Crops"),
                new DataColumn("Compensition_Property"), new DataColumn("Solatium"),new DataColumn("Additional_Market_Values_12_Percentage"), new DataColumn("Total_Compensition") });
            dtParcel.Rows.Add("A", "A", "A", "A", "A", "A", "A", "A", "A", "A", "A", "A");
            grdFinalVal.DataSource = dtParcel;
            grdFinalVal.DataBind();

            //gvFinal2.DataSource = dtParcel;
            //gvFinal2.DataBind();

        }

     

        //protected void grdFinalVal_RowCreated(object sender, GridViewRowEventArgs e)
        //{
        //    //cast the sender back to a gridview
        //    GridView gv = sender as GridView;

        //    //check if the row is the header row
        //    if (e.Row.RowType == DataControlRowType.Header)
        //    {
        //        //create the first row
        //        GridViewRow extraHeader1 = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Insert);
        //        extraHeader1.BackColor = Color.LightSalmon;

        //        TableCell cell1 = new TableCell();
        //        cell1.ColumnSpan = 1;
        //        cell1.Text = "RS&nbsp;No";
        //        extraHeader1.Cells.Add(cell1);

        //        TableCell cell2 = new TableCell();
        //        cell2.ColumnSpan = 3;
        //        cell2.Text = "Name&nbsp;and&nbsp;Address of the Interested Persons <br> (3)";
        //        extraHeader1.Cells.Add(cell2);

        //        //create the second row
        //        GridViewRow extraHeader2 = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Insert);
        //        extraHeader2.BackColor = Color.LightGreen;

        //        TableCell cell3 = new TableCell();
        //        cell3.ColumnSpan = 2;
        //        extraHeader2.Cells.Add(cell3);

        //        TableCell cell4 = new TableCell();
        //        cell4.Text = "A";
        //        extraHeader2.Cells.Add(cell4);

        //        TableCell cell5 = new TableCell();
        //        cell5.Text = "B";
        //        extraHeader2.Cells.Add(cell5);

        //        TableCell cell6 = new TableCell();
        //        cell6.Text = "C";
        //        extraHeader2.Cells.Add(cell6);

        //        //create the third row
        //        GridViewRow extraHeader3 = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Insert);
        //        extraHeader3.BackColor = Color.LightBlue;

        //        //loop all the columns and create a new cell for each
        //        for (int i = 0; i < gv.Columns.Count; i++)
        //        {
        //            TableCell cell = new TableCell();
        //            if (i == 0)
        //                cell.Text = "1";
                   
        //            else
        //                cell.Text = (i - 1).ToString();

        //            extraHeader3.Cells.Add(cell);
        //        }

        //        //add the new rows to the gridview
        //        gv.Controls[0].Controls.AddAt(0, extraHeader3);
        //        gv.Controls[0].Controls.AddAt(0, extraHeader2);
        //        gv.Controls[0].Controls.AddAt(0, extraHeader1);
        //    }
        //}

    }

}