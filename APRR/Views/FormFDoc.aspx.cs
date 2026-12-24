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
    public partial class FormFDoc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            DataSet dtData = new DataSet();
            DataSet dtpubds = new DataSet();
            UsersBAL ub = new UsersBAL();
            string ddid = Request.QueryString["DDID"];
            string pnid = Request.QueryString["PNID"];
            string appid = Request.QueryString["appid"];
            string type = Request.QueryString["type"];
            string url = Request.QueryString["url"]; 
            DataSet ds=  ub.Get_Details_From_F_DOC("", "", ddid, type);
            dtData = ub.Get_Form6A18ACT_Consent(appid);
            DataSet ds1 = ub.GetPNDataDynamic18ACTConsent(pnid);
            dtpubds = ub.GetPublishedDetailsConsent(type, appid, pnid);
            lblvillagehead.Text = ds1.Tables[0].Rows[0]["VillageName"].ToString();
            lblprojectname.Text = dtData.Tables[2].Rows[0]["Project_Name"].ToString().ToUpper();
            if (dtpubds.Tables[0].Rows.Count>0)
            {
                lblLetterNo.Text = dtpubds.Tables[0].Rows[0]["Gazzette_no"].ToString();
                lblDate1.Text = dtpubds.Tables[0].Rows[0]["Publication_Date_Gazzette"].ToString();
                lblPublished.Text = dtpubds.Tables[0].Rows[0]["Name_of_the_NewsPaper_1"].ToString();
            }
          
            if (ds.Tables[0].Rows.Count>0)
            {
                gvAgri5rec.DataSource = ds.Tables[0];

                 gvAgri5rec.DataBind();
            }
            if (ds.Tables[1].Rows.Count > 0)
            {
                List<DataTable> lstagri = SplitDataTableTomultipleAgri(ds.Tables[1], 30);
                if (lstagri.Count > 0)
                {
                    divagrihead.Visible = true;
                    lstargri.DataSource = lstagri;
                    lstargri.DataBind();
                    GridView gv = new GridView();
                    if (lstagri.Count > 0)
                    {
                        divagrihead.Visible = true;
                      
                        for (int i = 0; i < lstargri.Items.Count; i++)
                        {
                            if (lstagri[i].Rows.Count > 0)
                            {


                                gv = (GridView)(lstargri.Items[i].FindControl("gvAgri1"));
                                DataTable sdt = new DataTable();
                                sdt = lstagri[i];
                                gv.DataSource = sdt;
                                gv.DataBind();
                            }

                        }
                    }
                }

            }
            QRCodeGeneration(pnid, url, appid, ddid);
            // DataTable dt = new DataTable();
            // dt.Columns.Add("Name");
            // dt.Columns.Add("Survey");
            // dt.Columns.Add("Extent");
            // dt.Columns.Add("Remarks");
            // for (int i = 1; i < 100; i++)
            // {
            //     dt.Rows.Add("Test", "5555"+i, "99292"+i, "NA");
            // }
            // if (dt.Rows.Count>10)
            // {
            //     List<DataTable> lstagri = SplitDataTableTomultipleAgri(dt, 30);

            //     gvAgri5rec.DataSource = lstagri[0];

            //     gvAgri5rec.DataBind();


            //     GridView gv = new GridView();
            //     if (lstagri.Count > 0)
            //     {
            //         divagrihead.Visible = true;
            //         lstargri.DataSource = lstagri;
            //         lstargri.DataBind();
            //         for (int i = 0; i < lstargri.Items.Count; i++)
            //         {
            //             if (lstagri[i].Rows.Count > 0)
            //             {


            //                 gv = (GridView)(lstargri.Items[i].FindControl("gvAgri1"));
            //                 DataTable sdt = new DataTable();
            //                 sdt = lstagri[i];
            //                 gv.DataSource = sdt;
            //                 gv.DataBind();
            //             }

            //         }
            //     }
            //}
            // else
            // {
            //     gvAgri5rec.DataSource = dt;

            //     gvAgri5rec.DataBind();
            // }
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

        private void QRCodeGeneration(string PNID, string url,string appid,string DDID)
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


                ObjQR = ObjMain.CreateQrCode("Form-C No :" + PNID.Trim() + "\n"+ "Form-F No :" + DDID.Trim() + "\n" + "District Name :" + dtData.Tables[0].Rows[0]["DistName"].ToString().ToUpper() + "\n" + "Click Below URL" + "\n" + url, QRCoder.QRCodeGenerator.ECCLevel.Q, true);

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