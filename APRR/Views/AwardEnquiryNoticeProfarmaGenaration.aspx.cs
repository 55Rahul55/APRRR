using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using Microsoft.Reporting.WebForms;
using System.Data;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using QRCoder;

namespace APRR.Views
{
    public partial class AwardEnquiryNoticeProfarmaGenaration : System.Web.UI.Page
    {
        UsersBAL objbal = new UsersBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                Page.MaintainScrollPositionOnPostBack = true;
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
        #region DropDown Binding
        public void BindProjects()
        {
            try
            {

                DataTable dtDist = new DataTable();
                ddlprojectname.Items.Clear();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtDist = objbal.Get_ProjectName_6B(hdndistid.Value.Trim(), hfuserid.Value.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlprojectname.DataSource = dtDist;
                        ddlprojectname.DataTextField = "Project_Name"; // ProjectID	Project_Name
                        ddlprojectname.DataValueField = "ProjectID";
                        ddlprojectname.DataBind();
                    }
                }
                ddlprojectname.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindRequisitionID()
        {
            try
            {

                DataTable dtDist = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtDist = objbal.Get_RequisitionId_6B(ddlprojectname.SelectedItem.Value, hfuserid.Value.Trim(), hdndistid.Value.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlreqNo.DataSource = dtDist;
                        ddlreqNo.DataTextField = "Registration_ID"; // ProjectID	Project_Name
                        ddlreqNo.DataValueField = "Registration_ID";
                        ddlreqNo.DataBind();
                    }
                }
                ddlreqNo.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void NewBindPNID(string ProjectID, string ReqNo)
        {
            try
            {

                DataTable dtpin = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtpin = objbal.Get_PnID_By_Requisition(ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedItem.Value.Trim());
                    ddlpnid.Items.Clear();
                    if (dtpin.Rows.Count > 0)
                    {
                        string PNId = dtpin.Rows[0]["PNID"].ToString();
                        ddlpnid.DataSource = dtpin;
                        Session["PNData"] = dtpin;
                        ddlpnid.DataTextField = "PNID"; // PNID
                        ddlpnid.DataValueField = "PNID";
                        ddlpnid.DataBind();
                    }
                }
                ddlpnid.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception ex)
            {

                ex.Message.ToString();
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
                    dtDist = objbal.GetDDAwardFormIX(portalUser.District_ID.Trim(), ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim(),
                                                        ddlpnid.SelectedValue.Trim());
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
        public void BindSurveyNO(string ProjectID, string ReqNo, string PNID,string DDID, string LandType)
        {
            try
            {

                DataTable dtDist = new DataTable();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    dtDist = objbal.GetAwardSurveyNumbers(ddlprojectname.SelectedValue.ToString(), ddlreqNo.SelectedValue.ToString(), ddlpnid.SelectedValue.ToString(),ddlDDID.SelectedValue.ToString(), rdosixblandtyp.SelectedValue.ToString());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlsurveyno.DataSource = dtDist;
                        ddlsurveyno.DataTextField = "SurveyNo"; // ProjectID	Project_Name
                        ddlsurveyno.DataValueField = "SurveyNo";
                        ddlsurveyno.DataBind();
                    }
                }
                ddlreqNo.Items.Insert(0, new ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }


        #endregion

        #region Drop SelectionIndexChanged

        protected void rdosixblandtyp_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindProjects();
            // ddlprojectname.Items.Clear();
            ddlreqNo.Items.Clear();
            ddlpnid.Items.Clear();
            ddlDDID.Items.Clear();
            ddlsurveyno.Items.Clear();
            divdt.Visible = false;






        }
        protected void ddlprojectname_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                BindRequisitionID();
                divdt.Visible = false;
            }
            catch (Exception)
            {

                throw;
            }

        }
        protected void ddlreqNo_SelectedIndexChanged(object sender, EventArgs e)
        {

            if (ddlreqNo.SelectedValue.ToString() != "00" && ddlpnid.SelectedValue.ToString() != "00")
            {
                ddlpnid.Items.Clear();
                NewBindPNID(ddlprojectname.SelectedValue.Trim(), ddlreqNo.SelectedValue.Trim());
                divdt.Visible = false;

            }
            else
            {
                ddlpnid.Items.Clear();
                divdt.Visible = false;

            }

        }
        protected void ddlpnid_SelectedIndexChanged(object sender, EventArgs e)
        {

            if (ddlprojectname.SelectedValue.ToString() != "00" && ddlreqNo.SelectedValue.ToString() != "00" && ddlpnid.SelectedValue.ToString() != "00")
            {
                ddlDDID.Items.Clear();
               
                BindDDID();
                divdt.Visible = false;

            }
            else
            {
               
                ddlDDID.Items.Clear();
                divdt.Visible = false;


            }
        }

        protected void ddlDDID_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlreqNo.SelectedValue.ToString() != "00" && ddlpnid.SelectedValue.ToString() != "00")
                {
                    ddlsurveyno.Items.Clear();
                    BindSurveyNO(ddlprojectname.SelectedValue.ToString(), ddlreqNo.SelectedValue.ToString(), ddlpnid.SelectedValue.ToString(),ddlDDID.SelectedValue.ToString(), rdosixblandtyp.SelectedValue.ToString());
                    divdt.Visible = false;
                }
                else
                {
                    ddlsurveyno.Items.Clear();
                    divdt.Visible = false;

                }

            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        #endregion

        public void getdata(string LandType, string ProjectID, string RegNo, string Pnid, string DDID, string SurveyNo)
        {
            try
            {
                byte[] imgbyte = null;
                #region UpdateQR
                DataTable dt = objbal.GetAwardEnqNotice(LandType, ProjectID, RegNo, Pnid, SurveyNo, DDID);
                foreach (DataRow dr in dt.Rows)
                {
                    if (string.IsNullOrEmpty(dr["QR_Code"].ToString()))
                    {
                        QRCodeGenerator ObjMain = new QRCodeGenerator();
                        QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);

                        ObjQR = ObjMain.CreateQrCode("Award Enquiry Notice" + "\n" + "Name of the project: " + dr["Project_Name"].ToString() + "\n" + "District: " + dr["DistName"].ToString() + "\n" + "Mandal: " + dr["MandalName"].ToString() + "\n" + "Village: " + dr["VillageName"].ToString() + "\n" + "Pattadar Name: " + dr["Pattadar_Name"].ToString() + "\n" + "Survey No.: " + dr["Survey_No"].ToString() + "\n" + "Extent: " + dr["Extent"].ToString(), QRCoder.QRCodeGenerator.ECCLevel.Q, true);

                        System.Drawing.Bitmap imgBit = ObjQR.GetGraphic(6, "#000000", "#fefae4");
                        using (MemoryStream stream = new MemoryStream())
                        {
                            //  imgqr.
                            imgBit.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
                            //imgqr.ImageUrl = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
                            //if (File.Exists(path))
                            //{
                            //    File.Delete(path);
                            //}
                            imgbyte = stream.ToArray();
                            objbal.Update_QR_AwardNotice(dr["AutoID"].ToString(), imgbyte, LandType);
                            //imgBit.Save(path);
                            stream.Close();

                        }
                    }


                }
                #endregion
                divdt.Visible = true;
                string strReportName = ""; strReportName = "AwardEnqy";
                ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                ReportViewer1.ServerReport.ReportServerUrl = new Uri(ConfigurationManager.AppSettings["SSRSSERVER"]);
                ReportViewer1.ServerReport.ReportPath = ConfigurationManager.AppSettings["SSRSFOLDER"] + strReportName;
                ReportParameter[] parms = new ReportParameter[6];
                parms[0] = new ReportParameter("LandType", LandType);
                parms[1] = new ReportParameter("ProjectID", ProjectID);
                parms[2] = new ReportParameter("RegNo", RegNo);
                parms[3] = new ReportParameter("Pnid", Pnid);
                parms[4] = new ReportParameter("DDID", DDID);
                parms[5] = new ReportParameter("Land_Parcel_SurveyNo", SurveyNo);
                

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

                getdata(rdosixblandtyp.SelectedValue.ToString(), 
                ddlprojectname.SelectedValue.ToString(),
                ddlreqNo.SelectedValue.ToString(),
                ddlpnid.SelectedValue.ToString(),
                ddlDDID.SelectedValue.ToString(),
                ddlsurveyno.SelectedValue.ToString());


            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
    }
}