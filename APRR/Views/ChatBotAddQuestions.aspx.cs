using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BAL;
using DAL;
using System.Web.Services;
using Newtonsoft.Json;
using System.Text;

namespace APRR.Views
{
    public partial class ChatBotAddQuestions : System.Web.UI.Page
    {
        UsersBAL objBAL = new UsersBAL();
        UsersBAL objDAL = new UsersBAL();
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
                            hdnUserID.Value = portalUser.UserID.ToString();

                        }
                        //DataTable dtquestion = objBAL.Get_Chatbot_Questions();
                        //btnrepeater.DataSource = dtquestion;
                        //btnrepeater.DataBind();
                        DataTable dtallquestions = objBAL.Get_All_Chatbot_Questions();
                        grdallquestions.DataSource = dtallquestions;
                        grdallquestions.DataBind();
                        
                    }
                   
                }
            }
            catch (Exception ex)
            {
                ex.Message.ToString();
                //throw ex;
            }
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {

            try
            {
                string question = txtQuestion.Text;
                string res = string.Empty;
                StringBuilder sb = new StringBuilder();
                foreach(char c in question)
                {
                    if((c >= '0'&& c <= '9')|| (c >= 'a' && c <= 'z')|| (c >= 'A' && c <= 'Z')||c == '.'||c == ' ')
                    {
                        sb.Append(c);
                    }
                    res= sb.ToString();
                }

                DataTable result = objBAL.Insert_Chatbot_Questions(res, txtAnswer.Text, hdnUserID.Value);
                if (result.Rows.Count > 0)
                {
                    string ID = result.Rows[0]["ID"].ToString();
                    string msg = result.Rows[0]["MSG"].ToString();
                    txtAnswer.Text = txtQuestion.Text= "";

                    if (ID == "1")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success', '" + msg + "','success');", true);
                    }
                    else if (ID == "0")
                    {
                        ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error', '" + msg + "','error');", true);
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error', 'Failed to Insert,Try Again','error');", true);
                }
            }
            catch(Exception ex)
            {
                throw ex;
            }  
        }

       

        [WebMethod]
        public static string Get_Chatbot_Question_Request(string message)
        {
            UsersBAL objBAL = new UsersBAL();
            UsersBAL objDAL = new UsersBAL();
            string jsonResult = "";
            try
            {
               // UsersDAL portalUser = (UsersDAL)HttpContext.Current.Session["PortalUser"];
                //if (portalUser != null)
                //{
                    //string UserID = portalUser.UserID.ToString();
                    DataTable dtresult = objBAL.Get_Chatbot_Question_Request(message);

                    if (dtresult.Rows.Count > 0)
                    {
                        jsonResult = JsonConvert.SerializeObject(dtresult.Rows[0]);
                        jsonResult.Replace(@"\", string.Empty);
                    }
                //}
            }
            catch (Exception ex)
            {
                jsonResult = JsonConvert.SerializeObject(ex.Message.ToString());
                jsonResult.Replace(@"\", string.Empty);
            }
            return jsonResult;
        }

        protected void grdallquestions_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Submit")
                {
                    GridViewRow row = (GridViewRow)(((Button)e.CommandSource).NamingContainer);
                    string idk = e.CommandArgument.ToString();
                    int idkval = Convert.ToInt32(idk);
                    hdnidk.Value = idk;
                    string isactive = (row.FindControl("lblactive") as Label).Text;
                    char active = Convert.ToChar(isactive);
                    hdnact.Value = isactive;
                    DataTable result = objBAL.Update_Chatbot_Questions(idkval, active);
                    if (result.Rows.Count > 0)
                    {
                        string ID = result.Rows[0]["ID"].ToString();
                        string msg = result.Rows[0]["MSG"].ToString();
                        if (ID == "1")
                        {
                           

                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Success', '" + msg + "','success');", true);
                            DataTable dtallquestions = objBAL.Get_All_Chatbot_Questions();
                            grdallquestions.DataSource = dtallquestions;
                            grdallquestions.DataBind();


                        }
                       
                        else if (ID == "0")
                        {
                            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "Message('Error', '" + msg + "','error');", true);
                        }
                       
                    }
                }
            }
            catch (Exception)
            {

                throw;
            }

        }

        protected void grdallquestions_PreRender(object sender, EventArgs e)
        {
            if (grdallquestions.Rows.Count > 0)
            {
                grdallquestions.UseAccessibleHeader = true;
                grdallquestions.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
        }

       
        protected void grdallquestions_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                Label status = (Label)e.Row.FindControl("lblactive");
                string actval = status.Text;
                Button btnsubmit = (Button)e.Row.FindControl("btntoggle");
                if (actval == "N")
                {
                    btnsubmit.Text = "Enabled";
                    btnsubmit.CssClass = "btn btn-success";
                }
                if (actval == "Y")
                {
                    btnsubmit.Text = "Disabled";
                    btnsubmit.CssClass = "btn btn-danger";
                }
            }
        }
    }

}