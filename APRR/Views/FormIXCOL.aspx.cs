using APRR.Utillities;
using BAL;
using DAL;
using iTextSharp.text;
using iTextSharp.text.pdf;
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
    public partial class FormIXCOL : System.Web.UI.Page
    {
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
                        divMV1.Visible = false;
                        divMV2.Visible = false;
                        divMV3.Visible = false;
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        //string ProjectID = "", DistID = "";

                        string DistID = "", ProjectID = "", RequisitionNo = "", PNID = "", DDID = "";
                     
                        string RegistrationID = "", Awardno = "", Surveyno = "";

                        if (portalUser != null)
                        {
                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            //  ProjectID = portalUser.UserID.ToString();
                            hdndistid.Value = portalUser.District_ID.Trim();
                        }
                        BindProjects();
                        #region Dropdownbinding
                        if (Request.QueryString["?enc"] != null)
                        {
                            string Createdbyid = "";
                            string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                            string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                            string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                            ProjectID = QueryStringparameters[0].Split('=')[1];
                            RegistrationID = QueryStringparameters[1].Split('=')[1];
                            PNID = QueryStringparameters[2].Split('=')[1];
                            DDID = QueryStringparameters[3].Split('=')[1];
                            Awardno = QueryStringparameters[4].Split('=')[1];
                            Surveyno = QueryStringparameters[5].Split('=')[1];
                            ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                            BindReqNo();
                            ddlReqNo.Items.FindByValue(RegistrationID).Selected = true;
                            BindPNID();
                            ddlPN.Items.FindByValue(PNID).Selected = true;
                            BindDDID();
                            ddlDDID.Items.FindByValue(DDID).Selected = true;
                            BindAwards();
                            ddlaward.Items.FindByValue(Awardno).Selected = true;
                            BindSurveys();
                            ddlsurveyno.Items.FindByValue(Surveyno).Selected = true;
                            BindData();
                        }
                        #endregion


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
                UsersBAL objbal = new UsersBAL();


                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

                if (portalUser != null)
                {
                    dtDist = objbal.GetProjectIDFormIXColl(portalUser.District_ID.Trim(),portalUser.UserID);
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlProjectName.DataSource = dtDist;
                        ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlProjectName.DataValueField = "ProjectID";
                        ddlProjectName.DataBind();
                    }
                }
                ddlProjectName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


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
                    dtDist = objbal.GetRequisitionNoAwardFormIXCOL(ddlProjectName.SelectedValue.Trim(), hfuserid.Value.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlReqNo.DataSource = dtDist;
                        ddlReqNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlReqNo.DataValueField = "Registration_ID";
                        ddlReqNo.DataBind();
                    }
                }
                ddlReqNo.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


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
                    dtDist = objbal.GetPNIDAwardFormIXCOL(hfuserid.Value.Trim(), ddlReqNo.SelectedValue.Trim(), portalUser.District_ID.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlPN.DataSource = dtDist;
                        ddlPN.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlPN.DataValueField = "PNID";
                        ddlPN.DataBind();
                    }
                }
                ddlPN.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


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
                    dtDist = objbal.GetDDFormIXCOL(portalUser.District_ID.Trim(), ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
                                                        ddlPN.SelectedValue.Trim());
                    if (dtDist.Rows.Count > 0)
                    {
                        ddlDDID.DataSource = dtDist;
                        ddlDDID.DataTextField = "DDID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlDDID.DataValueField = "DDID";
                        ddlDDID.DataBind();
                    }
                }
                ddlDDID.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindAwards()
        {
            UsersBAL ubal = new UsersBAL();
            string did = hdndistid.Value;
            string pid = ddlProjectName.SelectedValue.ToString();
            string Appid = ddlReqNo.SelectedValue.ToString();
            string PNID = ddlPN.SelectedValue.ToString();
            string DDID = ddlDDID.SelectedValue.ToString();
            string landtype = rbtnlstAGNonAG.SelectedValue.ToString();
            DataSet adt = ubal.GetAwardNoCOL(did, pid, Appid, PNID, DDID, landtype);
            ddlaward.Items.Clear();
            if (adt.Tables[0].Rows.Count > 0)
            {
                ddlaward.DataSource = adt.Tables[0];
                ddlaward.DataTextField = "Award_No"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlaward.DataValueField = "Award_No";
                ddlaward.DataBind();
            }
            ddlaward.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
        }
        public void BindSurveys()
        {
            UsersBAL ubal = new UsersBAL();
            string did = hdndistid.Value;
            string pid = ddlProjectName.SelectedValue.ToString();
            string Appid = ddlReqNo.SelectedValue.ToString();
            string PNID = ddlPN.SelectedValue.ToString();
            string DDID = ddlDDID.SelectedValue.ToString();
            string Aid = ddlaward.SelectedValue.ToString();
            string landtype = rbtnlstAGNonAG.SelectedValue.ToString();
            DataSet adt = ubal.GetSurveyNoCOL(did, pid, Appid, PNID, DDID, Aid, landtype);
            ddlsurveyno.Items.Clear();
            if (adt.Tables[0].Rows.Count > 0)
            {
                ddlsurveyno.DataSource = adt.Tables[0];
                ddlsurveyno.DataTextField = "value"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlsurveyno.DataValueField = "value";
                ddlsurveyno.DataBind();
            }
            ddlsurveyno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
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
                pnlform.Visible = false;
            }
            else
            {
                ddlReqNo.Items.Clear();
                ddlPN.Items.Clear();
                ddlDDID.Items.Clear();
                ddlaward.Items.Clear();
                ddlsurveyno.Items.Clear();
                pnlform.Visible = false;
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
                pnlform.Visible = false;
            }
        }

        protected void ddlPN_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00")
            {
                BindDDID();

                ddlaward.Items.Clear();
                ddlsurveyno.Items.Clear();
                pnlform.Visible = false;

            }
        }

        protected void ddlDDID_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00")
            {
                BindAwards();

                ddlsurveyno.Items.Clear();
                pnlform.Visible = false;

            }
        }

        protected void ddlaward_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00" && ddlaward.SelectedValue.ToString() != "00")
                {
                    BindSurveys();
                    pnlform.Visible = false;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlsurveyno_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindData();
        }

        public void BindData()
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00"
                    && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00"
                    && ddlaward.SelectedValue.ToString() != "00" && ddlsurveyno.SelectedValue.ToString() != "00")
                {


                    UsersBAL ubal = new UsersBAL();
                    string did = hdndistid.Value;
                    string pid = ddlProjectName.SelectedValue.ToString();
                    string Appid = ddlReqNo.SelectedValue.ToString();
                    string PNID = ddlPN.SelectedValue.ToString();
                    string DDID = ddlDDID.SelectedValue.ToString();
                    string Aid = ddlaward.SelectedValue.ToString();
                    string Survey = ddlsurveyno.SelectedValue.ToString();
                    string agrinonagri = rbtnlstAGNonAG.SelectedValue.ToString();
                    #region " M V Binding "

                    divMV1.Visible = false;
                    divMV2.Visible = false;
                    divMV3.Visible = false;

                    BindDeterminationofMV(did, pid, Appid, PNID, DDID, Survey, agrinonagri);

                    BindDeterminationofFinalMV(did, pid, Appid, PNID, DDID, Survey, agrinonagri);

                    BindMVFinal(did, pid, Appid, PNID, DDID, Survey, agrinonagri);

                    #endregion



                    DataSet dt = ubal.GetApportionmentCOL(did, pid, Appid, PNID, DDID, Aid, Survey, agrinonagri);
                    if (dt.Tables[0].Rows.Count > 0)
                    {
                        string dynamictag = string.Empty;
                        GrdAppro.DataSource = dt.Tables[0];
                        GrdAppro.DataBind();
                        pnlform.Visible = true;
                        hdnstatus.Value = dt.Tables[0].Rows[0]["Is_COL_Approved"].ToString();
                        hdnAPPORTIONMENT.Value = dt.Tables[0].Rows[0]["APPORTIONMENT"].ToString();
                        txtremarks.Text = dt.Tables[0].Rows[0]["APPORTIONMENT"].ToString();
                        if (dt.Tables[0].Rows[0]["Is_COL_Approved"].ToString() == "Y")
                        {

                            lnkaddnotes.Visible = false;
                            lnkviewpdf.Visible = true;
                            txtremarks.Visible = false;
                            pnlsign.Visible = true;
                            dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dt.Tables[0].Rows[0]["ApprovedRemarks"].ToString() + "</p>" +
                                                          "<p class='m-0'><b>Date:</b> " + dt.Tables[0].Rows[0]["Apprveddate"].ToString() + "</p>" +
                                                      "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + hfname.Value + "</p>" +
                                                              "<p class='m-0'>(" + hfdesignation.Value + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                          "</div> </div> </div> </div> <hr />";
                            liremarks.Text = dynamictag;
                            //ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + dt.Tables[0].Rows[0]["ApprovedFilepath"].ToString());
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                        }
                        else
                        {

                            lnkaddnotes.Visible = true;
                            txtremarks.Visible = true;
                            pnlsign.Visible = false;
                            lnkviewpdf.Visible = false;

                        }

                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Records!','No Records Found','error');", true);
                        pnlform.Visible = false;
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        public void Clear()
        {
            txtremarks.Text = "";
            ddlsurveyno.Items.Clear();
            ddlaward.Items.Clear();
            ddlProjectName.ClearSelection();
            ddlReqNo.Items.Clear();
            ddlPN.Items.Clear();
            ddlDDID.Items.Clear();
         
            //txtrcno.Text = "";
            pnlform.Visible = false;

        }
        protected void GrdAppro_PreRender(object sender, EventArgs e)
        {

        }

        protected void btnapprove_Click(object sender, EventArgs e)
        {
            UsersBAL ubal = new UsersBAL();
            try
            {

                FormIXParams fp = new FormIXParams();
                // fp.COLFilepath = GenerateNotes();
                fp.COLFilepath = "";
                fp.DistID = hdndistid.Value;
                fp.ProjectID = ddlProjectName.SelectedValue.ToString();
                fp.RequisitionNo = ddlReqNo.SelectedValue.ToString();
                fp.PNID = ddlPN.SelectedValue.ToString();
                fp.DDID = ddlDDID.SelectedValue.ToString();
                fp.AwardNo = ddlaward.SelectedValue.ToString();
                fp.Land_Parcel_SurveyNo = ddlsurveyno.SelectedValue.ToString();
                fp.Created_by = hfuserid.Value;
                fp.Remarks = txtremarks.Text;
                fp.QRimgbyte = QRCodeGeneration();
                DataTable dt = ubal.Save_FormIXCOL(fp);
                if (dt.Rows.Count > 0)
                {
                    if (dt.Rows[0]["Msg"].ToString() == "Saved")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Approved Successfully','success');", true);
                        Clear();
                        return;
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Failed to Approve','error');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Failed to Approve','error');", true);
                    return;
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }
        public string GenerateNotes()
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string createdby = ddlProjectName.SelectedValue.ToString();
            string folder = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + createdby + "\\" + ddlReqNo.SelectedValue.ToString();
            if (!Directory.Exists(folder))
            {
                Directory.CreateDirectory(folder);
            }
            String ret = Regex.Replace(ddlsurveyno.SelectedValue.ToString().Trim(), "[^A-Za-z0-9_. ]+", "");

            string fpath = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + "\\" + createdby + "\\" + ddlReqNo.SelectedValue.ToString() + "\\" + ddlReqNo.SelectedValue.ToString() + "_" + ddlPN.SelectedValue.ToString() + "_" + ddlDDID.SelectedValue.ToString() + "_" + ret + "_" + dt + "_COLFormIXAppovelNotes.pdf";

            BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            using (FileStream fs = new FileStream(fpath, FileMode.Create, FileAccess.Write, FileShare.None))
            {
                using (iTextSharp.text.Document doc = new iTextSharp.text.Document(PageSize.A4, 2, 2, 10, 10))
                {
                    PdfContentByte overContent;
                    using (PdfWriter writer = PdfWriter.GetInstance(doc, fs))
                    {
                        //Open document for writing
                        doc.Open();
                        //Insert page
                        doc.NewPage();
                        //Alias to DirectContent
                        overContent = writer.DirectContent;
                        overContent.SaveState();
                        overContent.BeginText();
                        //Set the font and size
                        iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
                        iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
                        ColumnText ct = new ColumnText(overContent);
                        ColumnText ct1 = new ColumnText(overContent);
                        ColumnText ct2 = new ColumnText(overContent);
                        iTextSharp.text.Font f = new iTextSharp.text.Font();
                        ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 820, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                        ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 750, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                        ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 350, 740, 560, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

                        ct.Go();
                        ct1.Go();
                        ct2.Go();
                        //overContent.SaveState();
                        //overContent.BeginText();
                        //overContent.SetFontAndSize(font, 8);
                        //overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Date: " + DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt"), 40, 800, 0);
                        //overContent.ShowTextAligned(PdfContentByte.ALIGN_LEFT, "Remarks: " + txtremarks.Text, 40, 785, 0);

                        //overContent.SetFontAndSize(Boldfont, 8);
                        //overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, hfname.Value, 500, 785, 0);
                        //overContent.ShowTextAligned(PdfContentByte.ALIGN_RIGHT, "(" + hfdesignation.Value + ")", 500, 775, 0);

                        // overContent.ShowText("This is new text added in page " + (pagenumbers + 1));
                        overContent.EndText();
                        overContent.RestoreState();

                        doc.Close();
                    }
                }
            }
            return fpath;
        }
        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            txtremarks.Text = "";
            pnlsign.Visible = false;
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
            //  ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
        }

        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {
            pnlsign.Visible = true;
            txtremarks.Visible = false;
        }

        protected void btnclear_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
        }

        protected void lnkviewapp_Click(object sender, EventArgs e)
        {
            pnlsign.Visible = false;
            txtremarks.Visible = true;
            txtremarks.Text = hdnAPPORTIONMENT.Value;
        }


        private byte[] QRCodeGeneration()
        {
            UsersBAL ubal = new UsersBAL();
            byte[] imgbyte=null;
            string path = string.Empty;
            try
            {
                string did = hdndistid.Value;
                string pid = ddlProjectName.SelectedValue.ToString();
                string Appid = ddlReqNo.SelectedValue.ToString();
                string PNID = ddlPN.SelectedValue.ToString();
                string DDID = ddlDDID.SelectedValue.ToString();
                string Aid = ddlaward.SelectedValue.ToString();
                string Survey = ddlsurveyno.SelectedValue.ToString();
                string Landtype = rbtnlstAGNonAG.SelectedValue.ToString();
                DataSet dt = ubal.GetApportionmentCOL(did, pid, Appid, PNID, DDID, Aid, Survey, Landtype);
                if (dt.Tables[1].Rows.Count>0)
                {
                    QRCodeGenerator ObjMain = new QRCodeGenerator();
                    QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);

                    ObjQR = ObjMain.CreateQrCode("Name of the project: :" + dt.Tables[1].Rows[0]["Project_Name"].ToString() + "\n" + "District:" + dt.Tables[1].Rows[0]["DistName"].ToString() + "\n" + "Mandal:" + dt.Tables[1].Rows[0]["MandalName"].ToString()  + "\n" + "PN No:" + dt.Tables[1].Rows[0]["PNID"].ToString() + "\n" + "Date of PN:" + dt.Tables[1].Rows[0]["PN_Date"].ToString() + "\n" + "PN Extent:" + dt.Tables[1].Rows[0]["PN_Extent"].ToString() + "\n" + "Declaration No:" + dt.Tables[1].Rows[0]["Declaration_No"].ToString() + "\n" + "Date of Declaration :" + dt.Tables[1].Rows[0]["Declaration_Date"].ToString() + "\n" + "Declaration Extent:" + dt.Tables[1].Rows[0]["Declaration_Extent"].ToString() + "\n" + "Award No:" + dt.Tables[1].Rows[0]["Award_No"].ToString() + "\n" + "Date of award:" + dt.Tables[1].Rows[0]["Award_Date"].ToString() + "\n" + "Award Extent:" + dt.Tables[1].Rows[0]["Award_Extent"].ToString() + "\n" + "Award Amount:" + dt.Tables[1].Rows[0]["Award_Amount"].ToString(), QRCoder.QRCodeGenerator.ECCLevel.Q, true);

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
                        //imgBit.Save(path);
                        stream.Close();
                        return imgbyte;
                    }
                }
                else
                {
                    return null;
                }

                return imgbyte;

            }
            catch (Exception)
            {

                throw;
            }
        }
        #region " M V "

        #region " II "
        public void BindDeterminationofMV(string DistID, string ProjectID, string RequisitionNo, string PINID, string DDID, string Land_Parcel_SurveyNo,string  landtype)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsMV = new DataSet();
                DataTable dtMV = new DataTable();
                DataTable dtMVChild = new DataTable();
                dsMV = objbal.GetDeterminationofMVAwardSingle(DistID, ProjectID.Trim(), RequisitionNo, PINID.Trim(), DDID, Land_Parcel_SurveyNo, landtype);
                if (dsMV.Tables.Count > 1)
                {
                    dtMVChild = dsMV.Tables[1];
                }

                grdSale.DataSource = dtMVChild;
                grdSale.DataBind();
                if (dtMVChild.Rows.Count > 0)
                {
                    divMV1.Visible = true;
                }

            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void grdSale_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (grdSale.Rows.Count > 0)
                {
                    grdSale.UseAccessibleHeader = true;
                    grdSale.HeaderRow.TableSection = TableRowSection.TableHeader;
                    grdSale.FooterRow.TableSection = TableRowSection.TableFooter;

                }
            }
            catch (Exception)
            {

                throw;
            }

        }

        protected void grdSale_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    Label lblStatus = e.Row.FindControl("lblStatus") as Label;
                    if (lblStatus.Text.Trim() == "1")
                    {
                        e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#2ecc71");
                        //e.Row.BackColor = System.Drawing.Color.Red;
                    }
                    else if (lblStatus.Text.Trim() == "2")
                    {
                        e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#ff7675");
                    }
                    else
                    {
                        e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#C4A484");
                    }
                }
            }
            catch (Exception)
            {


                throw;
            }
        }
        #endregion

        #region " III "

        public void BindDeterminationofFinalMV(string DistID, string ProjectID, string RequisitionNo, string PINID, string DDID, string Land_Parcel_SurveyNo,string Landtype)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataSet dsMV = new DataSet();
                DataTable dtMV = new DataTable();
                DataTable dtMVChild = new DataTable();
                dsMV = objbal.GetDeterminationofFinalMVAwardSingle(DistID, ProjectID.Trim(), RequisitionNo, PINID.Trim(), DDID, Land_Parcel_SurveyNo, Landtype);
                lblEnterMV.Text = ""; lblAmount.Text = ""; lblDeterminedMV.Text = "";
                divMV2MV.Visible = false;
                if (dsMV.Tables.Count > 0)
                {
                    dtMV = dsMV.Tables[0];
                    if (dtMV.Rows.Count > 0)
                    {
                        lblAmount.Text = dtMV.Rows[0]["Consent_Amount"].ToString();
                        lblDeterminedMV.Text = dtMV.Rows[0]["Finel_Market_Value"].ToString();
                        if (!string.IsNullOrEmpty(dtMV.Rows[0]["MarketValueSpecified"].ToString()))
                        {
                            string MVValue = dtMV.Rows[0]["MarketValueSpecified"].ToString().Trim();
                            string MV = MVValue.Substring(0, MVValue.Length - 3);
                            lblEnterMV.Text = MV;
                        }
                    }
                }


                if (dsMV.Tables.Count > 1)
                {
                    dtMVChild = dsMV.Tables[1];
                }

                gvMV.DataSource = dtMVChild;
                gvMV.DataBind();

                
                if (dtMVChild.Rows.Count>0)
                {
                    lblSurveyNo.Text = ddlsurveyno.SelectedItem.Text;
                    lblAverage.Text = (TotSaleValPerAcre / dtMVChild.Rows.Count).ToString("0.00");
                    divMV2.Visible = true;
                    divMV2MV.Visible = true;
                }
                if (dtMV.Rows.Count > 0 && dtMVChild.Rows.Count<=0)
                {
                    divMV2.Visible = true;
                    divMV2MV.Visible = false;
                }
                

            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void gvMV_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (gvMV.Rows.Count > 0)
                {
                    gvMV.UseAccessibleHeader = true;
                    gvMV.HeaderRow.TableSection = TableRowSection.TableHeader;
                    gvMV.FooterRow.TableSection = TableRowSection.TableFooter;

                }
            }
            catch (Exception)
            {

                throw;
            }

        }

        decimal TotSaleExtent = 0, TotSaleVal = 0, TotSaleValPerAcre = 0;
        protected void gvMV_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {

                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    TotSaleExtent += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Sale_Extent_Accres"));
                    TotSaleVal += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Sale_Value"));
                    TotSaleValPerAcre += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Sale_Value_Per_Acre"));
                }

                if (e.Row.RowType == DataControlRowType.Footer)
                {
                    Label lblTotalSale_Extent_Accres = (Label)e.Row.FindControl("lblTotalSale_Extent_Accres");
                    lblTotalSale_Extent_Accres.Text = TotSaleExtent.ToString();

                    Label lblTotalSale_Value = (Label)e.Row.FindControl("lblTotalSale_Value");
                    lblTotalSale_Value.Text = TotSaleVal.ToString();

                    Label lblTotalSale_Value_Per_Acre = (Label)e.Row.FindControl("lblTotalSale_Value_Per_Acre");
                    lblTotalSale_Value_Per_Acre.Text = TotSaleValPerAcre.ToString();
                }
            }
            catch (Exception)
            {


                throw;
            }
        }

        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            Clear();
        }

        protected void GrdAppro_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                UsersBAL objbal = new UsersBAL();
                DropDownList ddlbank = (DropDownList)e.Row.FindControl("ddlbank");
                HiddenField hdnbank = (HiddenField)e.Row.FindControl("hdnbank");
                DataTable dtDist = new DataTable();
                ddlbank.Items.Clear();

                dtDist = objbal.GetbanksFormIX().Tables[0];
                if (dtDist.Rows.Count > 0)
                {
                    ddlbank.DataSource = dtDist;
                    ddlbank.DataTextField = "BankName"; //ProjectID,UPPER(Project_Name) AS Project_Name  
                    ddlbank.DataValueField = "ID";
                    ddlbank.DataBind();
                }
                ddlbank.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", ""));
                if (hdnbank.Value != "" && hdnbank.Value != null)
                {
                    ddlbank.Items.FindByValue(hdnbank.Value).Selected = true;
                }
            }
        }

        #endregion

        #region " IV "

        private void BindMVFinal(string DistID, string ProjectID, string RequisitionNo, string PINID, string DDID, string Land_Parcel_SurveyNo,string Landtype)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();
                DataTable dtMV = new DataTable();
                dtMV = objbal.GetLandParcelWiseFinalMVValuationSingle(DistID, ProjectID.Trim(), RequisitionNo, PINID.Trim(), DDID, Land_Parcel_SurveyNo, Landtype);

                if (dtMV.Rows.Count > 0)
                {
                    gvMVFinalData.DataSource = dtMV;
                    gvMVFinalData.DataBind();
                }
                else
                {
                    gvMVFinalData.DataSource = dtMV;
                    gvMVFinalData.DataBind();
                    gvMVFinalData.UseAccessibleHeader = true;
                    gvMVFinalData.HeaderRow.TableSection = TableRowSection.TableHeader;
                    gvMVFinalData.FooterRow.TableSection = TableRowSection.TableFooter;
                }
                if (dtMV.Rows.Count > 0)
                {
                    divMV3.Visible = true;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void gvMVFinalData_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (gvMVFinalData.Rows.Count > 0)
                {
                    gvMVFinalData.UseAccessibleHeader = true;
                    gvMVFinalData.HeaderRow.TableSection = TableRowSection.TableHeader;
                    gvMVFinalData.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception)
            {

                throw;
            }

        }


        #endregion

        #endregion


    }
}