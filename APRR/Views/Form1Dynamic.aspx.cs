using BAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class Form1Dynamic : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                //if (Session["LoginUserName"] == null)
                //{
                //    Response.Redirect("/APRR/Views/Login.aspx");
                //}
                //else
                //{
                if (!IsPostBack)
                {
                    if (Request.QueryString["t"] != "")
                    {
                        string ProjectId = Request.QueryString["t"];
                        BindReports(ProjectId);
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

                        //trNonAG1.Visible = false;
                        //trNonAG2.Visible = false;

                        //BindReports(ProjectId);
                        lblFProjectId.Text = ProjectId;
                        lblAProjectId.Text = ProjectId;
                        lblA2ProjectId.Text = ProjectId;
                        lblA3ProjectId.Text = ProjectId;

                        //lblProjectIDAG1.Text = ProjectId;
                        //lblProjectIDAG2.Text = ProjectId;
                        //lblProjectIDAG3.Text = ProjectId;
                        //lblProjectIDAG4.Text = ProjectId;
                        //lblProjectIDAG5.Text = ProjectId;

                        //lblProjectIDNAG1.Text = ProjectId;
                        //lblProjectIDNAG2.Text = ProjectId;
                        //lblProjectIDNAG3.Text = ProjectId;
                        //lblProjectIDNAG4.Text = ProjectId;
                        //lblProjectIDNAG5.Text = ProjectId;


                        // }
                    }
                }
            }

            catch (Exception)
            {

                throw;

            }
        }


        public void BindReports(string ProjectId)
        {
            try
            {
                decimal GTotSaleExtent = 0, GAreaUnderRequisition = 0;
                DataSet ds = new DataSet();
                UsersBAL ubal = new UsersBAL();
                ds = ubal.GetAppendixReportsDataDynamic(ProjectId); 
                if (ds.Tables[0].Rows.Count > 0)
                {
                    // lblName.Text = "నవీన్";
                    lblName.Text = ds.Tables[0].Rows[0]["DeptName"].ToString();
                    //lblName.Text = "";
                    lblDesignationName.Text = ds.Tables[0].Rows[0]["Designation"].ToString();
                    lblDistrict.Text = ds.Tables[0].Rows[0]["DistName"].ToString();
                    lblAcquire.Text = ds.Tables[0].Rows[0]["Acres"].ToString();
                    lblProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblFProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblAProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblA2ProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblA3ProjectName.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();
                    lblNameproject.Text = ds.Tables[0].Rows[0]["Project_Name"].ToString();

                 

                }
                if (ds.Tables[1].Rows.Count > 0)
                {
                    lblProject.Text = ds.Tables[1].Rows[0]["Project_Name"].ToString();
                    lblDistricName.Text = ds.Tables[1].Rows[0]["DistName"].ToString();
                    lblMandalName.Text = ds.Tables[1].Rows[0]["MandalName"].ToString();
                    lblVillageName.Text = ds.Tables[1].Rows[0]["VillageName"].ToString();
                    lblappendix1district.Text = ds.Tables[1].Rows[0]["DistName"].ToString();
                    lblappendix1mandal.Text = ds.Tables[1].Rows[0]["MandalName"].ToString();
                    lblappendix1village.Text = ds.Tables[1].Rows[0]["VillageName"].ToString();
                    lblAreaAgri.Text = ds.Tables[1].Rows[0]["Area_Agri_Land"].ToString();
                    lblReason.Text = ds.Tables[1].Rows[0]["Reason_Agri"].ToString();
                }
                if (ds.Tables[3].Rows.Count > 0)
                {
                    lblReason2.Text = ds.Tables[3].Rows[0]["Reason_NonAgri"].ToString();
                }
                if (ds.Tables[5].Rows.Count > 0)
                {
                    lblNameOfProject.Text = ds.Tables[5].Rows[0]["NameOfProject"].ToString();
                    lblDepartment.Text = ds.Tables[5].Rows[0]["NameOfDept"].ToString();
                    lblDesignation.Text = ds.Tables[5].Rows[0]["Requisition_Sign"].ToString();
                    lblPurpose.Text = ds.Tables[5].Rows[0]["PurposeOfAcquisition"].ToString();
                    lblReq1.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 2(1) of the Act by the GovDepartment"].ToString();
                    lblReq2.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 2(1)(a) to 2(1) (f) of the Act"].ToString();
                    lblReq3.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 2(2) (a) or (b) of the Act"].ToString();
                    lblFamilies.Text = ds.Tables[5].Rows[0]["How many families are affected as described u/s 3(c)(i) to (vi) of the Act"].ToString();
                    lblReq4.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 40 of the Act"].ToString();
                    lblGround.Text = ds.Tables[5].Rows[0]["Whether the requisition is filed u/s 40 of the Act on what ground"].ToString();
                    lblLandacquired.Text = ds.Tables[5].Rows[0]["land to be acquired already been taken over form the owners by private negotiation"].ToString();
                    lblDate.Text = ds.Tables[5].Rows[0]["what date and on what terms"].ToString();
                    lblDateofissue.Text = ds.Tables[5].Rows[0]["Date of issue of administrative approval for the project"].ToString();
                    lblDelayReason.Text = ds.Tables[5].Rows[0]["Reasons for delay in filing requisition"].ToString();
                    lblpossession.Text = ds.Tables[5].Rows[0]["By what time possession of the land is required"].ToString();
                }

                if (ds.Tables[6].Rows.Count > 0)
                {
                    lblDeparmentLetter.Text = ds.Tables[6].Rows[0]["DeptLetterNo"].ToString();
                    lblDeptDate.Text = ds.Tables[6].Rows[0]["Dated"].ToString();
                    lblEstimateCost.Text = ds.Tables[6].Rows[0]["EstimatedCostOfProject"].ToString();
                }
                if (ds.Tables[9].Rows.Count > 0)
                {
                    lbltotalareaunderrequisitionagri.Text= ds.Tables[9].Rows[0]["Agri_Total"].ToString(); 
                    lbltotalareaunderrequisitionnonagri.Text= ds.Tables[9].Rows[0]["Non_Agri_Total"].ToString();
                }
                if (ds.Tables[10].Rows.Count > 0)
                {
                    pnlappendix1agri.Visible = true;
                    repappendix1agri.DataSource = ds.Tables[10];
                    repappendix1agri.DataBind();
                    decimal TotSaleExtent = 0, AreaUnderRequisition = 0;
                 
                 
                    foreach (DataRow ext in ds.Tables[10].Rows)
                    {
                        TotSaleExtent += Convert.ToDecimal(ext["Agri_Total"].ToString());
                    
                    }
                  

                    Label lblagritotal = repappendix1agri.Controls[repappendix1agri.Controls.Count - 1].Controls[0].FindControl("lblagritotal") as Label;
                    lblagritotal.Text = TotSaleExtent.ToString();
                }
                else
                {
                    pnlappendix1agri.Visible = false;
                }

                if (ds.Tables[11].Rows.Count > 0)
                {
                    pnlappendix1nonagri.Visible = true;
                    repappendix1nonagri.DataSource= ds.Tables[11];
                    repappendix1nonagri.DataBind();

                    decimal TotSaleExtent = 0, AreaUnderRequisition = 0;


                    foreach (DataRow ext in ds.Tables[11].Rows)
                    {
                        TotSaleExtent += Convert.ToDecimal(ext["Non_Agri_Total"].ToString());

                    }
                    Label lblnonagritotal = repappendix1nonagri.Controls[repappendix1nonagri.Controls.Count - 1].Controls[0].FindControl("lblnonagritotal") as Label;
                    lblnonagritotal.Text = TotSaleExtent.ToString();
                }
                else
                {
                    pnlappendix1nonagri.Visible = false;
                }
                List<DataTable> lstagri= SplitDataTableTomultipleAgri(ds.Tables[7], 30);
                List<DataTable> lstNonagri = SplitDataTableTomultipleAgri(ds.Tables[8], 30);
                GridView gv = new GridView();
                Label lblPIDAG1 = new Label();
                Label lblPNameAG1 = new Label();
                Label lblPIDNonAG1 = new Label();
                Label lblPNameNonAG1 = new Label();
                if (lstagri.Count>0)
                {
                    GTotSaleExtent = 0; GAreaUnderRequisition = 0;
                    lstargri.DataSource = lstagri;
                    lstargri.DataBind();
                    int totaltabs = lstagri.Count - 1;
                    foreach (DataRow ext in ds.Tables[7].Rows)
                    {
                        GTotSaleExtent += Convert.ToDecimal(ext["RSR_SubDivisionExtent"].ToString());
                        GAreaUnderRequisition += Convert.ToDecimal(ext["AreaUnderRequisition"].ToString());
                    }
                    for (int i = 0; i < lstargri.Items.Count; i++)
                    {
                        if (lstagri[i].Rows.Count>0)
                        {
                            decimal TotSaleExtent = 0, AreaUnderRequisition = 0;
                            DataTable dt = new DataTable();
                            dt = lstagri[i];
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
                            gv = (GridView)(lstargri.Items[i].FindControl("gvAgri1"));
                            lblPIDAG1 = (Label)(lstargri.Items[i].FindControl("lblProjectIDAG1"));
                            lblPIDAG1.Text = ProjectId;
                            lblPNameAG1 = (Label)(lstargri.Items[i].FindControl("lblProjecNameAG1"));
                            lblPNameAG1.Text = ds.Tables[5].Rows[0]["NameOfProject"].ToString();
                            gv.DataSource = dt;
                            gv.DataBind();
                        }
                     
                    }
                }
                if (lstNonagri.Count>0)
                {
                    if (lstNonagri[0].Rows.Count>0)
                    {
                        int totaltabs = lstNonagri.Count - 1;
                        lstnonagri.DataSource = lstNonagri;
                        lstnonagri.DataBind();
                        GTotSaleExtent = 0; GAreaUnderRequisition = 0;
                        foreach (DataRow ext in ds.Tables[8].Rows)
                        {
                            GTotSaleExtent += Convert.ToDecimal(ext["RSR_SubDivisionExtent"].ToString());
                            GAreaUnderRequisition += Convert.ToDecimal(ext["AreaUnderRequisition"].ToString());
                        }
                        for (int i = 0; i < lstnonagri.Items.Count; i++)
                        {
                            if (lstNonagri[i].Rows.Count > 0)
                            {
                                decimal TotSaleExtent = 0, AreaUnderRequisition = 0;
                                DataTable dt = new DataTable();
                                dt = lstNonagri[i];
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
                                lblPIDAG1 = (Label)(lstnonagri.Items[i].FindControl("lblProjectIDNAG1"));
                                lblPIDAG1.Text = ProjectId;
                                lblPNameAG1 = (Label)(lstnonagri.Items[i].FindControl("lblProjecNameNAG1"));
                                lblPNameAG1.Text = ds.Tables[5].Rows[0]["NameOfProject"].ToString();
                                gv.DataSource = dt;
                                gv.DataBind();
                            }

                        }
                    }
                    else
                    {
                        divnonagri.Visible = false;
                    }
                
                }

            }
            catch (Exception)
            {

                throw;
            }

        }

        public  List<DataTable> SplitDataTableTomultipleAgri(DataTable originalTable, int batchSize)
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

        public List<DataTable> SplitDataTableTomultipleNonAgri(DataTable originalTable, int batchSize)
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