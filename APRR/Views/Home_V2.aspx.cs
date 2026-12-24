using APRR.Utillities;
using BAL;
using Newtonsoft.Json;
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
    public partial class Home_V2 : System.Web.UI.Page
    {
        UsersBAL objBAL = new UsersBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindPNs();
                BindDDs();
                DataTable dtquestion = objBAL.Get_Chatbot_Questions();
                string[] questions = dtquestion.AsEnumerable().Select(r => r["Chatbot_Question"].ToString()).ToArray();
                hdnques.Value = string.Join(",", questions);
                btnrepeater.DataSource = dtquestion;
                btnrepeater.DataBind();
                #region " Page Visitors Count Start "

                MenuBAL obj = new MenuBAL();
                long seqno = obj.GetSequenceNumber("VISITORS");

                lblVisitorsCount.Text = seqno.ToString();

                #endregion " Page Visitors Count End "


            }
        }


        public void BindPNs()
        {
            MenuBAL obj = new MenuBAL();
            DataSet dsBoard = new DataSet();
            dsBoard = obj.GetProjectWiseApprovedPNsHomeScroll();

            if (dsBoard.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow row in dsBoard.Tables[0].Rows)
                {
                    string url = QStringEncDecrypt.Encrypt("ID=" + row["PNID"].ToString() + "&type=PN");
                    row["PNID"] = url;
                }
                repnotification.DataSource = dsBoard.Tables[0];
                repnotification.DataBind();
            }
        }

        public void BindDDs()
        {
            MenuBAL obj = new MenuBAL();
            DataSet dsBoard = new DataSet();
            dsBoard = obj.GetProjectWiseApprovedDDsHomeScroll();

            if (dsBoard.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow row in dsBoard.Tables[0].Rows)
                {
                    string url = QStringEncDecrypt.Encrypt("ID=" + row["DDID"].ToString() + "&type=DD");
                    row["DDID"] = url;
                }
                Repdd.DataSource = dsBoard.Tables[0];
                Repdd.DataBind();
            }
        }

        public static string FindMostMatchingQuestion(string input, string[] questions)
        {
            string[] inputWords = input.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);

            var query = from question in questions
                        let questionWords = question.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries)
                        let commonWords = inputWords.Intersect(questionWords, StringComparer.OrdinalIgnoreCase)
                        orderby commonWords.Count() descending
                        select new { Question = question, CommonWordsCount = commonWords.Count() };

            var mostMatchingQuestion = query.FirstOrDefault()?.CommonWordsCount > 0 ? query.First().Question : null;
            return mostMatchingQuestion;
        }

        [WebMethod]
        public static string Get_Chatbot_Question_Request(string message,string questions)
        {
          
            UsersBAL objBAL = new UsersBAL();
            UsersBAL objDAL = new UsersBAL();
           
            string jsonResult = "";
            try
            {
               
                string[] queslist = questions.Split(',');
                string mostmatchques = FindMostMatchingQuestion(message, queslist);
                DataTable dtresult = objBAL.Get_Chatbot_Question_Request(mostmatchques);

                if (dtresult.Rows.Count > 0)
                {
                    jsonResult = JsonConvert.SerializeObject(dtresult.Rows[0]);
                    jsonResult.Replace(@"\", string.Empty);
                }
               
            }
            catch (Exception ex)
            {
                jsonResult = JsonConvert.SerializeObject(ex.Message.ToString());
                jsonResult.Replace(@"\", string.Empty);
            }
            return jsonResult;
        }


        [WebMethod]
        public static List<ListItem> GetProjects()
        {
            List<ListItem> lstProjects = new List<ListItem>();

            try
            {

                UsersBAL objbal = new UsersBAL();
                DataTable dtprojects = objbal.GetDoughnutChartsProjects();

                try
                {

                    if (dtprojects.Rows.Count > 0)
                    {
                        foreach (DataRow dr in dtprojects.Rows)
                        {

                            lstProjects.Add(new ListItem { Value = dr["ProjectID"].ToString(), Text = dr["Project_Name"].ToString() });
                        }
                    }

                }
                catch (Exception ex)
                {
                    ex.Message.ToString();

                }


            }
            catch (Exception ex)
            {
                ex.Message.ToString();

            }

            return (lstProjects);
        }

        [WebMethod]
        public static List<ListItem> GetDistricts(string ProjectID)
        {
            List<ListItem> lstDistrict = new List<ListItem>();

            try
            {

                UsersBAL objbal = new UsersBAL();
                DataTable dtdistricts = objbal.GetDoughnutChartsDistricts(ProjectID);

                try
                {

                    if (dtdistricts.Rows.Count > 0)
                    {
                        foreach (DataRow dr in dtdistricts.Rows)
                        {

                            lstDistrict.Add(new ListItem { Value = dr["DistID"].ToString(), Text = dr["DistName"].ToString() });
                        }
                    }

                }
                catch (Exception ex)
                {
                    ex.Message.ToString();

                }


            }
            catch (Exception ex)
            {
                ex.Message.ToString();

            }

            return (lstDistrict);
        }

        [WebMethod]
        public static List<chartdata> GetProjectData(string ProjectID, string DistrictID)
        {
            List<chartdata> lst = new List<chartdata>();

            try
            {
                UsersBAL objbal = new UsersBAL();
                DataTable dtchartdata = objbal.GetDoughnutChartsData(ProjectID, DistrictID);


                if (dtchartdata.Rows.Count > 0)
                {
                    foreach (DataRow row in dtchartdata.Rows)
                    {
                        //Total_Extent_1 Acquired_Extent_1   Balance_Extent_1 Total_Cost_2    Aquired_Cost_2 Balance_Cost_2  Total_Extent_3 Acquired_Extent_3   Balance_Extent_3 Total_Extent_4  Acquired_Extent_4 Balance_Extent_4


                        chartdata lstchart = new chartdata();
                        lstchart.Total_Extent_1 = row["Total_Extent_1"].ToString();
                        lstchart.Acquired_Extent_1 = row["Acquired_Extent_1"].ToString();
                        lstchart.Balance_Extent_1 = row["Balance_Extent_1"].ToString();

                        lstchart.Total_Cost_2 = row["Total_Cost_2"].ToString();
                        lstchart.Acquired_Cost_2 = row["Aquired_Cost_2"].ToString();
                        lstchart.Balance_Cost_2 = row["Balance_Cost_2"].ToString();

                        lstchart.Total_Extent_3 = row["Total_Extent_3"].ToString();
                        lstchart.Acquired_Extent_3 = row["Acquired_Extent_3"].ToString();
                        lstchart.Balance_Extent_3 = row["Balance_Extent_3"].ToString();

                        lstchart.Total_Extent_4 = row["Total_Extent_4"].ToString();
                        lstchart.Acquired_Extent_4 = row["Acquired_Extent_4"].ToString();
                        lstchart.Balance_Extent_4 = row["Balance_Extent_4"].ToString();


                        lst.Add(lstchart);


                    }
                    //lstworkerdetails.Add(dt_anc_worker_details);
                    //lstworkerdetails = dt_anc_worker_details.AsEnumerable().ToList();
                }
            }
            catch (Exception ex)
            {
                ex.Message.ToString();
            }
            return lst;
        }
        public class chartdata
        {
            public string Total_Extent_1 { get; set; }
            public string Acquired_Extent_1 { get; set; }
            public string Balance_Extent_1 { get; set; }
            public string Total_Cost_2 { get; set; }
            public string Acquired_Cost_2 { get; set; }
            public string Balance_Cost_2 { get; set; }
            public string Total_Extent_3 { get; set; }
            public string Acquired_Extent_3 { get; set; }
            public string Balance_Extent_3 { get; set; }
            public string Total_Extent_4 { get; set; }
            public string Acquired_Extent_4 { get; set; }
            public string Balance_Extent_4 { get; set; }
        }
    }
}