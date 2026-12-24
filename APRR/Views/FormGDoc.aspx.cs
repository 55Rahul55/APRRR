using BAL;
using QRCoder;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class FormGDoc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UsersBAL ub = new UsersBAL();
            string IDK = Request.QueryString["IDK"];
           
            string pnid = Request.QueryString["PNID"];
            string appid = Request.QueryString["appid"];
            string type = Request.QueryString["type"];
            string url = Request.QueryString["url"];
            string PID = Request.QueryString["PID"];
            DataSet ds = ub.Get_Details_From_G_DOC(PID, appid, pnid, type, IDK);
            if (ds.Tables[0].Rows.Count > 0)
            {
                string dayext = DisplayWithSuffix(DateTime.Now.Day);
                lblday.Text =dayext;
                lblmonth.Text = DateTime.Now.ToString("MMMM");
                lblyear.Text = DateTime.Now.Year.ToString();
                lblprojectname.Text = ds.Tables[2].Rows[0]["Project_Name"].ToString();
                lblownername.Text = ds.Tables[2].Rows[0]["Agent_Dept_Name"].ToString();
                lbldistrict.Text= ds.Tables[1].Rows[0]["DistName"].ToString();
                lbldistrictag.Text = ds.Tables[1].Rows[0]["DistName"].ToString();
                lblmandalag.Text= ds.Tables[1].Rows[0]["MandalName"].ToString();
                lblvillageag.Text= ds.Tables[1].Rows[0]["VillageName"].ToString();
                lbldistrict1.Text = ds.Tables[1].Rows[0]["DistName"].ToString();
                lblmandal.Text = ds.Tables[1].Rows[0]["MandalName"].ToString();
                lblvillage.Text = ds.Tables[1].Rows[0]["VillageName"].ToString();
                lblextent.Text = ds.Tables[1].Rows[0]["AreaUnderRequisition"].ToString();
                lblgono.Text = ds.Tables[0].Rows[0]["Gazzette_no"].ToString();
                lblpubdate.Text = ds.Tables[0].Rows[0]["Publication_Date_NewsPaper_1"].ToString();
                lblpubnews.Text = ds.Tables[0].Rows[0]["Name_of_the_NewsPaper_1"].ToString();
                lblagreedamt.Text=  ds.Tables[3].Rows[0]["Agreed_Amount"].ToString();
                lbltotalamtext.Text= ds.Tables[3].Rows[0]["Amount_per_Total_Extent"].ToString();
                // ,C.DistName                
                // ,D.MandalName
                // ,E.VillageName
                gvAgri5rec.DataSource = ds.Tables[1];

                gvAgri5rec.DataBind();
            }
            //if (ds.Tables[1].Rows.Count > 0)
            //{
            //    List<DataTable> lstagri = SplitDataTableTomultipleAgri(ds.Tables[1], 30);
            //    if (lstagri.Count > 0)
            //    {
            //        divagri.Visible = true;
            //        lstargri.DataSource = lstagri;
            //        lstargri.DataBind();
            //        GridView gv = new GridView();
            //        if (lstagri.Count > 0)
            //        {
            //            divagri.Visible = true;
            //            lstargri.DataSource = lstagri;
            //            lstargri.DataBind();
            //            for (int i = 0; i < lstargri.Items.Count; i++)
            //            {
            //                if (lstagri[i].Rows.Count > 0)
            //                {


            //                    gv = (GridView)(lstargri.Items[i].FindControl("gvAgri1"));
            //                    DataTable sdt = new DataTable();
            //                    sdt = lstagri[i];
            //                    gv.DataSource = sdt;
            //                    gv.DataBind();
            //                }

            //            }
            //        }
            //    }

            //}
           QRCodeGeneration(pnid, url, appid, "", IDK);
        }
        public string DisplayWithSuffix(int num)
        {
            string number = num.ToString();
            if (number.EndsWith("11")) return number + "th";
            if (number.EndsWith("12")) return number + "th";
            if (number.EndsWith("13")) return number + "th";
            if (number.EndsWith("1")) return number + "st";
            if (number.EndsWith("2")) return number + "nd";
            if (number.EndsWith("3")) return number + "rd";
            return number + "th";
        }
        public DataSet TopRows(DataTable dTable, int rowCount)
        {
            List<DataRow> lstrow = new List<DataRow>();
            DataSet ds = new DataSet();

            //DataTable dtNew = new DataTable();
            //dtNew = dTable.Clone();

            //if (rowCount > dTable.Rows.Count)
            //{
            //    rowCount = dTable.Rows.Count;
            //}
            //for (int i = 0; i < rowCount; i++)
            //{
            //    DataRow drNew = dtNew.NewRow();
            //    drNew.ItemArray = dTable.Rows[i].ItemArray;
            //    dtNew.Rows.Add(drNew);
            //}
            //for (int i = 0; i < rowCount; i++)
            //{
            //    dTable.Rows.RemoveAt(i);
            //}


            //dTable.AcceptChanges();
            //ds.Tables.Add(dtNew);
            //ds.Tables.Add(dTable);
            return ds;
        }
        public DataSet TopDataRow(DataTable dt, int count)
        {
            DataTable dtn = dt.Clone();
            DataTable ndt = dt.Copy();
            int i = 0;
            foreach (DataRow row in ndt.Rows)
            {
                if (i < count)
                {
                    dtn.ImportRow(row);
                    i++;
                }
                if (i > count)
                    break;
            }
            i = 0;
            foreach (DataRow row in ndt.Rows)
            {
                if (i < count)
                {
                    dt.Rows.Remove(row);
                    i++;
                }
                if (i > count)
                    break;
            }
            DataSet ds = new DataSet();
            ds.Tables.Add(dtn);
            ds.Tables.Add(dt);
            return ds;
        }
        public List<DataTable> SplitDataTableTomultipleAgri(DataTable originalTable, int batchSize)
        {
            List<DataTable> dts = new List<DataTable>();
            DataTable dt = new DataTable();
            dt = originalTable.Clone();
            int j = 0;
            int k = 1;
            if (originalTable.Rows.Count <= batchSize)
            {
                dt.TableName = "Table_" + k;
                dt = originalTable.Copy();
                dts.Add(dt.Copy());
            }
            else
            {
                for (int i = 0; i < originalTable.Rows.Count; i++)
                {
                    dt.NewRow();
                    dt.ImportRow(originalTable.Rows[i]);
                    if ((i + 1) == originalTable.Rows.Count)
                    {
                        dt.TableName = "Table_" + k;
                        dts.Add(dt.Copy());
                        dt.Rows.Clear();
                        k++;
                    }
                    else if (++j == batchSize)
                    {
                        dt.TableName = "Table_" + k;
                        dts.Add(dt.Copy());
                        dt.Rows.Clear();
                        k++;
                        j = 0;
                    }
                }
            }

            return dts;
        }

        private void QRCodeGeneration(string PNID, string url, string appid, string DDID,string FORMG)
        {
            string path = string.Empty;
            try
            {
                UsersBAL objbal = new UsersBAL();
                DataSet dtData = new DataSet();
                dtData = objbal.Get_Form6A18ACT_Consent(appid);

                //string websiteurl = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority) + "/APRR/Views/Documents.aspx?" + QStringEncDecrypt.Encrypt("ID=" + PNID.Trim() + "&ty=FormD");
                // Uri gen = new Uri(websiteurl);
                QRCodeGenerator ObjMain = new QRCodeGenerator();
                QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);


                ObjQR = ObjMain.CreateQrCode("Form-C No :" + PNID.Trim() + "\n" + "Form-F No :" + DDID.Trim() + "\n" + "Form-G No :" + FORMG.Trim() + "\n" + "District Name :" + dtData.Tables[0].Rows[0]["DistName"].ToString().ToUpper() + "\n" + "Click Below URL" + "\n" + url, QRCoder.QRCodeGenerator.ECCLevel.Q, true);

                System.Drawing.Bitmap imgBit = ObjQR.GetGraphic(6, "#000000", "#fefae4");
                using (MemoryStream stream = new MemoryStream())
                {
                    //  imgqr.
                    imgBit.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
                    imgqr.ImageUrl = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
                    //if (File.Exists(path))
                    //{
                    //    File.Delete(path);
                    //}

                    //imgBit.Save(path);
                    stream.Close();
                }



            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}