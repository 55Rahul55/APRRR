using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using Microsoft.Reporting.WebForms;
using System.IO;

namespace APRR.Views
{
    public partial class FormIXProfarmaGenarationTest : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)

        {
            try
            {
                Page.MaintainScrollPositionOnPostBack = true;
                //ReportViewer1.ReportExport += new ReportViewer1_ReportExport(sender,ReportExportEventArgs);


                if (Session["LoginUserName"] == null)
                {
                    Response.Redirect("/APRR/Views/Login.aspx");
                }
                else
                {
                    if (!IsPostBack)
                    {

                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //string ProjectID = "", DistID = "";

                        string DistID = "", ProjectID = "", RequisitionNo = "", PNID = "", DDID = "";


                        if (portalUser != null)
                        {
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            //  ProjectID = portalUser.UserID.ToString();
                            hdndistid.Value = portalUser.District_ID.Trim();
                        }
                        BindProjects();



                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindProjects()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetProjectsAwardFormIXLandAquasition(hfuserid.Value.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlProjectName.DataSource = dtDist;
                        ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlProjectName.DataValueField = "ProjectID";
                        ddlProjectName.DataBind();
                    }
                }
                ddlProjectName.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindReqNo()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlReqNo.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetRequisitionNoAwardFormIXLandAquasition(ddlProjectName.SelectedValue.Trim(), hfuserid.Value.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlReqNo.DataSource = dtDist;
                        ddlReqNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlReqNo.DataValueField = "Registration_ID";
                        ddlReqNo.DataBind();
                    }
                }
                ddlReqNo.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindPNID()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlPN.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetPNIDAwardFormIXLandAquasition(hfuserid.Value.Trim(), ddlReqNo.SelectedValue.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlPN.DataSource = dtDist;
                        ddlPN.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlPN.DataValueField = "PNID";
                        ddlPN.DataBind();
                    }
                }
                ddlPN.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindDDID()
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlDDID.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetDDFormIXLandAquasition(portalUser.District_ID.Trim(), ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
                                                        ddlPN.SelectedValue.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlDDID.DataSource = dtDist;
                        ddlDDID.DataTextField = "DDID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlDDID.DataValueField = "DDID";
                        ddlDDID.DataBind();
                    }
                }
                ddlDDID.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        //public void BindAwards()
        //{
        //    //UsersBAL ubal = new UsersBAL();
        //    Appendix1Bal objbal = new Appendix1Bal();
        //    string did = hdndistid.Value;
        //    string pid = ddlProjectName.SelectedValue.ToString();
        //    string Appid = ddlReqNo.SelectedValue.ToString();
        //    string PNID = ddlPN.SelectedValue.ToString();
        //    string DDID = ddlDDID.SelectedValue.ToString();
        //    DataSet adt = objbal.GetAwardNoLandAquasition(did, pid, Appid, PNID, DDID);
        //    ddlaward.Items.Clear();
        //    if (adt.Tables[0].Rows.Count > 0)
        //    {
        //        ddlaward.DataSource = adt.Tables[0];
        //        ddlaward.DataTextField = "Award_No"; //ProjectID,UPPER(Project_Name) AS Project_Name
        //        ddlaward.DataValueField = "Award_No";
        //        ddlaward.DataBind();
        //    }
        //    ddlaward.Items.Insert(0, new ListItem("Select", "00"));
        //}

        public void BindSurveys()
        {
            //UsersBAL ubal = new UsersBAL();
            Appendix1Bal objbal = new Appendix1Bal();
            string did = hdndistid.Value;
            string pid = ddlProjectName.SelectedValue.ToString();
            string Appid = ddlReqNo.SelectedValue.ToString();
            string PNID = ddlPN.SelectedValue.ToString();
            string DDID = ddlDDID.SelectedValue.ToString();
            string Aid = ddlaward.SelectedValue.ToString();
            DataSet adt = objbal.GetSurveyNoLandAquasition(did, pid, Appid, PNID, DDID, Aid,"");
            ddlsurveyno.Items.Clear();
            if (adt.Tables[0].Rows.Count > 0)
            {
                ddlsurveyno.DataSource = adt.Tables[0];
                ddlsurveyno.DataTextField = "value"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlsurveyno.DataValueField = "value";
                ddlsurveyno.DataBind();
            }
            ddlsurveyno.Items.Insert(0, new ListItem("Select", "00"));
        }

        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00")
            {
                BindReqNo();
                ddlPN.Items.Clear();
                ddlDDID.Items.Clear();
                ddlaward.Items.Clear();
                ddlsurveyno.Items.Clear();
                ddlDDID.Items.Clear();
                //pnlform.Visible = false;
            }
            else
            {
                ddlReqNo.Items.Clear();
                ddlPN.Items.Clear();
                ddlDDID.Items.Clear();
                ddlaward.Items.Clear();
                ddlsurveyno.Items.Clear();
                //pnlform.Visible = false;
            }

        }

        protected void ddlReqNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00")
            {
                BindPNID();
                ddlDDID.Items.Clear();
                ddlaward.Items.Clear();
                ddlsurveyno.Items.Clear();
                // pnlform.Visible = false;
            }
        }

        protected void ddlPN_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00")
            {
                BindDDID();

                ddlaward.Items.Clear();
                ddlsurveyno.Items.Clear();
                //pnlform.Visible = false;

            }
        }

        //protected void ddlDDID_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00")
        //    {
        //        BindAwards();

        //        ddlsurveyno.Items.Clear();
        //        // pnlform.Visible = false;

        //    }
        //}

        protected void ddlaward_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00" && ddlaward.SelectedValue.ToString() != "00")
                {
                    BindSurveys();
                    //pnlform.Visible = false;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlsurveyno_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00" && ddlaward.SelectedValue.ToString() != "00" && ddlsurveyno.SelectedValue.ToString() != "00")
                {
                    // BindData();
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        public void getdata(string did, string ProjectID, string RequisitionNo, string PIN, string DDID, string Land_Parcel_SurveyNo, string AwardNo)
        {
            try
            {
                //(@did ,@ProjectID ,@RequisitionNo ,@PIN ,@DDID , @Land_Parcel_SurveyNo ,@AwardNo)

                divdt.Visible = true;
                string strReportName = ""; strReportName = "FormIX";
                ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
                ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
                ReportParameter[] parms = new ReportParameter[7];
                parms[0] = new ReportParameter("did", did);
                parms[1] = new ReportParameter("ProjectID", ProjectID);
                parms[2] = new ReportParameter("RequisitionNo", RequisitionNo);
                parms[3] = new ReportParameter("PIN", PIN);
                parms[4] = new ReportParameter("DDID", DDID);
                parms[5] = new ReportParameter("Land_Parcel_SurveyNo", Land_Parcel_SurveyNo);
                parms[6] = new ReportParameter("AwardNo", AwardNo);
                this.ReportViewer1.ServerReport.SetParameters(parms);
                this.ReportViewer1.ServerReport.Refresh();
                ReportViewer1.AsyncRendering = false;
                // h1report.InnerText = "Test Report";// + " Report";


            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        protected void btnGenerate_Click(object sender, EventArgs e)
        {
            try
            {
                string Distid = string.Empty;

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                Distid = portalUser.District_ID.ToString();

                getdata(Distid,
                    ddlProjectName.SelectedValue.ToString(),
                    ddlReqNo.SelectedValue.ToString(),
                    ddlPN.SelectedValue.ToString(),
                    ddlDDID.SelectedValue.ToString(),
                     ddlsurveyno.SelectedValue.ToString(),
                    ddlaward.SelectedValue.ToString());

                //DataLoad();

                Guid id = Guid.NewGuid();

                string path = ConfigurationManager.AppSettings["ProformaDocs"] + "\\"+ id.ToString() + ".pdf";

                //dynamic savePath2 = (path + id.ToString() + ".pdf");
                //SavePDF(ReportViewer1, path);
                PDFExport(path);
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }

        private void PDFExport(string path)
        {

            string Distid = string.Empty;

            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            Distid = portalUser.District_ID.ToString();

            string strReportName = ""; strReportName = "FormIX";
            ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
            ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
            ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
            ReportParameter[] parms = new ReportParameter[7];
            parms[0] = new ReportParameter("did", Distid);
            parms[1] = new ReportParameter("ProjectID", ddlProjectName.SelectedValue.Trim());
            parms[2] = new ReportParameter("RequisitionNo", ddlReqNo.SelectedValue.Trim());
            parms[3] = new ReportParameter("PIN", ddlPN.SelectedValue.Trim());
            parms[4] = new ReportParameter("DDID", ddlDDID.SelectedValue.Trim());
            parms[5] = new ReportParameter("Land_Parcel_SurveyNo", ddlsurveyno.SelectedValue.Trim());
            parms[6] = new ReportParameter("AwardNo", ddlaward.SelectedValue.Trim());
            this.ReportViewer1.ServerReport.SetParameters(parms);
            this.ReportViewer1.ServerReport.Refresh();
            ReportViewer1.AsyncRendering = false;

            string[] streamids;
            string minetype;
            string encod;
            string fextension;
            string deviceInfo =
              "<DeviceInfo>" +
              "  <OutputFormat>EMF</OutputFormat>" +
              "  <PageWidth>8.5in</PageWidth>" +
              "  <PageHeight>11in</PageHeight>" +
              "  <MarginTop>0.25in</MarginTop>" +
              "  <MarginLeft>0.25in</MarginLeft>" +
              "  <MarginRight>0.25in</MarginRight>" +
              "  <MarginBottom>0.25in</MarginBottom>" +
              "</DeviceInfo>";
            Warning[] warnings;
            byte[] rpbybe = ReportViewer1.LocalReport.Render("PDF", deviceInfo, out minetype, out encod, out fextension, out streamids,
               out warnings);
            using (FileStream fs = new FileStream(path, FileMode.Create))
            {
                fs.Write(rpbybe, 0, rpbybe.Length);
            }

        }

            public void SavePDF(ReportViewer viewer,string savePath)
        {
            try
            {
                byte[] Bytes = viewer.LocalReport.Render(format: "PDF", deviceInfo: "");

                using (FileStream stream = new FileStream(savePath, FileMode.Create))
                {
                    stream.Write(Bytes, 0, Bytes.Length);
                }

            }
            catch (Exception)
            {

                throw;
            }
        }


        private void DataLoad()
        {
            try
            {
                Warning[] warnings;
                string[] streamIds;
                string contentType;
                string encoding;
                string extension;

                //Export the RDLC Report to Byte Array.
                byte[] bytes = ReportViewer1.LocalReport.Render("PDF", null, out contentType, out encoding, out extension, out streamIds, out warnings);


                //string path = @ "G:\Article\RdlcWriteOnServer\PDF\";  


                Guid id = Guid.NewGuid();

                string path = ConfigurationManager.AppSettings["ProformaDocs"] +"\\";

                dynamic savePath2 = (path + id.ToString() + ".pdf");

                // byte[] bytes = viewer.LocalReport.Render("PDF", null, out mimeType, out encoding, out extension, out streamids, out warnings);

                FileStream file = default(FileStream);

                file = new FileStream(savePath2, FileMode.Create);
                file.Write(bytes, 0, bytes.Length);

                file.Close();
                file.Dispose();

                //return savePath2;
            }
            catch (Exception)
            {

                throw;
            }
        }



        //ReportErrorEventArgs
        //ReportExportEventArgs
        //private void ReportViewer1_ReportExport(object sender, Microsoft.Reporting.WebForms.ReportExportEventArgs e)
        //{
        //    e.Cancel = true;
        //    var path = "File";
        //    //MessageBox.Show(string.Format("Exported to {0}", path));

        //    //string mimeType;
        //    //string encoding;
        //    //string fileNameExtension;
        //    //string[] streams;
        //    //Microsoft.Reporting.WinForms.Warning[] warnings;

        //    //Microsoft.Reporting.WinForms.Report report;
        //    //if (reportViewer1.ProcessingMode == Microsoft.Reporting.WinForms.ProcessingMode.Local)
        //    //    report = reportViewer1.LocalReport;
        //    //else
        //    //    report = reportViewer1.ServerReport;

        //    //var bytes = report.Render(e.Extension.Name, e.DeviceInfo,
        //    //                Microsoft.Reporting.WinForms.PageCountMode.Actual, out mimeType,
        //    //                out encoding, out fileNameExtension, out streams, out warnings);

        //    //var path = string.Format(@"d:\file.{0}", fileNameExtension);
        //    //System.IO.File.WriteAllBytes(path, bytes);


        //    //MessageBox.Show(string.Format("Exported to {0}", path));
        //}



    }
}