using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class NonexemJD : System.Web.UI.Page
    {
        UsersBAL ubal = new UsersBAL();
        RequestsBAL rbal = new RequestsBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                if (portalUser != null)
                {
                    hfname.Value = portalUser.UserName.ToString();
                    hfdesignation.Value = portalUser.Designation.ToString();
                    hfuserid.Value = portalUser.UserID.ToString();
                    hfrole.Value = portalUser.RoleID.ToString();
                }
                else
                {
                    Response.Redirect("~/VIEWS/Login.aspx");
                }
                // btnreject.Visible = false;
                Bindgrid("");
                Bindtoken();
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

        protected void grd1_PreRender(object sender, EventArgs e)
        {
            if (grd1.Rows.Count > 0)
            {
                grd1.UseAccessibleHeader = true;
                grd1.HeaderRow.TableSection = TableRowSection.TableHeader;
                grd1.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }
        public void Bindgrid(string status)
        {
            DataSet ds = new DataSet();
            ds = ubal.GetRequestsJD(status,hfuserid.Value);
            if (ds.Tables[0].Rows.Count > 0)
            {
                lbltotal.Text = ds.Tables[0].Rows[0]["Total_Requests"].ToString();
                lblopened.Text = ds.Tables[0].Rows[0]["Opened"].ToString();
                lblnotviewed.Text = ds.Tables[0].Rows[0]["Not_Viewed"].ToString();
                lblforward.Text = ds.Tables[0].Rows[0]["Forwarded_To_SUP"].ToString();
                lblapproved.Text = ds.Tables[0].Rows[0]["Returned_To_COMM"].ToString();
                lblrejected.Text = ds.Tables[0].Rows[0]["Returned_From_SUP"].ToString();
            }
            if (ds.Tables[1].Rows.Count > 0)
            {
                grd1.DataSource = ds.Tables[1];
                grd1.DataBind();
                grd1.UseAccessibleHeader = true;
                grd1.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
            else
            {
                grd1.DataSource = ds.Tables[1];
                grd1.DataBind();
                grd1.UseAccessibleHeader = true;
                grd1.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
        }
        protected void lnktotal_Click(object sender, EventArgs e)
        {
            Bindgrid("");
        }

        protected void lnknotviewed_Click(object sender, EventArgs e)
        {
            Bindgrid("1");
        }

        protected void lnkopened_Click(object sender, EventArgs e)
        {
            Bindgrid("2");

        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Bindgrid("10");
        }

        protected void lnkrejected_Click(object sender, EventArgs e)
        {
            Bindgrid("11");
        }

        protected void lnkapproved_Click(object sender, EventArgs e)
        {
            Bindgrid("12");
        }
        public void BindRemarks(string regid)
        {
            string dynamictag = string.Empty;
            DataTable dt = ubal.GetRemarks(regid);
            if (dt.Rows.Count > 0)
            {
                if (hdnstatus.Value == "10" || hdnstatus.Value == "9" || hdnstatus.Value == "1" || hdnstatus.Value == "2")
                {

                    foreach (DataRow dr in dt.Rows)
                    {
                        if (dr["Remarks"].ToString() != "")
                        {
                            if (dr["Role"].ToString().ToLower() == "jd")
                            {
                                dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                                "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                            "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + "" + "</p>" +
                                                                    "<p class='m-0'>(" + "" + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                                "</div> </div> </div> </div> <hr />";
                                break;
                            }
                            else
                            {
                                dynamictag = dynamictag + "<div> <div class='row m-0' style='overflow:auto;height:267px'> <div class='col-md-12'> <p class='m-0 green'>" + dr["Remarks"].ToString() + "</p>" +
                                                         "<p class='m-0'><b>Date:</b> " + dr["Status_Date"].ToString() + "</p>" +
                                                     "</div> <div class='col-md-12'> <div class='hero-image1'>  <p class='m-0'>" + "" + "</p>" +
                                                             "<p class='m-0'>(" + "" + ")</p> <img src='../Images/digitally-signed.png' />" +
                                                         "</div> </div> </div> </div> <hr />";
                            }

                        }

                    }
                }
                else if (hdnstatus.Value == "12" || hdnstatus.Value == "11")
                {

                    foreach (DataRow dr in dt.Rows)
                    {
                        if (dr["Remarks"].ToString() != "")
                        {
                            if (dr["Role"].ToString().ToLower() == "jd_return")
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
                }
      
                liremarks.Text = dynamictag;
            }
        }
        protected void grd1_RowCommand(object sender, GridViewCommandEventArgs e)

        {
            try
            {
                if (e.CommandName == "Submitview")
                {
                    GridViewRow row = (GridViewRow)(((LinkButton)e.CommandSource).NamingContainer);
                    string tid = e.CommandArgument.ToString();
                    DataTable ds = ubal.GetNonsiaExcempbyID(tid);

                    if (ds.Rows.Count > 0)
                    {
                        hdnregid.Value = tid;
                        lblAgentname.Text = ds.Rows[0]["Agent_Dept_Name"].ToString();
                        lblprojectName.Text = ds.Rows[0]["Project_Name"].ToString();
                        lbldepttype.Text = ds.Rows[0]["DepartmentName"].ToString();
                        lbldeptcatg.Text = ds.Rows[0]["CategoryName"].ToString();
                        lblName.Text = ds.Rows[0]["Authorized_Person_Name"].ToString();
                        lblemail.Text = ds.Rows[0]["Email"].ToString();
                        lblDesig.Text = ds.Rows[0]["Designation"].ToString();
                        lblstreet.Text = ds.Rows[0]["DNo_Street"].ToString();
                        lblmobile.Text = ds.Rows[0]["Mobile"].ToString();
                        lblvillage.Text = ds.Rows[0]["Village"].ToString();
                        lblmandal.Text = ds.Rows[0]["Mandal"].ToString();
                        lblstate.Text = ds.Rows[0]["State"].ToString();
                        lbldistrict.Text = ds.Rows[0]["District"].ToString();
                        lblpincode.Text = ds.Rows[0]["PinCode"].ToString();
                        hlDocumentView.NavigateUrl = "~/Views/AppendixDocuments.aspx?" + QStringEncDecrypt.Encrypt("col=" + ds.Rows[0]["NE_COL_letter_Path"].ToString());

                        // lblsupremarks.Text = ds.Rows[0]["Sup_Remarks"].ToString();
                        // lbljoint.Text = ds.Rows[0]["JD_Remarks"].ToString();
                        Session["ProjectID"] = tid;
                        hdnstatus.Value = ds.Rows[0]["NE_JD_Status"].ToString();


                        //  ipdf.Attributes["src"] = ResolveUrl("PdfHandler.ashx?filepath=" + ds.Rows[0]["File_Path"].ToString());
                        // bytes = FileToByteArray(ds.Rows[0]["File_Path"].ToString());
                        if (hdnstatus.Value == "10" || hdnstatus.Value == "12")
                        {
                            lblflowstatus.Text = ds.Rows[0]["JD_Status"].ToString();
                            lblflowstatus.Visible = true;
                            lnkaddnotes.Visible = false;
                            txtremarks.Visible = false;
                            pnlsign.Visible = true;
                            // btnaccept.Visible = false;
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('hide');", true);
                            //btnreject.Visible = false;
                        }
                        else
                        {
                            lblflowstatus.Visible = false;
                            lnkaddnotes.Visible = true;
                            txtremarks.Text = "";
                            txtremarks.Visible = true;
                            pnlsign.Visible = false;
                            if (hdnstatus.Value!="11")
                            {
                                ubal.UpdateApproverejectstatusJD("2", tid, "", "", "");
                            }
                           
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "hidebutton('show');", true);
                            //  btnaccept.Visible = true;
                            //btnreject.Visible = true;
                        }
                        if (ds.Rows.Count > 0)
                        {
                            //grdstatus.DataSource = ds.Tables[1];
                            //grdstatus.DataBind();
                        }
                        pnlgrid.Visible = false;
                        pnlform.Visible = true;

                        BindRemarks(tid);

                    }



                }
            }
            catch (Exception)
            {

                throw;
            }
        }
        protected void lnkaddnotes_Click(object sender, EventArgs e)
        {

            if (hdnstatus.Value == "2" || hdnstatus.Value == "1" || hdnstatus.Value == "11")
            {
                txtremarks.Visible = true;

                txtremarks.Focus();
                pnlsign.Visible = false;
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
        protected void grd1_RowDataBound(object sender, GridViewRowEventArgs e)
        {

        }

        public void Updatestatus(string regid, string status, string remarks)
        {
            Sendmail sm = new Sendmail();
            string user = hfuserid.Value;
            //string newfile = "", jcpath = "";

            //string path = hdnfilepath.Value;
            //string dt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
            //string filename = Path.GetFileNameWithoutExtension(path);
            //newfile = regid + "_" + dt + "_COMMNotes.pdf";
            //string n = Path.GetDirectoryName(path) + "\\" + newfile;
            //if (File.Exists(path))
            //{
            //    string oldFile = path;
            //    jcpath = AddDataToNewPage(oldFile, n);
            //}
            bool res = ubal.UpdateApproverejectstatusJD(status, regid, remarks, user, "");
            if (res)
            {
                if (status == "10")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Forwarded to SUPT,R&R Successfully','success');", true);
                    Bindgrid("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }
                if (status == "12")
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Returned to Commissioner Successfully','success');", true);
                    // sm.SendMail(txtemail.Text, "Support@aptonline.in", "Test", "Test Content", "");
                    Bindgrid("");
                    pnlgrid.Visible = true;
                    pnlform.Visible = false;
                }
                //if (status == "5")
                //{
                //    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Updated!','Returned to JD,R&R Successfully','success');", true);
                //    // sm.SendMail(txtemail.Text, "Support@aptonline.in", "Test", "Test Content", "");
                //    Bindgrid("");
                //    pnlgrid.Visible = true;
                //    pnlform.Visible = false;
                //}
            }
        }

        protected void btnaccept_Click(object sender, EventArgs e)
        {
            try
            {
                Updatestatus(hdnregid.Value, "10", txtremarks.Text);
            }
            catch (Exception ex)
            {

                throw ex;
            }
        }
        protected void btnreturnjd_Click(object sender, EventArgs e)
        {
            Updatestatus(hdnregid.Value, "12", txtremarks.Text);
        }

        protected void lnkback_Click(object sender, EventArgs e)
        {
            Response.Redirect(Request.RawUrl);
        }
    }
}