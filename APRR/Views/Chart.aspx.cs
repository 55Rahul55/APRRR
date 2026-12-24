using BAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using Newtonsoft.Json;
using APRR.Utillities;

namespace APRR.Views
{
    public partial class Chart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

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


        //[WebMethod]
        //public static DataTable GetProjectData(string ProjectID, string DistrictID)
        //{
        //    DataTable dtdistricts = new DataTable();
        //    UsersBAL objbal = new UsersBAL();



        //    try
        //    {
        //        dtdistricts = objbal.GetDoughnutChartsData(ProjectID, DistrictID);

        //        if (dtdistricts.Rows.Count > 0)
        //        {
        //            return dtdistricts;
        //        }

        //    }
        //    catch (Exception ex)
        //    {
        //        ex.Message.ToString();

        //    }





        //    return dtdistricts;
        //}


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