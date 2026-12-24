using APRR.Utillities;
using BAL;
using DAL;
using iTextSharp.text;
using iTextSharp.text.pdf;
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
    public partial class ViewDraftDDLAO : System.Web.UI.Page
    {
        Appendix1Bal objbal = new Appendix1Bal();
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
                        string ProjectID = "", DistID = "";
                        if (portalUser != null)
                        {
                            hfname.Value = portalUser.UserName.ToString();
                            hfdesignation.Value = portalUser.Designation.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            ProjectID = portalUser.ProjectID.ToString();
                            DistID = portalUser.District_ID.ToString();

                            BindProjects(DistID);
                            Bindtoken();
                            #region Dropdownbinding
                            if (Request.QueryString["?enc"] != null)
                            {
                                string Createdbyid = "", RegistrationID="", PNID="";
                                string encryptedqstring = Request.QueryString["?enc"].Replace(" ", "+");
                                string decryptedqstring = QStringEncDecrypt.Decrypt(encryptedqstring);
                                string[] QueryStringparameters = decryptedqstring.Split(new char[] { '&' });
                                ProjectID = QueryStringparameters[0].Split('=')[1];
                                RegistrationID = QueryStringparameters[1].Split('=')[1];
                                PNID = QueryStringparameters[2].Split('=')[1];
                                ddlProjectName.Items.FindByValue(ProjectID).Selected = true;
                                BindAppids();
                                ddlappno.Items.FindByValue(RegistrationID).Selected = true;
                                BindPNs();
                                ddlpns.Items.FindByValue(PNID).Selected = true;
                                BindGrid();
                            }
                            #endregion
                        }


                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        public void Bindtoken()
        {
            SignBAL sbal = new SignBAL();
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];

            if (portalUser.Sign_Flag == "Y")
            {
                hfSignEnable.Value = "Y";
            }
            else
            {
                hfSignEnable.Value = "N";
            }
            //  hfSignEnable.Value = ConfigurationManager.AppSettings["SignEnable"].ToString();
            DataTable dt = sbal.ValidateSign(hfuserid.Value, "");
            if (dt.Rows.Count > 0)
            {
                hdntokentype.Value = dt.Rows[0]["TokenType"].ToString();
            }
            else
            {
                hdntokentype.Value = "";
            }
        }
        public string savefile(FileUpload file)
        {
            string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            string pathsave = string.Empty;
            string path = ConfigurationManager.AppSettings["APRRRBRAppendixDocs"] + ddlProjectName.SelectedValue.Trim() + "\\" + ddlappno.SelectedValue.ToString()+"\\"+ ddlpns.SelectedValue.ToString() +"\\"+ hfddid.Value +"\\";
            if (!Directory.Exists(path))
            {
                Directory.CreateDirectory(path);
            }

            string fileName = string.Empty;
            if (file.FileName != "")
            {
                fileName = Path.GetFileName(file.FileName);
                string ext = Path.GetFileNameWithoutExtension(file.FileName);
                string ty = Path.GetExtension(file.FileName);
                String ret = Regex.Replace(ext.Trim(), "[^A-Za-z0-9_. ]+", "");


                pathsave = path + "\\" + ret+dt+ty;
                file.SaveAs(pathsave);
            }

            return pathsave;

        }
        protected void btnaccept_Click(object sender, EventArgs e)
        {
            RequestsBAL rbal = new RequestsBAL();
            try
            {
                if (gvPNLAO.Rows.Count>0)
                {
                    string otherfilename = "", otherfilepath = "";
                    string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                    string newfile = "", jcpath = "";
                    string user = hfuserid.Value;
                    string path = "";
                    //newfile = ddlappno.SelectedValue.ToString() +"_"+ddlpns.SelectedValue.ToString()+"_"+ hfddid.Value + "_" + dt + "_LAOTOCOLDDNotes.pdf";
                    //path = hdnfilepath.Value;
                    //string n = Path.GetDirectoryName(path) + "\\" + newfile;
                    //path = AddDataToNewPageForward(path, n);
                    string Notice152_Filepath = savefile(file_notice);
                    string Remarks152_Filepath = savefile(file_Remarks);
                    string Decision152_Filepath = savefile(file_Decision);
                    string Subdivision_Rescored_Filepath = savefile(file_subdivision);
                    if (txtothersupload.Text!="")
                    {
                        otherfilename = txtothersupload.Text;
                        otherfilepath= savefile(file_Others);
                    }
                    else
                    {
                        otherfilename = "";
                        otherfilepath = "";
                    }
                    DataTable sdt = new DataTable();
                    sdt.Columns.Add("Req_Number");
                    sdt.Columns.Add("PNID");
                    sdt.Columns.Add("DDID");
                    sdt.Columns.Add("Remarks");
                    sdt.Columns.Add("FilePath");
                    DataRow dr = sdt.NewRow();
                    dr["Req_Number"] = ddlappno.SelectedValue.ToString();



                    dr["PNID"] = ddlpns.SelectedValue.ToString();
                   
                    dr["DDID"] = hfddid.Value;
                    dr["Remarks"] = txtremarks.Text;
                    dr["FilePath"] = "";
                    sdt.Rows.Add(dr);
                    //foreach (GridViewRow gv in gvPNLAO.Rows)
                    //{
                    //    HiddenField hdnflag = (HiddenField)gv.FindControl("hdnflag");
                    //    CheckBox chkflag = (CheckBox)gv.FindControl("chkflag");
                    //    if (chkflag.Checked && hdnflag.Value=="N")
                    //    {
                          
                    //    }
                     

                    //}
                    if (sdt.Rows.Count>0)
                    {
                        bool res = rbal.UpdateLAOTOCOlDDstatus(sdt, hfuserid.Value,Notice152_Filepath,Remarks152_Filepath,Decision152_Filepath,Subdivision_Rescored_Filepath,otherfilename,otherfilepath);
                        SignBAL signBAL = new SignBAL();
                        signBAL.Insert_Sign_Details(user, hfrole.Value, ddlProjectName.SelectedValue.ToString(), ddlappno.SelectedValue.ToString(),ddlpns.SelectedValue.ToString(),hfddid.Value, txtremarks.Text, hdnsignedData.Value, user);

                        if (res)
                        {
                            if (hdnsplflag.Value == "Y")
                            {
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','DD Forwarded to Special Collector Successfully','success');", true);
                                Clear();
                            }
                            else
                            {
                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','DD Forwarded to Collector Successfully','success');", true);
                                Clear();
                            }
                           
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Please Check Atleast One Record','error');", true);
                        return;
                    }
                   
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','No Details Found','error');", true);
                    Clear();
                }


            }
            catch (Exception ex)
            {
                throw;

            }
        }
        protected string AddDataToNewPageForward(string opath, string newpath)
        {
            String pathin = opath;
            String pathout = newpath;
            FileInfo fi = new FileInfo(pathin);

            using (PdfReader reader = new PdfReader(pathin))
            {


                using (PdfStamper stamper = new PdfStamper(reader, new FileStream(pathout, FileMode.OpenOrCreate)))
                {


                    PdfPCell cell = null;
                    PdfPTable table = null;




                    iTextSharp.text.Rectangle rectangle = reader.GetPageSize(1);
                    int HfPgNumber = 1;
                    int pagenumbers = reader.NumberOfPages;
                    // stamper.InsertPage(Convert.ToInt16(pagenumbers), rectangle);
                    BaseFont font = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
                    BaseFont Boldfont = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
                    PdfContentByte overContent = stamper.GetOverContent(pagenumbers);

                    overContent.SaveState();
                    overContent.BeginText();
                    //Set the font and size
                    iTextSharp.text.Font chunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.NORMAL);
                    iTextSharp.text.Font boldchunkfont = new iTextSharp.text.Font(iTextSharp.text.Font.FontFamily.HELVETICA, 7f, iTextSharp.text.Font.BOLD);
                    ColumnText ct = new ColumnText(overContent);
                    ColumnText ct1 = new ColumnText(overContent);
                    ColumnText ct2 = new ColumnText(overContent);
                    iTextSharp.text.Font f = new iTextSharp.text.Font();
                    ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 650, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 580, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 400, 570, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);


                    ct.Go();
                    ct1.Go();
                    ct2.Go();
                    stamper.Close();
                    reader.Close();
                }
            }
            return newpath;
        }
        protected void ddlProjectName_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindAppids();
         
            pnlgrid.Visible = false;
            pnlremarks.Visible = false;
        }

        protected void ddlapp_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlappno.SelectedValue.ToString()!="00")
            {
                BindPNs();
                pnlgrid.Visible = false;
                pnlremarks.Visible = false;
            }
          
           
        }

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {

            if (hdnstatus.Value == "N")
            {
                txtremarks.Visible = true;

                pnlsign.Visible = false;
                txtremarks.Focus();
                pnlupload.Visible = true;
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
            }
        }

        protected void lnkviewpdf_Click(object sender, EventArgs e)
        {
            txtremarks.Visible = false;
            pnlsign.Visible = true;
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
        }

        protected void lnkback_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
            Clear();
        }
        public void Clear()
        {
            hdnsplflag.Value = "";
            txtremarks.Text = "";
            ddlappno.ClearSelection();
            ddlProjectName.ClearSelection();
            ddlpns.Items.Clear();
            ddlappno.Items.Clear();
            ddlpns.ClearSelection();
            pnlgrid.Visible = false;
            pnlremarks.Visible = false;
        }
        protected void gvPNLAO_PreRender(object sender, EventArgs e)
        {
            if (gvPNLAO.Rows.Count > 0)
            {
                gvPNLAO.UseAccessibleHeader = true;
                gvPNLAO.HeaderRow.TableSection = TableRowSection.TableHeader;
                gvPNLAO.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        public void BindProjects(string did)
        {
            try
            {


                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetProjectsLAODraftDD(did, hfuserid.Value.Trim());
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));


            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindAppids()
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    UsersBAL ub = new UsersBAL();
                    DataSet ads = ub.GET_DD_APPNO(ddlProjectName.SelectedValue.ToString(), hfuserid.Value, portalUser.District_ID);
                    ddlappno.Items.Clear();
                        if (ads.Tables[0].Rows.Count > 0)
                        {
                            ddlappno.DataSource = ads.Tables[0];
                            ddlappno.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                            ddlappno.DataValueField = "Registration_ID";
                            ddlappno.DataBind();
                        }
                        ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
                    if (ads.Tables[1].Rows.Count>0)
                    {
                        if (ads.Tables[1].Rows[0]["SPLFLAG"].ToString()=="Y")
                        {
                            hdnsplflag.Value = "Y";
                        }
                        else
                        {
                            hdnsplflag.Value = "N";
                        }
                    }
                    
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindGrid()
        {
            try
            {
                if (ddlappno.SelectedValue.ToString() != "00" && ddlpns.SelectedValue.ToString()!="00")
                {

                    pnlgrid.Visible = true;
                   
                    txtremarks.Text = "";
                    DataSet dt = objbal.GetLAODDDrafts(ddlappno.SelectedValue.ToString(),ddlpns.SelectedValue.ToString());
                    if (dt.Tables[0].Rows.Count > 0)
                    {
                        gvPNLAO.DataSource = dt.Tables[0];
                        gvPNLAO.DataBind();
                        pnlupload.Visible = false;
                    }
                    else
                    {
                        //DataSet edt = objbal.GetDDDetails(ddlappno.SelectedValue.ToString(),ddlpns.SelectedValue.ToString());

                        //gvPNLAO.DataSource = edt.Tables[0];
                        //gvPNLAO.DataBind();
                        //lnkaddnotes.Visible = false;

                        //txtremarks.Visible = false;
                        //ipdf.Visible = true;
                        //if (edt.Tables[1].Rows[0]["LAO_DD_Draft_Path"].ToString() != "")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + edt.Tables[1].Rows[0]["LAO_DD_Draft_Path"].ToString());
                        //}
                        //else
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + edt.Tables[1].Rows[0]["COL_To_LAO_Filepath"].ToString());
                        //}
                        //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                        //return;

                    }
                    //if (dt.Tables[1].Rows.Count > 0)
                    //{
                    //    string flag = dt.Tables[1].Rows[0]["LAO_DD_Draft_Flag"].ToString();
                    //    hdnstatus.Value = flag;
                    //    if (flag == "Y")
                    //    {
                    //        txtremarks.Visible = false;
                    //        ipdf.Visible = true;
                    //        lnkaddnotes.Visible = false;
                    //        ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + dt.Tables[1].Rows[0]["LAO_DD_Draft_Path"].ToString());
                    //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

                    //    }
                    //    else if (flag == "N")
                    //    {
                    //        hdnfilepath.Value = dt.Tables[1].Rows[0]["COL_To_LAO_Filepath"].ToString();
                    //        ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + dt.Tables[1].Rows[0]["COL_To_LAO_Filepath"].ToString());
                    //        lnkaddnotes.Visible = true;
                    //        txtremarks.Visible = true;
                    //        ipdf.Visible = false;
                    //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                    //    }
                    //}
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        public void BindPNs()
        {
            try
            {
                if (ddlappno.SelectedValue.ToString() != "00")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    UsersBAL ub = new UsersBAL();
                    DataSet ads = ub.GET_DD_Draft_PNNO(ddlappno.SelectedValue.ToString());
                    ddlpns.Items.Clear();
                    if (ads.Tables[0].Rows.Count > 0)
                        {
                            ddlpns.DataSource = ads.Tables[0];
                            ddlpns.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                            ddlpns.DataValueField = "PNID";
                            ddlpns.DataBind();
                        }
                        ddlpns.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
                    
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void gvPNLAO_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {

                HiddenField Recivedstatus = (HiddenField)e.Row.FindControl("hdnpath");
                HiddenField hdnddpath = (HiddenField)e.Row.FindControl("hdnddpath");
                HiddenField hdnddpathtelugu = (HiddenField)e.Row.FindControl("hdnddpathtelugu");
                HiddenField hdnpathtelugu = (HiddenField)e.Row.FindControl("hdnpathtelugu");
                if (hdnddpathtelugu.Value != "")
                {
                    HyperLink hypnlinktelugu = (HyperLink)e.Row.FindControl("hyddlinktelugu");
                    hypnlinktelugu.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + hdnddpathtelugu.Value);
                }
                if (hdnpathtelugu.Value != "")
                {
                    HyperLink hypnlinktelugu = (HyperLink)e.Row.FindControl("hypnlinktelugu");
                    hypnlinktelugu.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + hdnpathtelugu.Value);
                }
                if (Recivedstatus.Value != "")
                {
                    HyperLink hypnlink = (HyperLink)e.Row.FindControl("hypnlink");
                    hypnlink.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + Recivedstatus.Value); 
                 
                }
                if (hdnddpath.Value!="")
                {
                    HyperLink hyddlink = (HyperLink)e.Row.FindControl("hyddlink");
                    hyddlink.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + hdnddpath.Value);


                }
                HiddenField hdnflag = (HiddenField)e.Row.FindControl("hdnflag");
                if (hdnflag.Value == "Y")
                {
                    LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");
                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");
                    if (hdnsplflag.Value=="Y")
                    {
                        lblstatus.Text = "Forwarded to Special Collector";
                    }
                    else
                    {
                        lblstatus.Text = "Forwarded to Collector";
                    }
                 
                    lb.Text = "View Notes";
                }
                else
                {
                    LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");
                    lb.Text = "Add Notes";
                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");
                    lblstatus.Text = "Pending";
                }
            }
        }

        protected void ddlpns_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlpns.SelectedValue.ToString()!="00" && ddlappno.SelectedValue.ToString()!="00")
            {
                BindGrid();
            }
        }

        protected void gvPNLAO_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                Appendix1Bal bal = new Appendix1Bal();
                if (e.CommandName == "ViewPN")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string ddid = e.CommandArgument.ToString();
                    DataSet ds = bal.GetLAODraftsbyid(ddlappno.SelectedValue.ToString(), ddlpns.SelectedValue.ToString(),ddid);
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        pnlremarks.Visible = true;
                        hfddid.Value = ddid;
                        hdnsignedData.Value = "";
                        hdnstatus.Value = ds.Tables[0].Rows[0]["LAO_DD_Draft_Flag"].ToString();
                        if (ds.Tables[0].Rows[0]["LAO_DD_Draft_Flag"].ToString() == "Y")
                        {
                            //ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["LAO_DD_Draft_Path"].ToString());
                            if (ds.Tables[0].Rows[0]["Notice152_Filepath"].ToString()!="")
                            {
                                hynotice.Visible = true;
                                hynotice.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Notice152_Filepath"].ToString());
                            }
                            if (ds.Tables[0].Rows[0]["Remarks152_Filepath"].ToString() != "")
                            {
                                hyremarks.Visible = true;
                                hyremarks.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Remarks152_Filepath"].ToString());
                            }
                            if (ds.Tables[0].Rows[0]["Decision152_Filepath"].ToString() != "")
                            {
                                hydecision.Visible = true;
                                hydecision.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Decision152_Filepath"].ToString());
                            }
                            if (ds.Tables[0].Rows[0]["Subdivision_Rescored_Filepath"].ToString() != "")
                            {
                                hysubdivision.Visible = true;
                                hysubdivision.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Subdivision_Rescored_Filepath"].ToString());
                            }
                            if (ds.Tables[0].Rows[0]["Other_Filepath"].ToString() != "")
                            {
                                divother.Visible = true;
                                hyother.Visible = true;
                                hyother.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Other_Filepath"].ToString());
                            }
                            else
                            {
                                divother.Visible = false;
                            }
                            if (ds.Tables[0].Rows[0]["Otherfile_name"].ToString()!="")
                            {
                                divother.Visible = true;
                                txtothersupload.Text = ds.Tables[0].Rows[0]["Otherfile_name"].ToString();
                            }
                            else
                            {
                                divother.Visible = false;
                            }
                            pnlupload.Visible = true;
                            txtremarks.Visible = false;
                            pnlsign.Visible = true;
                            lnkaddnotes.Visible = false;
                         
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

                        }
                        else
                        {

                            hdnfilepath.Value = ds.Tables[0].Rows[0]["COL_To_LAO_Filepath"].ToString();
                            //ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["COL_To_LAO_Filepath"].ToString());
                            lnkaddnotes.Visible = true;
                            txtremarks.Visible = true;
                            pnlsign.Visible = false;
                            hynotice.Visible = false;
                            hyremarks.Visible = false;
                            hydecision.Visible = false;
                            hysubdivision.Visible = false;
                            hyother.Visible = false;
                            txtothersupload.Text = "";
                            pnlupload.Visible = true;
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);

                        }
                        Bindremarks(ddlappno.SelectedValue.ToString(), ddlpns.SelectedValue.ToString(), ddid);
                    }

                }
            }
            catch (Exception)
            {


            }
        }


        public void Bindremarks(string regid, string pnid,string ddid)
        {
            RequestsBAL rbal = new RequestsBAL();
            string dynamictag = string.Empty;
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            string DistId = portalUser.District_ID.ToString();
            DataSet ds = rbal.GetRequisionLAOtoCODDDRAFTSign(regid, DistId, pnid,ddid,portalUser.UserID);

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                if (dr["Remarks"].ToString() != "")
                {
                    if (dr["Role"].ToString().ToLower() == "lao")
                    {
                        dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                         "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                     "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                             "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                         "</div> </div> </div> </div> <hr />";
                        break;
                    }
                    else
                    {
                        dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                       "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                   "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + dr["Name"].ToString() + "</p>" +
                                                           "<p class='m-0'>(" + dr["Designation_ID"].ToString() + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                       "</div> </div> </div> </div> <hr />";
                    }

                }

            }


            liremarks.Text = dynamictag;

        }
    }
}