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

namespace APRR
{
    public partial class TrackStatus : System.Web.UI.Page
    {
        RequestsBAL rbal = new RequestsBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {


            }

        }
        

        [WebMethod]
        public static DataTable GetProjectData1(string SName)
        {
            DataTable dt = new DataTable();
            return dt;
        }
        public class Myobj
        {
            public Myobj(string regId, string agentDeptName, string projectName, string departmentName, string ctgryName, string autherizedPName, string designation, string email, string mobile, string dNo_Street, string village, string mandal, string district, string state, string pinCode, string filePath, string postalAddr, string Project_Category,string Project_SubCategory, string Govt_Name_Sec,string Govt_Designation, string Govt_Mobile_No, string Govt_Mail_ID, string Dept_Govt)
            {
                RegId = regId;
                AgentDeptName = agentDeptName;
                ProjectName = projectName;
                DepartmentName = departmentName;
                CtgryName = ctgryName;
                AutherizedPName = autherizedPName;
                Designation = designation;
                Email = email;
                Mobile = mobile;
                DNo_Street = dNo_Street;
                Village = village;
                Mandal = mandal;
                District = district;
                State = state;
                PinCode = pinCode;
                FilePath = filePath;
                PostalAddr = postalAddr;
                Project_Category = Project_Category;
                Project_SubCategory = Project_SubCategory;
                Govt_Name_Sec = Govt_Name_Sec;
                Govt_Designation = Govt_Designation;
                Govt_Mobile_No = Govt_Mobile_No;
                Govt_Mail_ID = Govt_Mail_ID;
                Dept_Govt = Dept_Govt;
            }

            public string RegId { get; set; }
            public string AgentDeptName { get; set; }
            public string ProjectName { get; set; }
            public string DepartmentName { get; set; }

            public string CtgryName { get; set; }
            public string AutherizedPName { get; set; }
            public string Designation { get; set; }
            public string Email { get; set; }

            public string Mobile { get; set; }
            public string DNo_Street { get; set; }
            public string Village { get; set; }
            public string Mandal { get; set; }

            public string District { get; set; }
            public string State { get; set; }
            public string PinCode { get; set; }
            public string FilePath { get; set; }
            public string PostalAddr { get; set; }
            public string Project_Category { get; set; }
            public string Project_SubCategory { get; set; }
            public string Govt_Name_Sec { get; set; }
            public string Govt_Designation { get; set; }
            public string Govt_Mobile_No { get; set; }
            public string Govt_Mail_ID { get; set; }
            public string Dept_Govt { get; set; }

        }

        [System.Web.Services.WebMethod(EnableSession = true)]
        public static List<ListItem> GetProjectData(string Pid)
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dt = new DataTable();
            DataSet ds = new DataSet();

            List<DataRow> datas = new List<DataRow>();
            dt = objbal.GetProjectIdData(Pid);
            if (dt.Rows.Count > 0)
            {
                 // List<ListItem> datas = new List<ListItem>();
                foreach (DataRow row in dt.Rows)
                {
                   
                    string RegId = Convert.ToString(row["Registration_ID"]);
                    string AgentDeptName = Convert.ToString(row["Agent_Dept_Name"]);

                    string ProjectName = Convert.ToString(row["Project_Name"]);
                    string DepartmentName = Convert.ToString(row["DepartmentName"]);

                    string CtgryName = Convert.ToString(row["CategoryName"]);
                    string AutherizedPName = Convert.ToString(row["Authorized_Person_Name"]);

                    string Designation = Convert.ToString(row["Designation"]);
                    string Email = Convert.ToString(row["Email"]);

                    string Mobile = Convert.ToString(row["Mobile"]);
                    string DNo_Street = Convert.ToString(row["DNo_Street"]);

                    string Village = Convert.ToString(row["Village"]);
                    string Mandal = Convert.ToString(row["Mandal"]);

                    string District = Convert.ToString(row["District"]);
                    string State = Convert.ToString(row["State"]);

                    string PinCode = Convert.ToString(row["PinCode"]);
                    string FilePath = Convert.ToString(row["File_Path"]);
                    string PostalAddr = Convert.ToString(row["Postal_Address"]);
                    string Project_Category = Convert.ToString(row["Project_Category"]);
                    string Project_SubCategory = Convert.ToString(row["Project_SubCategory"]);
                    string Govt_Name_Sec = Convert.ToString(row["Govt_Name_Sec"]);
                    string Govt_Designation= Convert.ToString(row["Govt_Designation"]);
                    string Govt_Mobile_No = Convert.ToString(row["Govt_Mobile_No"]);
                    string Govt_Mail_ID = Convert.ToString(row["Govt_Mail_ID"]);
                    string Dept_Govt = Convert.ToString(row["Dept_Govt"]);
                    //ListItem listitem = new ListItem(RegId, AgentDeptName, ProjectName, DepartmentName,CtgryName,AutherizedPName,Designation,Email, Mobile,DNo_Street,Village,Mandal,District,State,PinCode,FilePath,PostalAddr);
                    // datas.Add(RegId, AgentDeptName, ProjectName, DepartmentName, CtgryName, AutherizedPName, Designation, Email, Mobile, DNo_Street, Village, Mandal, District, State, PinCode, FilePath, PostalAddr);
                    //datas.Add(obj);
                    Myobj obj = new Myobj(RegId, AgentDeptName, ProjectName, DepartmentName, CtgryName, AutherizedPName, Designation, Email, Mobile, DNo_Street, Village, Mandal, District, State, PinCode, FilePath, PostalAddr, Project_Category, Project_SubCategory,Govt_Name_Sec, Govt_Designation, Govt_Mobile_No, Govt_Mail_ID, Dept_Govt);
                    datas.Add(row);
                    // ListItem lst = new ListItem(row);
                    //datas.Add(obj);
                  
                }
            }
            return null;
            //DataTable dt = obj._commonobj.SearchAccNo(SName, "", "GETIMAGE");
            //return ConvertTo<ListItem>(datas);
        }
        protected void btnView_Click(object sender, EventArgs e)
        {
            UsersBAL objbal = new UsersBAL();
            DataTable dt = new DataTable();
            DataSet ds = new DataSet();

            string Pid = txtReferenceNo.Text.Trim();
            List<DataRow> datas = new List<DataRow>();
            dt = objbal.GetProjectIdData(Pid);
            if (dt.Rows.Count > 0)
            {
                //List<ListItem> datas = new List<ListItem>();
                foreach (DataRow row in dt.Rows)
                {

                    string RegId = Convert.ToString(row["Registration_ID"]);
                    string AgentDeptName = Convert.ToString(row["Agent_Dept_Name"]);

                    string ProjectName = Convert.ToString(row["Project_Name"]);
                    string DepartmentName = Convert.ToString(row["DepartmentName"]);
                    string DeptId = Convert.ToString(row["Department_Type_ID"]);

                    string CtgryName = Convert.ToString(row["CategoryName"]);
                    string AutherizedPName = Convert.ToString(row["Authorized_Person_Name"]);

                    string Designation = Convert.ToString(row["Designation"]);
                    string Email = Convert.ToString(row["Email"]);

                    string Mobile = Convert.ToString(row["Mobile"]);
                    string DNo_Street = Convert.ToString(row["DNo_Street"]);

                    string Village = Convert.ToString(row["Village"]);
                    string Mandal = Convert.ToString(row["Mandal"]);
                    string MandalId= Convert.ToString(row["MandalID"]);
                    string VillageId= Convert.ToString(row["VillageID"]);
                    string District = Convert.ToString(row["District"]);
                    string DistId= Convert.ToString(row["DistrictID"]);
                    string State = Convert.ToString(row["State"]);

                    string PinCode = Convert.ToString(row["PinCode"]);
                    string FilePath = Convert.ToString(row["File_Path"]);
                    string PostalAddr = Convert.ToString(row["Postal_Address"]);
                    string DeptCtgryId= Convert.ToString(row["Department_Category_ID"]);
                    //Project_Category Project_SubCategory Govt_Name_Sec Govt_Mobile_No  Govt_Mail_ID Dept_Govt
                    string Project_Category = Convert.ToString(row["Project_Category"]);
                    string Project_SubCategory= Convert.ToString(row["Project_SubCategory"]);
                    string Govt_Name_Sec = Convert.ToString(row["Govt_Name_Sec"]);
                    string Govt_Designation = Convert.ToString(row["Govt_Designation"]);
                    string Govt_Mobile_No = Convert.ToString(row["Govt_Mobile_No"]);
                    string Govt_Mail_ID = Convert.ToString(row["Govt_Mail_ID"]);
                    string Dept_Govt = Convert.ToString(row["Dept_Govt"]);


                    //ListItem listitem = new ListItem(RegId, AgentDeptName, ProjectName, DepartmentName,CtgryName,AutherizedPName,Designation,Email, Mobile,DNo_Street,Village,Mandal,District,State,PinCode,FilePath,PostalAddr);
                    // datas.Add(RegId, AgentDeptName, ProjectName, DepartmentName, CtgryName, AutherizedPName, Designation, Email, Mobile, DNo_Street, Village, Mandal, District, State, PinCode, FilePath, PostalAddr);
                    //datas.Add(obj);
                    Myobj obj = new Myobj(RegId, AgentDeptName, ProjectName, DepartmentName, CtgryName, AutherizedPName, Designation, Email, Mobile, DNo_Street, Village, Mandal, District, State, PinCode, FilePath, PostalAddr, Project_Category, Project_SubCategory, Govt_Name_Sec, Govt_Designation, Govt_Mobile_No, Govt_Mail_ID, Dept_Govt);
                    datas.Add(row);
                    // ListItem lst = new ListItem(row);
                    //datas.Add(obj);
                    Response.Redirect("ViewRegDetails.aspx?Regid=" + RegId + "&Agent=" + AgentDeptName + "&PJName=" + ProjectName + "&DeptName=" + DepartmentName + "&DeptId=" + DeptId + "&CtgryName=" + CtgryName + "&APName=" + AutherizedPName + "&Designation=" + Designation + "&Email=" + Email + "&Mobile=" + Mobile + "&DNo_Street=" + DNo_Street + "&Village=" + Village + "&Mandal=" + Mandal + "&VillageId=" + VillageId + "&MandalId=" + MandalId + "&District=" + District + "&DistId=" + DistId + "&State=" + State + "&PinCode=" + PinCode + "&FilePath=" + FilePath + "&PostalAddr=" + PostalAddr + "&DeptCtgryId=" + DeptCtgryId + "&Project_Category=" + Project_Category + "&Project_SubCategory=" + Project_SubCategory + "&Govt_Name_Sec=" + Govt_Name_Sec + "&Govt_Designation=" + Govt_Designation + "&Govt_Mobile_No=" + Govt_Mobile_No + "&Govt_Mail_ID=" + Govt_Mail_ID + "&Dept_Govt=" + Dept_Govt);


                }
            }
            

        }
        protected void btnGo_Click(object sender, EventArgs e)
        {
            UsersBAL objbal = new UsersBAL();
            DataTable getrefData = new DataTable();
            DataSet dsgetrefData = new DataSet();

            try
            {
                string RefNo = txtReferenceNo.Text;
                dsgetrefData = objbal.GetReferenceData(RefNo);
                if (dsgetrefData.Tables.Count > 0)
                {
                    if (dsgetrefData.Tables[0].Rows.Count > 0 && dsgetrefData.Tables[1].Rows.Count > 0)
                    {
                        string ProjectId = dsgetrefData.Tables[0].Rows[0]["Project_ID"].ToString();
                        //lblrefNo.InnerText = ProjectId;
                        string ProjectName = dsgetrefData.Tables[0].Rows[0]["Project_Name"].ToString();
                        lblPrjctName.InnerText = ProjectName + ",";
                        string Status = dsgetrefData.Tables[0].Rows[0]["Status"].ToString();
                        lblStatus.InnerText = Status;
                        string StatusFlag = dsgetrefData.Tables[0].Rows[0]["Approved_Status_Flag"].ToString();
                        string StatusId = dsgetrefData.Tables[0].Rows[0]["Status_ID"].ToString();
                        if (StatusId == "9")
                        {
                            lnkViewEdit.Visible = true;
                        }
                        else
                        {
                            lnkViewEdit.Visible = false;
                        }

                        string Project_Name = dsgetrefData.Tables[1].Rows[0]["Data"].ToString();
                        string SubmittedDate = dsgetrefData.Tables[1].Rows[1]["Data"].ToString();
                        if (SubmittedDate == null || SubmittedDate == string.Empty)
                        {
                            SubmittedDate = "";
                        }
                        string StatusAtSP = dsgetrefData.Tables[1].Rows[2]["Data"].ToString();
                        lblstatusAtSP.InnerText = StatusAtSP;
                        string RemarksBySp = dsgetrefData.Tables[1].Rows[3]["Data"].ToString();
                        string DtofApprovalSP = dsgetrefData.Tables[1].Rows[4]["Data"].ToString();
                        if (DtofApprovalSP == null || DtofApprovalSP == string.Empty)
                        {
                            DtofApprovalSP = "";
                        }

                        string StatusAtJD = dsgetrefData.Tables[1].Rows[5]["Data"].ToString();
                        lblstatusAtJD.InnerText = StatusAtJD;
                        string RemarksByJD = dsgetrefData.Tables[1].Rows[6]["Data"].ToString();
                        string DtopApprovalByJD = dsgetrefData.Tables[1].Rows[7]["Data"].ToString();
                        if (DtopApprovalByJD == null || DtopApprovalByJD == string.Empty)
                        {
                            DtopApprovalByJD = "";
                        }
                        string StatusByComissioner = dsgetrefData.Tables[1].Rows[8]["Data"].ToString();
                        lblstatusAtCmsnr.InnerText = StatusByComissioner;
                        string RemarksByComissioner = dsgetrefData.Tables[1].Rows[9]["Data"].ToString();
                        string DtopApprovalByCmsnr = dsgetrefData.Tables[1].Rows[10]["Data"].ToString();
                        if (DtopApprovalByCmsnr == null || DtopApprovalByCmsnr == string.Empty)
                        {
                            DtopApprovalByCmsnr = "";
                        }

                        lblProjectName.Text = Project_Name;
                        lblSubmittedDate.Text = SubmittedDate;
                        lblSPSubmitDate.InnerText = SubmittedDate;
                        lblSPSubmitDate.Visible = true;
                        lblSPStatus.Text = StatusAtSP;
                       // lblSPRemarks.Text = RemarksBySp;
                        lblSPDateofDelivery.Text = DtofApprovalSP;

                        lblJDStatus.Text = StatusAtJD;
                        //lblJDRemarks.Text = RemarksByJD;
                        lblJDDateofDelivery.Text = DtopApprovalByJD;
                        lblJDAprvalDate.InnerText = DtopApprovalByJD;

                        lblCmsnrStatus.Text = StatusByComissioner;
                       // lblCmsnrRemarks.Text = RemarksByComissioner;
                        lblCmsnrDateofDelivery.Text = DtopApprovalByCmsnr;
                        lblCmsnrAprvalDate.InnerText = DtopApprovalByCmsnr;


                        ////
                        lblProjectName.Enabled = false;
                        lblSubmittedDate.Enabled = false;
                        lblSPStatus.Enabled = false;
                        lblSPDateofDelivery.Enabled = false;

                        lblJDStatus.Enabled = false;
                        lblJDDateofDelivery.Enabled = false;

                        lblCmsnrStatus.Enabled = false;
                        lblCmsnrDateofDelivery.Enabled = false;
                        divMainPanel.Visible = true;

                        //Page.ClientScript.RegisterStartupScript(this.GetType(), "CallMyFunction", "MyFunction()", true);

                        ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "MyFunction('" + StatusFlag + "')", true);
                    }
                    else
                    {
                        divMainPanel.Visible = false;
                        lblNoData.InnerText = "No Data Found";
                        divNoData.Visible = true;

                    }

                }
                else
                {

                }



            }
            catch (Exception ex)
            {
                ex.Message.ToString();

            }
            //return getrefData;
        }




    }
}