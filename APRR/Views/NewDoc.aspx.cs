using APRR.Utillities;
using BAL;
using DAL;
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
    public partial class NewDoc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindAgricultureStaticData();

            }
        }
        private void BindAgricultureStaticData()
        {
            try
            {
                DataTable dtAgri = new DataTable();
                DataTable dtAgri1 = new DataTable();
                dtAgri.Columns.AddRange(new DataColumn[4] { new DataColumn("Name"), new DataColumn("Survey"), new DataColumn("Extent"),
                    new DataColumn("Remarks")});
                dtAgri1.Columns.AddRange(new DataColumn[4] { new DataColumn("Name"), new DataColumn("Survey"), new DataColumn("Extent"),
                    new DataColumn("Nature")});// Remarks


                dtAgri.Rows.Add("Sunil", "12-87/A", "0.5", "Remarks");
                dtAgri1.Rows.Add("Sunil", "12 -87/A", "0.5", "Nature");//

                if (dtAgri.Rows.Count > 0)
                {

                    gvLand.DataSource = dtAgri;
                    gvLand.DataBind();
                    gvOtherLand.DataSource = dtAgri1;
                    gvOtherLand.DataBind();
                }



            }
            catch (Exception)
            {

                throw;
            }
        }
        public void BindReports(string ProjectId)
        {
            try
            {
                DataSet ds = new DataSet();
                UsersBAL ubal = new UsersBAL();
                ds = ubal.GetDetailsFormF(ProjectId);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    lblLetterNo.Text = ds.Tables[0].Rows[0]["LetterNo"].ToString();
                    lblPublished.Text = ds.Tables[0].Rows[0]["Published"].ToString();
                    lblSignDate.Text = ds.Tables[0].Rows[0]["SignDate"].ToString();
                    lblDate1.Text = ds.Tables[0].Rows[0]["Date1"].ToString();
                }
            }
            catch (Exception ex)
            {

                throw ex;
            }

        }
    }
}