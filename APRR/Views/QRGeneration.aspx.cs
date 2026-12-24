
using QRCoder;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace APRR.Views
{
    public partial class QRGeneration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btngen_Click(object sender, EventArgs e)
        {
            byte[] imgbyte = null;
            if (txtprojname.Text != "" && TextBox1.Text != "")
            {
                QRCodeGenerator ObjMain = new QRCodeGenerator();
                QRCodeGenerator.QRCode ObjQR = new QRCodeGenerator.QRCode(35);
                // Uri gen = new Uri(TextBox1.Text);
                ObjQR = ObjMain.CreateQrCode(TextBox1.Text, QRCoder.QRCodeGenerator.ECCLevel.Q, true);

                System.Drawing.Bitmap imgBit = ObjQR.GetGraphic(6, "#000000", "#fefae4");
                String ret = Regex.Replace(txtprojname.Text.Trim(), "[^A-Za-z0-9_. ]+", "");
                imgBit.Save("E://ProjectQRs/" + ret + ".jpeg", System.Drawing.Imaging.ImageFormat.Jpeg);
                if (File.Exists("E://ProjectQRs/" + ret + ".jpeg")) { 
                    txtprojname.Text = "";
                    TextBox1.Text = "";
                    lblstatus.Text = "QR Created";
                    using (MemoryStream stream = new MemoryStream())
                    {
                        //  imgqr.
                        imgBit.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
                        imgqr.Src = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
                        //if (File.Exists(path))
                        //{
                        //    File.Delete(path);
                        //}

                        //imgBit.Save(path);
                        stream.Close();
                    }
                }
                //using (MemoryStream stream = new MemoryStream())
                //{
                //    //  imgqr.

                //    //imgqr.ImageUrl = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
                //    //if (File.Exists(path))
                //    //{
                //    //    File.Delete(path);
                //    //}
                //    imgbyte = stream.ToArray();

                //    //imgBit.Save(path);
                //    stream.Close();

                //}
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            String ret = Regex.Replace(txtprojname.Text.Trim(), "[^A-Za-z0-9_. ]+", "");
            Zen.Barcode.Code128BarcodeDraw barcode = Zen.Barcode.BarcodeDrawFactory.Code128WithChecksum;
            var barcodeImage = barcode.Draw(txtprojname.Text, 50);

            var resultImage = new Bitmap(barcodeImage.Width, barcodeImage.Height + 20); // 20 is bottom padding, adjust to your text

            using (var graphics = Graphics.FromImage(resultImage))
            using (var font = new Font("Consolas", 8))
            using (var brush = new SolidBrush(Color.Black))
            using (var format = new StringFormat()
            {
                Alignment = StringAlignment.Center, // Also, horizontally centered text, as in your example of the expected output
                LineAlignment = StringAlignment.Far
            })
            {
                graphics.Clear(Color.White);
                graphics.DrawImage(barcodeImage, 0, 0);
                graphics.DrawString(ret, font, brush, resultImage.Width / 2, resultImage.Height, format);
            }
            resultImage.Save("E://ProjectQRs/" + ret + ".jpeg", System.Drawing.Imaging.ImageFormat.Jpeg);
            using (MemoryStream stream = new MemoryStream())
            {
                //  imgqr.
                resultImage.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
                imgqr.Src = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
                //if (File.Exists(path))
                //{
                //    File.Delete(path);
                //}

                //imgBit.Save(path);
                stream.Close();
            }
            //using (MemoryStream stream = new MemoryStream())
            //{
            //    //  imgqr.
            //    imgBit.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
            //    imgqr.Src = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
            //    //if (File.Exists(path))
            //    //{
            //    //    File.Delete(path);
            //    //}

            //    //imgBit.Save(path);
            //    stream.Close();
            //}
            //pictureBox1.Image = resultImage;
            //Zen.Barcode.Code128BarcodeDraw barcode = Zen.Barcode.BarcodeDrawFactory.Code128WithChecksum;
            //System.Drawing.Image imgBit = barcode.Draw(txtprojname.Text, 50);
            //String ret = Regex.Replace(txtprojname.Text.Trim(), "[^A-Za-z0-9_. ]+", "");
            //imgBit.Save("E://ProjectQRs/" + ret + ".jpeg", System.Drawing.Imaging.ImageFormat.Jpeg);
            //using (MemoryStream stream = new MemoryStream())
            //{
            //    //  imgqr.
            //    imgBit.Save(stream, System.Drawing.Imaging.ImageFormat.Jpeg);
            //    imgqr.Src = "data:image/jpeg;base64," + Convert.ToBase64String(stream.ToArray());
            //    //if (File.Exists(path))
            //    //{
            //    //    File.Delete(path);
            //    //}

            //    //imgBit.Save(path);
            //    stream.Close();
            //}
            //string f = DateTime.Now.ToString("yyyyMMdd_hhmmss");
            //Linear barcode = new Linear();
            //barcode.Type = BarcodeType.CODE39; //       
            //barcode.Data = txtprojname.Text;
            //barcode.X = 1;
            //barcode.Y = 60;
            //barcode.LeftMargin = 20;
            //barcode.RightMargin = 20;
            //String ret = Regex.Replace(txtprojname.Text.Trim(), "[^A-Za-z0-9_. ]+", "");

            //string Imageurl = "E://ProjectQRs/" + ret + ".png";
            //barcode.drawBarcode(Imageurl);
            //byte[] imageArray = System.IO.File.ReadAllBytes(Imageurl);
            //imgqr.Src = "data:image/jpeg;base64," + Convert.ToBase64String(imageArray.ToArray());
        }
    }
}