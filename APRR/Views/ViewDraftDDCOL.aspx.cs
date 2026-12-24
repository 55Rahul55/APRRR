using APRR.Utillities;
using BAL;
using DAL;
using iTextSharp.text;
using iTextSharp.text.pdf;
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
    public partial class ViewDraftDDCOL : System.Web.UI.Page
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
                        }


                    }
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnaccept_Click(object sender, EventArgs e)
        {
            RequestsBAL rbal = new RequestsBAL();
            try
            {
                if (gvPNLAO.Rows.Count > 0)
                {
                    string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                    string newfile = "", jcpath = "";
                    string user = hfuserid.Value;
                    string path = "";
                    newfile = ddlappno.SelectedValue.ToString() + "_" + dt + "_LAO_TO_COL_DD_Draft_Approvel_Notes.pdf";
                    path = hdnfilepath.Value;
                    string n = Path.GetDirectoryName(path) + "\\" + newfile;
                    path = AddDataToNewPageForward(path, n);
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
                    dr["FilePath"] = path;
                    sdt.Rows.Add(dr);
                    //foreach (GridViewRow gv in gvPNLAO.Rows)
                    //{
                    //    DataRow dr = sdt.NewRow();
                    //    dr["Req_Number"] = ddlappno.SelectedValue.ToString();
                    //    Label lblPNId = (Label)gv.FindControl("lblPNId");

                    //    dr["PNID"] = lblPNId.Text;
                    //    Label lblddid = (Label)gv.FindControl("lblDDId");
                    //    dr["DDID"] = lblddid.Text;
                    //    dr["Remarks"] = txtremarks.Text;
                    //    dr["FilePath"] = path;
                    //    sdt.Rows.Add(dr);

                    //}
                    bool res = rbal.UpdateCOLTOLAODRAFTDDstatus(sdt, hfuserid.Value);
                    if (res)
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Draft DD Forwarded to LAO Successfully','success');", true);
                        Clear();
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
                    ct.SetSimpleColumn(new Phrase(new Chunk(DateTime.Now.ToString("dd-MM-yyyy hh:mm:ss tt") + "\n\n" + txtremarks.Text, chunkfont)), 30, 480, 550, 36, 10, iTextSharp.text.Element.ALIGN_JUSTIFIED_ALL | iTextSharp.text.Element.ALIGN_TOP);
                    ct1.SetSimpleColumn(new Phrase(new Chunk(hfname.Value, boldchunkfont)), 400, 410, 550, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);
                    ct2.SetSimpleColumn(new Phrase(new Chunk("(" + hfdesignation.Value + ")", boldchunkfont)), 400, 400, 540, 36, 10, iTextSharp.text.Element.ALIGN_RIGHT | iTextSharp.text.Element.ALIGN_TOP);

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
            if (ddlProjectName.SelectedValue.ToString() != "00")
            {
                BindRequesition(ddlProjectName.SelectedValue.Trim());
                pnlgrid.Visible = false;
                pnlremarks.Visible = false;
            }

        }

        protected void ddlapp_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlappno.SelectedValue.ToString() != "00")
            {
                BindPNs();
                pnlgrid.Visible = false;
                pnlremarks.Visible = false;
            }
            // BindGrid();
        }

        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {
            if (hdnstatus.Value == "N")
            {
                txtremarks.Visible = true;

                ipdf.Visible = false;
                txtremarks.Focus();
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
            ipdf.Visible = true;
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
        }

        protected void lnkback_Click(object sender, EventArgs e)
        {
            Clear();
        }
        public void Clear()
        {
            txtremarks.Text = "";
            ddlappno.ClearSelection();
            ddlProjectName.ClearSelection();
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

                UsersBAL objbal = new UsersBAL();
                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetProjectID(did);
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                }
                ddlProjectName.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));
                ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", "00"));

            }
            catch (Exception)
            {

                throw;
            }
        }

        public void BindRequesition(string ProjectID)
        {
            try
            {
                UsersBAL objbal = new UsersBAL();
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                DataTable dtDist = new DataTable();
                ddlappno.Items.Clear();

                dtDist = objbal.Get_Requisiton_Requests_By_ProjectID_AssignLAO(ddlProjectName.SelectedValue, portalUser.District_ID);
                if (dtDist.Rows.Count > 0)
                {
                    ddlappno.DataSource = dtDist;
                    ddlappno.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name  
                    ddlappno.DataValueField = "Registration_ID";
                    ddlappno.DataBind();
                }
                ddlappno.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", ""));


            }
            catch (Exception)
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
                    DataSet ads = ub.GET_DD_Draft_COL_PNNO(ddlappno.SelectedValue.ToString());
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

        public void BindGrid()
        {
            try
            {
                if (ddlappno.SelectedValue.ToString() != "00")
                {

                  
                
                    txtremarks.Text = "";
                    DataSet dt = objbal.GetCOLDDDrafts(ddlappno.SelectedValue.ToString(),ddlpns.SelectedValue.ToString());
                    if (dt.Tables[0].Rows.Count > 0)
                    {
                        gvPNLAO.DataSource = dt.Tables[0];
                        gvPNLAO.DataBind();
                        pnlgrid.Visible = true;
                    }
                    else
                    {
                        pnlgrid.Visible = false;
                        //DataSet edt = objbal.GetDDDetails(ddlappno.SelectedValue.ToString(),ddlpns.SelectedValue.ToString());

                        //gvPNLAO.DataSource = edt.Tables[0];
                        //gvPNLAO.DataBind();
                        //lnkaddnotes.Visible = false;

                        //ipdf.Visible = true;
                        //txtremarks.Visible = false;
                        //if (edt.Tables[1].Rows[0]["COL_DD_Draft_Path"].ToString() != "")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + edt.Tables[1].Rows[0]["COL_DD_Draft_Path"].ToString());
                        //}
                        //else if (edt.Tables[1].Rows[0]["LAO_DD_Draft_Path"].ToString() != "")
                        //{
                        //    ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + edt.Tables[1].Rows[0]["LAO_DD_Draft_Path"].ToString());
                        //}
                        //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                        //return;
                        //pnlgrid.Visible = false;
                        //pnlremarks.Visible = false;
                        //gvPNLAO.DataSource = dt.Tables[0];
                        //gvPNLAO.DataBind();
                        //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','No Records Found','error');", true);

                    }
                    //if (dt.Tables[1].Rows.Count > 0)
                    //{
                    //    string flag = dt.Tables[1].Rows[0]["COL_DD_Draft_Flag"].ToString();
                    //    hdnstatus.Value = flag;
                    //    if (flag == "Y")
                    //    {
                    //        lnkaddnotes.Visible = false;
                    //        ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + dt.Tables[1].Rows[0]["COL_DD_Draft_Path"].ToString());
                    //        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

                    //    }
                    //    else if (flag == "N")
                    //    {
                    //        hdnfilepath.Value = dt.Tables[1].Rows[0]["LAO_DD_Draft_Path"].ToString();
                    //        ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + dt.Tables[1].Rows[0]["LAO_DD_Draft_Path"].ToString());
                    //        lnkaddnotes.Visible = true;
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

        protected void gvPNLAO_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                HiddenField Recivedstatus = (HiddenField)e.Row.FindControl("hdnpath");
                HiddenField hdnddpath = (HiddenField)e.Row.FindControl("hdnddpath");
                if (Recivedstatus.Value != "")
                {
                    HyperLink hypnlink = (HyperLink)e.Row.FindControl("hypnlink");
                    hypnlink.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + Recivedstatus.Value);
                    HyperLink hyddlink = (HyperLink)e.Row.FindControl("hyddlink");
                    hyddlink.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + hdnddpath.Value);


                }
                HiddenField hdnflag = (HiddenField)e.Row.FindControl("hdnflag");
                if (hdnflag.Value == "Y")
                {
                    LinkButton lb = (LinkButton)e.Row.FindControl("lnkviewadd");
                    Label lblstatus = (Label)e.Row.FindControl("lblstatus");
                    lblstatus.Text = "Forwarded to LAO";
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
            if (ddlappno.SelectedValue.ToString()!="00" && ddlpns.SelectedValue.ToString()!="00")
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
                    DataSet ds = bal.GetCOLDDDraftsBYddid(ddlappno.SelectedValue.ToString(), ddlpns.SelectedValue.ToString(),ddid);
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        pnlremarks.Visible = true;
                        hfddid.Value = ddid;
                        hdnstatus.Value = ds.Tables[0].Rows[0]["COL_DD_Draft_Flag"].ToString();
                        if (ds.Tables[0].Rows[0]["COL_DD_Draft_Flag"].ToString() == "Y")
                        {
                            txtremarks.Visible = false;
                            ipdf.Visible = true;
                            lnkaddnotes.Visible = false;
                            ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["COL_DD_Draft_Path"].ToString());
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);

                        }
                        else
                        {

                            hdnfilepath.Value = ds.Tables[0].Rows[0]["LAO_DD_Draft_Path"].ToString();
                            ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Tables[0].Rows[0]["LAO_DD_Draft_Path"].ToString());
                            lnkaddnotes.Visible = true;
                            txtremarks.Visible = true;
                            ipdf.Visible = false;
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);

                        }
                    }

                }
            }
            catch (Exception)
            {


            }
        }
    }
}