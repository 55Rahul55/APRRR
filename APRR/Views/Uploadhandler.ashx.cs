using BAL;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;

namespace APRR.Views
{
    /// <summary>
    /// Summary description for Uploadhandler
    /// </summary>
    public class Uploadhandler : IHttpHandler
    {

        public void ProcessRequest(HttpContext context)
        {
            string Result = string.Empty;
            try
            {
                UsersBAL bal = new UsersBAL();
                DataTable dt = new DataTable();
                string tdt = DateTime.Now.ToString("dd_MM_yyyy_hh_mm_ss_tt");
                //new
                //string RegNo = context.Request["RegistrationNo"].ToString();
                //HttpFileCollection filecollection = context.Request.Files;
                //HttpPostedFile file = filecollection.Get(0);
                //new
                string project = context.Request["project"].ToString();
                string formcid = context.Request["formcid"].ToString();
                string reqno = context.Request["reqno"].ToString();
                string IDK = context.Request["IDK"].ToString();
                string remarks = context.Request["remarks"].ToString();
                string rbtnlstAGNonAG = context.Request["rbtnlstAGNonAG"].ToString();
                string Filepath = ConfigurationManager.AppSettings["APRRRBRForm6ADocs18ACT"] + "\\" + project + "//" + reqno + "//" + formcid + "//FormE//" + IDK;


                if (!Directory.Exists(Filepath))
                {
                    Directory.CreateDirectory(Filepath);
                }
                string filename = Filepath + "\\" + "AcceptenceDocument_" + tdt + "_" + IDK + ".pdf"; //accfile
                                                                                                      //HttpPostedFile psfile = HttpContext.Current.Request.Files[0];

                HttpFileCollection filecollection = context.Request.Files;
                HttpPostedFile psfile = filecollection.Get(0);

                psfile.SaveAs(filename);


                dt = bal.UpdateAcceptence(IDK, rbtnlstAGNonAG, filename,remarks);
                Result = dt.Rows[0]["ID"].ToString();
            }
            catch (Exception ex)
            {

                throw;
            }
            context.Response.ContentType = "text/plain";
            context.Response.Write(Result);
        }

        public bool IsReusable
        {
            get
            {
                return false;
            }
        }
    }
}