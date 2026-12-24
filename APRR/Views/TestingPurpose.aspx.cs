using BAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class TestingPurpose : System.Web.UI.Page
    {
        UsersBAL objBAL = new UsersBAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DataTable dtquestion = objBAL.Get_Chatbot_Questions();
                string[] questions = dtquestion.AsEnumerable().Select(r => r["Chatbot_Question"].ToString()).ToArray();             
                hdnques.Value = string.Join(",", questions);//mostmatchques;

            }

        }

        public string FindMostMatchingQuestion(string input, string[] questions)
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
        //public int ComputeLevenshteinDist(string str1,string str2)
        //{
        //    int[,] dist = new int[str1.Length + 1, str2.Length + 1];
        //    for(int i=0;i<= str1.Length; i++)
        //    {
        //        dist[i, 0] = i;
        //    }
        //    for (int j = 0; j <= str2.Length; j++)
        //    {
        //        dist[0, j] = j;
        //    }
        //    for(int i=1;i<= str1.Length; i++)
        //    {
        //        for (int j = 1; j <= str2.Length; j++)
        //        {
        //            int tran = (str1[i - 1] == str2[j - 1]) ? 0 : 1;
        //            dist[i, j] = Math.Min(
        //                 Math.Min(dist[i - 1, j ] + 1, dist[i, j-1] + 1),
        //                 dist[i - 1, j - 1] + tran
        //                );
        //        }
        //    }
        //    return dist[str1.Length, str2.Length];
        //}

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            string txtQues = txtquestion.Text;
            string ques = hdnques.Value;
            string[] questions = ques.Split(',');
            string mostmatchques = FindMostMatchingQuestion(txtQues, questions);
            lblmatchque.Text = mostmatchques;
            string mostmatchans = string.Empty;
            if (mostmatchques != null && !string.IsNullOrWhiteSpace(mostmatchques))
            {
                DataTable dt = objBAL.Get_Chatbot_Question_Request(lblmatchque.Text);
                mostmatchans = dt.Rows[0]["Chatbot_Answer"].ToString();
                lblanswer.Text = mostmatchans;
            }
            else
            {
                lblanswer.Text = "No Match Found!";
            }

           

        }
    }
}