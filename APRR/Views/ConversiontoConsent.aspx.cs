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

namespace APRR.Views
{
    public partial class ConversiontoConsent : System.Web.UI.Page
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
                    //divContainer.Visible = false;
                    if (!IsPostBack)
                    {
                        UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                        string Pid = "";
                        string DistId = "";
                        if (portalUser != null)
                        {
                            //Pid = portalUser.UserID.ToString();
                            Pid = portalUser.ProjectID.ToString();
                            DistId = portalUser.District_ID.ToString();
                            hfuserid.Value = portalUser.UserID.ToString();
                            hfrole.Value = portalUser.RoleID.ToString();
                            hfregid.Value = portalUser.ProjectID.ToString();
                            Bindtoken();
                            BindProjects(DistId);
                           
                        }
                   
                    }
                }
            }
            catch (Exception ex)
            {

                throw ex;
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
        public void BindProjects(string did)
        {
            try
            {
                Appendix1Bal objbal = new Appendix1Bal();

                DataTable dtDist = new DataTable();
                ddlProjectName.Items.Clear();

                dtDist = objbal.GetProjectsLAOPN(did, hfuserid.Value.Trim());
                if (dtDist.Rows.Count > 0)
                {
                    ddlProjectName.DataSource = dtDist;
                    ddlProjectName.DataTextField = "Project_Name"; //ProjectID,UPPER(Project_Name) AS Project_Name
                    ddlProjectName.DataValueField = "ProjectID";
                    ddlProjectName.DataBind();
                    ddlProjectName.Items.Insert(0, new ListItem("Select", "00"));
                    ddlProjectName.ClearSelection();
                    ddlProjectName.Items.FindByValue(hfregid.Value).Selected = true;
                    ddlProjectName.Enabled = false;
                    Bindreq();
                }
                else
                {
                    divpn.Visible = false;
                    divdd.Visible = false;
                    pnlform.Visible = false;
                }
              

            }
            catch (Exception)
            {

                throw;
            }
        }

        public void Bindreq()
        {
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00")
                {
                    UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                    UsersBAL ub = new UsersBAL();
                    DataSet ads = ub.GET_CONV_APPNO(ddlProjectName.SelectedValue.ToString(), hfuserid.Value, portalUser.District_ID);
                    ddlReqNo.Items.Clear();
                    hdnpnid.Value = "";
                    hdndd.Value = "";
                    if (ads.Tables[0].Rows.Count > 0)
                    {
                      
                            ddlReqNo.DataSource = ads.Tables[0];
                            ddlReqNo.DataTextField = "Registration_ID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                            ddlReqNo.DataValueField = "Registration_ID";
                            ddlReqNo.DataBind();
                        
                       
                    }
                    ddlReqNo.Items.Insert(0, new ListItem("Select", ""));
                }

            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void ddlReqNo_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlReqNo.SelectedValue.ToString()!="00")
                {
                    DataSet dt = objbal.GetLAOCOLPNS(ddlReqNo.SelectedValue.ToString());
                    ddlPN.Items.Clear();
                    hdnpnid.Value = "";
                    hdndd.Value = "";
                    if (dt.Tables[0].Rows.Count>0)
                    {
                        divpn.Visible = true;
                        divdd.Visible = false;
                        pnlform.Visible = false;
                    
                      
                            ddlPN.DataSource = dt.Tables[0];
                            ddlPN.DataTextField = "PNID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                            ddlPN.DataValueField = "PNID";
                            ddlPN.DataBind();


                        
                        ddlPN.Items.Insert(0, new ListItem("Select", ""));

                    }
                    else
                    {
                        hdnpnid.Value = "";
                        hdndd.Value = "";
                        divpn.Visible = false;
                        divdd.Visible = false;
                        BindREQGrids();
                    }
                }
                else
                {
                    hdnpnid.Value = "";
                    hdndd.Value = "";
                    pnlform.Visible = false;
                }
                BindReqDocs();
            }
            catch (Exception)
            {
                
               
            }
        }
        public void BindReqDocs()
        {
            if (ddlReqNo.SelectedValue.ToString()!="")
            {
                RequestsBAL rbal = new RequestsBAL();
                DataSet ds = rbal.GetRequestsByCOLid(ddlReqNo.SelectedValue.ToString());
                if (ds.Tables[0].Rows.Count>0)
                {
                    divreqdoc.Attributes.Add("style", "display:block");
                    hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("CRR=" + ddlReqNo.SelectedValue.ToString());
                    if (ds.Tables[0].Rows[0]["Agri_Accurate_Extent_Filepath"].ToString() != "")
                    {
                        divCombinedagri.Attributes.Add("style", "display:block");
                        hlagricombined.Visible = true;
                        hlagricombined.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Agri_Accurate_Extent_Filepath"].ToString());
                    }
                    else
                    {
                        divCombinedagri.Attributes.Add("style", "display:none");
                        hlagricombined.Visible = false;
                    }
                    if (ds.Tables[0].Rows[0]["Agri_DPR_Filepath"].ToString() != "")
                    {
                        divdetagri.Attributes.Add("style", "display:block");
                        hlagridpr.Visible = true;
                        hlagridpr.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["Agri_DPR_Filepath"].ToString());
                    }
                    else
                    {
                        divdetagri.Attributes.Add("style", "display:none");
                        hlagridpr.Visible = false;
                    }
                    if (ds.Tables[0].Rows[0]["NonAgri_Accurate_Extent_Filepath"].ToString() != "")
                    {
                        divCombinednonagri.Attributes.Add("style", "display:block");
                        hlnonagricombined.Visible = true;
                        hlnonagricombined.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["NonAgri_Accurate_Extent_Filepath"].ToString());
                    }
                    else
                    {
                        divCombinednonagri.Attributes.Add("style", "display:none");
                        hlnonagricombined.Visible = false;
                    }
                    if (ds.Tables[0].Rows[0]["NonAgri_DPR_Filepath"].ToString() != "")
                    {
                        divdetnonagri.Attributes.Add("style", "display:block");
                        hlnonagridpr.Visible = true;
                        hlnonagridpr.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["NonAgri_DPR_Filepath"].ToString());
                    }
                    else
                    {
                        divdetnonagri.Attributes.Add("style", "display:none");
                        hlnonagridpr.Visible = false;
                    }
                }
            }
            else
            {
                divreqdoc.Attributes.Add("style", "display:none");
                divCombinedagri.Attributes.Add("style", "display:none");
                divdetnonagri.Attributes.Add("style", "display:none");
                divCombinednonagri.Attributes.Add("style", "display:none");
                divdetagri.Attributes.Add("style", "display:none");
            }
        }

        public void BindPN()
        {
            Appendix1Bal abal = new Appendix1Bal();
            if (ddlPN.SelectedValue.ToString()!="")
            {
             
                DataSet ds=  abal.GetLAOCOLPNCONV_File(ddlPN.SelectedValue.ToString());
                if (ds.Tables[0].Rows.Count>0)
                {
                    divPNdoc.Attributes.Add("style", "display:block");
                    hypn.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["PN_FilePath"].ToString());
                }
                else
                {
                    divPNdoc.Attributes.Add("style", "display:none");
                }

            }
            else
            {
                divPNdoc.Attributes.Add("style", "display:none");
            }
        }


        public void BindDD()
        {
            Appendix1Bal abal = new Appendix1Bal();
            if (ddlDDID.SelectedValue.ToString() != "")
            {

                DataSet ds = abal.GetLAOCOLDDCONV_File(ddlDDID.SelectedValue.ToString());
                if (ds.Tables[0].Rows.Count > 0)
                {
                    divDDdoc.Attributes.Add("style", "display:block");
                    hydd.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Tables[0].Rows[0]["DD_FilePath"].ToString());
                }
                else
                {
                    divDDdoc.Attributes.Add("style", "display:none");
                }

            }
            else
            {
                divDDdoc.Attributes.Add("style", "display:none");
            }
        }

        public void BindREQGrids()
        {
            UsersBAL ub = new UsersBAL();
            DataSet ds = new DataSet();
            pnlform.Visible = true;
            UsersBAL ubal = new UsersBAL();
            ds = ubal.GetAppendixReportsDataDynamicCON(ddlReqNo.SelectedValue.ToString());
          
            if (ds.Tables[7].Rows.Count > 0)
            {
                gvAgri1.DataSource = ds.Tables[7];
                gvAgri1.DataBind();

            }
            else
            {
                gvAgri1.DataSource = ds.Tables[7];
                gvAgri1.DataBind();
                gvAgri1.UseAccessibleHeader = true;
                gvAgri1.HeaderRow.TableSection = TableRowSection.TableHeader;

            }
            if (ds.Tables[8].Rows.Count > 0)
            {
                gvNonAgri1.DataSource = ds.Tables[8];
                gvNonAgri1.DataBind();

            }
            else
            {
                gvNonAgri1.DataSource = ds.Tables[8];
                gvNonAgri1.DataBind();
                gvNonAgri1.UseAccessibleHeader = true;
                gvNonAgri1.HeaderRow.TableSection = TableRowSection.TableHeader;


            }
          
         
        }
        protected void gvAgri1_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (gvAgri1.Rows.Count > 0)
                {
                    gvAgri1.UseAccessibleHeader = true;
                    gvAgri1.HeaderRow.TableSection = TableRowSection.TableHeader;
                    gvAgri1.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception)
            {

                throw;
            }

        }
        public void BindPNGrids()
        {
            UsersBAL ub = new UsersBAL();
            DataSet ds = new DataSet();
            pnlform.Visible = true;
            UsersBAL ubal = new UsersBAL();
            ds = ubal.GetPNDataDynamic(ddlPN.SelectedValue.ToString());

            if (ds.Tables[0].Rows.Count > 0)
            {
                gvAgri1.DataSource = ds.Tables[0];
                gvAgri1.DataBind();

            }
            else
            {
                gvAgri1.DataSource = ds.Tables[0];
                gvAgri1.DataBind();
                gvAgri1.UseAccessibleHeader = true;
                gvAgri1.HeaderRow.TableSection = TableRowSection.TableHeader;

            }
            if (ds.Tables[1].Rows.Count > 0)
            {
                gvNonAgri1.DataSource = ds.Tables[1];
                gvNonAgri1.DataBind();

            }
            else
            {
                gvNonAgri1.DataSource = ds.Tables[1];
                gvNonAgri1.DataBind();
                gvNonAgri1.UseAccessibleHeader = true;
                gvNonAgri1.HeaderRow.TableSection = TableRowSection.TableHeader;


            }


        }


        public void BindDDGrids()
        {
            UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
            UsersBAL ub = new UsersBAL();
            DataSet ds = new DataSet();
            pnlform.Visible = true;
            UsersBAL ubal = new UsersBAL();
            ds = ubal.GetAppendixReportsDataLAODynamicCON(ddlProjectName.SelectedValue.ToString(),portalUser.District_ID,ddlPN.SelectedValue.ToString(), ddlDDID.SelectedValue.ToString());

            if (ds.Tables[7].Rows.Count > 0)
            {
                gvAgri1.DataSource = ds.Tables[7];
                gvAgri1.DataBind();

            }
            else
            {
                gvAgri1.DataSource = ds.Tables[7];
                gvAgri1.DataBind();
                gvAgri1.UseAccessibleHeader = true;
                gvAgri1.HeaderRow.TableSection = TableRowSection.TableHeader;

            }
            if (ds.Tables[8].Rows.Count > 0)
            {
                gvNonAgri1.DataSource = ds.Tables[8];
                gvNonAgri1.DataBind();

            }
            else
            {
                gvNonAgri1.DataSource = ds.Tables[8];
                gvNonAgri1.DataBind();
                gvNonAgri1.UseAccessibleHeader = true;
                gvNonAgri1.HeaderRow.TableSection = TableRowSection.TableHeader;


            }


        }
        protected void ddlPN_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlPN.SelectedValue.ToString()!="00")
                {
                    DataSet dt = objbal.GetLAODDDrafts(ddlReqNo.SelectedValue.ToString(), ddlPN.SelectedValue.ToString());
                    hdnpnid.Value = ddlPN.SelectedValue.ToString();
                    hdndd.Value = "";
                    ddlDDID.Items.Clear();
                    if (dt.Tables[0].Rows.Count > 0)
                    {
                     
                        divpn.Visible = true;
                        divdd.Visible = true;
                        pnlform.Visible = false;
                        ddlDDID.DataSource = dt.Tables[0];
                        ddlDDID.DataTextField = "DDID"; //ProjectID,UPPER(Project_Name) AS Project_Name
                        ddlDDID.DataValueField = "DDID";
                        ddlDDID.DataBind();
                        ddlDDID.Items.Insert(0, new ListItem("Select", ""));

                    }
                    else
                    {

                        hdndd.Value = "";
                     
                        divdd.Visible = false;
                        BindPNGrids();
                    }
                    BindReqDocs();
                    BindPN();

                }
                else
                {
                    hdndd.Value = "";

                    pnlform.Visible = false;
                }
                BindPN();
            }
            catch (Exception ex)
            {

                throw;
            }
        }

        protected void ddlDDID_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlDDID.SelectedValue.ToString()!="00")
                {
                      hdndd.Value = ddlDDID.SelectedValue.ToString();
                      BindDDGrids();
                }
                else
                {
                      hdndd.Value = "";
                      pnlform.Visible = false;
                }
                BindReqDocs();
                BindPN();
                BindDD();
            }
            catch (Exception ex)
            {


                throw;
            }
        }

        protected void gvNonAgri1_PreRender(object sender, EventArgs e)
        {
            try
            {
                if (gvNonAgri1.Rows.Count > 0)
                {
                    gvNonAgri1.UseAccessibleHeader = true;
                    gvNonAgri1.HeaderRow.TableSection = TableRowSection.TableHeader;
                    gvNonAgri1.FooterRow.TableSection = TableRowSection.TableFooter;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
        }

        protected void btnGenerate_Click(object sender, EventArgs e)
        {
            UsersBAL ub = new UsersBAL();
            try
            {
                string pid = ddlProjectName.SelectedValue.ToString();
                string req = ddlReqNo.SelectedValue.ToString();
                string ddid = hdndd.Value;
                string pnid = hdnpnid.Value;
                string user = hfuserid.Value;
                DataTable res=  ub.SaveConsentdetails(pid, req, ddlPN.SelectedValue.ToString(), ddlDDID.SelectedValue.ToString(), user);
                if (res.Rows[0][0].ToString()=="1")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Proceeded!','Proceeded for Consent Award Successfully','success');", true);
                    pnlform.Visible = false;
                    divdd.Visible = false;
                    divpn.Visible = false;
                    ddlReqNo.ClearSelection();
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Failed!','Failed to Proceed','error');", true);
                    pnlform.Visible = false;
                    divdd.Visible = false;
                    divpn.Visible = false;
                    ddlReqNo.ClearSelection();
                }
            }
            catch (Exception ex)
            {

                throw;
            }
        }
    }
}