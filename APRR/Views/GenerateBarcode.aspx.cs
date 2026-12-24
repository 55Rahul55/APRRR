using System;
using System.Collections.Generic;
using System.Configuration;
using System.Drawing;
using System.Drawing.Imaging;
using System.Drawing.Text;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class GenerateBarcode : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //if (!IsPostBack)
            //{
            //    GenerateBarcodes("1", "2", "3");
            //}
        }

        public static void GenerateBarcodes(string productCode, string productName, string productPrice)
        {
            Font stringFornt = new Font("Arial", 15, FontStyle.Bold, GraphicsUnit.Point);
            Font barcodeFont = new Font("Free 3 of 9", 40, FontStyle.Regular, GraphicsUnit.Point);
            Bitmap barcodeImage = new Bitmap(140, 110);
            Graphics graph = Graphics.FromImage(barcodeImage);

            graph = Graphics.FromImage(barcodeImage);
            graph.Clear(Color.White);
            graph.TextRenderingHint = TextRenderingHint.SingleBitPerPixel;
            graph.DrawString(productName, stringFornt, new SolidBrush(Color.Black), 10, 0);
            graph.DrawString(productCode, barcodeFont, new SolidBrush(Color.Black), 0, 30);
            graph.DrawString(productCode, stringFornt, new SolidBrush(Color.Black), 10, 70);
            graph.DrawString(productPrice, stringFornt, new SolidBrush(Color.Black), 10, 90);
            graph.Flush();

            //barcodeImage.Save(@"F:\barcode.png", ImageFormat.Png);
            barcodeImage.Save(@"E:\APRRDOCS\Barcodes\barcode.png", ImageFormat.Png);
            //E:\APRRDOCS\Barcodes

            barcodeImage.Dispose();
            graph.Dispose();
            barcodeFont.Dispose();
        }

        //protected void GenerateBarcodeM(object sender, EventArgs e)
        //{
        //    string barCode = txtBarcode.Text;
        //    using (Bitmap bitMap = new Bitmap(barCode.Length * 40, 80))
        //    {
        //        using (Graphics graphics = Graphics.FromImage(bitMap))
        //        {
        //            Font oFont = new Font("IDAutomationHC39M Free Version", 16);
        //            PointF point = new PointF(2f, 2f);
        //            SolidBrush blackBrush = new SolidBrush(Color.Black);
        //            SolidBrush whiteBrush = new SolidBrush(Color.White);
        //            graphics.FillRectangle(whiteBrush, 0, 0, bitMap.Width, bitMap.Height);
        //            graphics.DrawString("*" + barCode + "*", oFont, blackBrush, point);
        //        }
        //        using (MemoryStream ms = new MemoryStream())
        //        {
        //            bitMap.Save(ms, ImageFormat.Png);
        //            imgBarcode.ImageUrl = "data:image/png;base64," + Convert.ToBase64String(ms.ToArray());
        //            imgBarcode.Visible = true;
        //        }
        //    }
        //}





        //protected void btnGenrate_Click(object sender, EventArgs e)
        //{
        //    string barCode = txtBarcode.Text;
        //    System.Web.UI.WebControls.Image imgBarCode = new System.Web.UI.WebControls.Image();
        //    using (Bitmap bitMap = new Bitmap(barCode.Length * 20, 80))
        //    {
        //        using (Graphics graphics = Graphics.FromImage(bitMap))
        //        {
        //            Font oFont = new Font("IDAutomationHC39M", 16);
        //            PointF point = new PointF(2f, 2f);
        //            SolidBrush blackBrush = new SolidBrush(Color.Black);
        //            SolidBrush whiteBrush = new SolidBrush(Color.White);
        //            graphics.FillRectangle(whiteBrush, 0, 0, bitMap.Width, bitMap.Height);
        //            graphics.DrawString("*" + barCode + "*", oFont, blackBrush, point);
        //        }
        //        //Image image;
        //        using (MemoryStream ms = new MemoryStream())
        //        {


        //            bitMap.Save(ms, System.Drawing.Imaging.ImageFormat.Png);
        //            byte[] byteImage = ms.ToArray();
        //            //image = Image.FromStream()
        //            string pathsave = string.Empty;
        //            string path = ConfigurationManager.AppSettings["Barcode"] +"\\";
        //            if (!Directory.Exists(path))
        //            {
        //                Directory.CreateDirectory(path);
        //            }

        //            string fileName = string.Empty;
        //            fileName=path+Guid.NewGuid()+".png";
        //            //if (file.FileName != "")
        //            //{
        //            //    fileName = Path.GetFileNameWithoutExtension(file.FileName);
        //            //    String ret = Regex.Replace(fileName.Trim(), "[^A-Za-z0-9_. ]+", "");


        //            //    pathsave = path + "\\" + ret + dt + Path.GetExtension(file.FileName);
        //            //    file.SaveAs(pathsave);
        //            //}



        //            var bytes=Convert.ToBase64String(byteImage);
        //            imgBarCode.ImageUrl = "data:image/png;base64," + Convert.ToBase64String(byteImage);
        //            imgbarcode.ImageUrl= "data:image/png;base64," + Convert.ToBase64String(byteImage);
        //            //using (var imagefile = new FileStream(fileName, FileMode.Create))
        //            //{
        //            //    imagefile.Write(byteImage, 0, byteImage.Length);
        //            //    imagefile.Flush();
        //            //}




        //        }
        //        PlaceHolder1.Controls.Add(imgBarCode);
        //    }
        //}
    }
}