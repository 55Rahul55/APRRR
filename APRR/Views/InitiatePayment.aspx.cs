using APRR.Utillities;
using BAL;
using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class InitiatePayment : System.Web.UI.Page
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
                    dtDist = objbal.GetProjectsPayments(hfuserid.Value.Trim(), portalUser.District_ID.Trim());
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
                    dtDist = objbal.GetRequisitionNoPayments(ddlProjectName.SelectedValue.Trim(), hfuserid.Value.Trim(), portalUser.District_ID.Trim());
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
                    dtDist = objbal.GetPNIDAwardPayments(hfuserid.Value.Trim(), ddlReqNo.SelectedValue.Trim(), portalUser.District_ID.Trim());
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
                    dtDist = objbal.GetDDPayments(portalUser.District_ID.Trim(), ddlProjectName.SelectedValue.Trim(), ddlReqNo.SelectedValue.Trim(),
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

     

        public void BindAwards()
        {
            Appendix1Bal ubal = new Appendix1Bal();
            string did = hdndistid.Value;
            string pid = ddlProjectName.SelectedValue.ToString();
            string Appid = ddlReqNo.SelectedValue.ToString();
            string PNID = ddlPN.SelectedValue.ToString();
            string DDID = ddlDDID.SelectedValue.ToString();
            string landtype = rbtnlstAGNonAG.SelectedValue.ToString();
            DataSet adt = ubal.GetAwardNoPayments(did, pid, Appid, PNID, DDID, landtype);
            ddlaward.Items.Clear();
            if (adt.Tables[0].Rows.Count > 0)
            {
                ddlaward.DataSource = adt.Tables[0];
                ddlaward.DataTextField = "Award_No"; //ProjectID,UPPER(Project_Name) AS Project_Name
                ddlaward.DataValueField = "Award_No";
                ddlaward.DataBind();
            }
            ddlaward.Items.Insert(0, new ListItem("Select", "00"));
        }
        public void BindSurveys()
        {
            Appendix1Bal ubal = new Appendix1Bal();
            string did = hdndistid.Value;
            string pid = ddlProjectName.SelectedValue.ToString();
            string Appid = ddlReqNo.SelectedValue.ToString();
            string PNID = ddlPN.SelectedValue.ToString();
            string DDID = ddlDDID.SelectedValue.ToString();
            string Aid = ddlaward.SelectedValue.ToString();
            string landtype = rbtnlstAGNonAG.SelectedValue.ToString();
            DataSet adt = ubal.GetSurveyNoPayments(did, pid, Appid, PNID, DDID, Aid, landtype);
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

        public void BindData()
        {
            Appendix1Bal ubal = new Appendix1Bal();
            string did = hdndistid.Value;
            string pid = ddlProjectName.SelectedValue.ToString();
            string Appid = ddlReqNo.SelectedValue.ToString();
            string PNID = ddlPN.SelectedValue.ToString();
            string DDID = ddlDDID.SelectedValue.ToString();
            string Aid = ddlaward.SelectedValue.ToString();
            string Survey = ddlsurveyno.SelectedValue.ToString();
            string agrinonagri = rbtnlstAGNonAG.SelectedValue.ToString();
            DataSet adt = ubal.GetDetailsPayments(did, pid, Appid, PNID, DDID, Aid, Survey, agrinonagri);
            if (adt != null)
            {
                pnlform.Visible = true;
                if (adt.Tables[0].Rows.Count > 0)
                {
                    gvpayment.DataSource = adt.Tables[0];
                    gvpayment.DataBind();
                    btnGenerate.Visible = true;
                }
                else
                {
                    gvpayment.DataSource = adt.Tables[0];
                    gvpayment.DataBind();
                    gvpayment.UseAccessibleHeader = true;
                    gvpayment.HeaderRow.TableSection = TableRowSection.TableHeader;
                }
                foreach (GridViewRow item in gvpayment.Rows)
                {
                    CheckBox chkMain = (CheckBox)item.FindControl("chkpn");
                    if (chkMain.Checked)
                    {
                        chkMain.Enabled = false;
                    }
                }
            }
        }

        public void Clear()
        {
         
            ddlsurveyno.Items.Clear();
            ddlaward.Items.Clear();
            ddlProjectName.ClearSelection();
            ddlReqNo.Items.Clear();
            ddlPN.Items.Clear();
            ddlDDID.Items.Clear();
         

            //txtrcdate.Text = "";
            //txtrcno.Text = "";
            pnlform.Visible = false;

        }
        protected void rbtnlstAGNonAG_SelectedIndexChanged(object sender, EventArgs e)
        {
            Clear();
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
            try
            {
                if (ddlProjectName.SelectedValue.ToString() != "00" && ddlReqNo.SelectedValue.ToString() != "00" && ddlPN.SelectedValue.ToString() != "00" && ddlDDID.SelectedValue.ToString() != "00" && ddlaward.SelectedValue.ToString() != "00" && ddlsurveyno.SelectedValue.ToString() != "00" && rbtnlstAGNonAG.SelectedIndex != -1)
                {


                    BindData();
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error!','Please Select All Feilds','error');", true);
                    return;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void btnnext_Click(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            BindData();
        }

        protected void gvpayment_PreRender(object sender, EventArgs e)
        {
            if (gvpayment.Rows.Count > 0)
            {
                gvpayment.UseAccessibleHeader = true;
                gvpayment.HeaderRow.TableSection = TableRowSection.TableHeader;
                gvpayment.FooterRow.TableSection = TableRowSection.TableFooter;
            }
        }

        [WebMethod(EnableSession = true)]
        public static string Initatepayment(List<string> lstagri)
        {
            try
            {

                Appendix1Bal abal = new Appendix1Bal();
                DataTable adt = new DataTable();
                adt.Columns.Add("IDK");

              
                int i = 0, j = 0;
                foreach (string item in lstagri)
                {
                    DataRow dr = adt.NewRow();
                    dr["IDK"] = item;
                    adt.Rows.Add(dr);
                }
                if (adt.Rows.Count>0)
                {
                    DataTable dt = abal.Update_InitiatePayment(adt);
                    if (dt.Rows.Count > 0)
                    {
                        if (dt.Rows[0]["Msg"].ToString() == "Updated")
                        {
                            DataSet pdt = abal.GetPaymentsIDs(adt);
                            if (pdt.Tables[0].Rows.Count>0)
                            {
                                Root rt = Getmodel(pdt);
                                BaseClient clientbase = new BaseClient("https://qascfms.apcfss.in:44301/RESTAdapter/Expenditure/", "expcmapp", "$expbill$17");
                                //  BaseResponse response = new BaseResponse();
                                BaseResponse responses = clientbase.GetCallAsync("BillGeneration", rt).Result;
                                return "Saved$$" + responses.ResponseMessage+" "+responses.StatusCode;
                            }

                        }
                    }
                }
                else
                {
                    return "Failed$$" + "Fail";
                }
            
            }
            catch (Exception)
            {

                return "Failed$$" + "Fail";
            }



            return "Failed$$" + "Fail";
        }



        public static Root Getmodel(DataSet pdt)
        {
            string cnt = pdt.Tables[0].Rows.Count.ToString();
            Root rt = new Root();
            MsgHdr mh = new MsgHdr();
            mh.FLAG = "50021";
            mh.TID = pdt.Tables[0].Rows[0]["TransactionID"].ToString();
            mh.DDO = "03432302002";
            mh.STYPE = "532";
            mh.HOA = "4700011201226530532VN";
            mh.VCATEG = "Z001";
            mh.DMODE = "113";
            mh.TGAMT = pdt.Tables[1].Rows[0]["PTotal"].ToString();
          //  mh.TGAMT = cnt;
            mh.TDAMT = "0";
             mh.TNAMT = pdt.Tables[1].Rows[0]["PTotal"].ToString();
           // mh.TNAMT = cnt; 
            mh.SDESC = "APCOS BILL-6110604";
            mh.TBNF = cnt;
            rt.MsgHdr = mh;
            Adjustment adj = new Adjustment();
            adj.DDO = "03432302002";
            adj.HOA = "4700011201226530532VN";
            adj.GAMT = Convert.ToInt32("0");
            List<Bnf> lstbn = new List<Bnf>();

            MsgBdy mb = new MsgBdy();

            DataTable dt = pdt.Tables[0];
           
            foreach (DataRow dr in dt.Rows)
            {
                Bnf bn = new Bnf();
                BnfHdr nh = new BnfHdr();
                nh.BCODE = dr["Unique_BenefID"].ToString();
                nh.RRNo = DateTime.UtcNow.Ticks.ToString().Substring(10);
                nh.BNAME = dr["Name_Address_IntrstedPersion"].ToString();
                nh.ACCNO = dr["Bank_Account_No"].ToString();
                nh.IFSC = dr["IFSC_Code"].ToString();
                // nh.GAMT = Convert.ToInt32(dr["Total_Amount_Payable"].ToString());
                nh.GAMT = 1;
                nh.DAMT = 0;
                // nh.NAMT = Convert.ToInt32(dr["Total_Amount_Payable"].ToString());
                nh.NAMT =1;
                nh.TDCNT = Convert.ToInt32("0");
                bn.BnfHdr = nh;
                lstbn.Add(bn);
               
            }
            mb.Bnf = lstbn;
            mb.Adjustment = adj;
            rt.MsgBdy = mb;
            return rt;
        }

        public DataTable GetBenfs()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("BCODE");
            dt.Columns.Add("RRNo");
            dt.Columns.Add("BNAME");
            dt.Columns.Add("ACCNO");
            dt.Columns.Add("IFSC");
            dt.Columns.Add("GAMT");

            dt.Columns.Add("DAMT");
            dt.Columns.Add("NAMT");
            dt.Columns.Add("TDCNT");
            dt.Rows.Add("800019", "APCOSRRNO", "APCOSOFFICE", "34195558768798", "SBIN0012909", "13537", "1268", "12269", "0");
            dt.Rows.Add("1000022554", "1008155165", "MADHURI DULIPUDI", "3266587699", "SBIN0007953", "13087", "0", "13087", "0");
            dt.Rows.Add("1000048034", "1008174556", "VENKATAMMA KADIRI", "4871010012346", "SBIN0002764", "10470", "0", "10470", "0");

            return dt;
        }

    }
}