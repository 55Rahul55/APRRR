using DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BAL
{
   public class SignBAL
    {
        public DataTable ValidateSign(string Userid,string tokenid)
        {
            SignDAL obj = new SignDAL();
            return obj.ValidateSign(Userid,tokenid);
        }

        public DataTable ValidateSign_IOSConsent(string Userid, string tokenid)
        {
            SignDAL obj = new SignDAL();
            return obj.ValidateSign_IOSConsent(Userid, tokenid);
        }

        public DataTable ValidateSignConsent(string Userid, string tokenid)
        {
            SignDAL obj = new SignDAL();
            return obj.ValidateSignConsent(Userid, tokenid);
        }

        public DataTable ValidateSign_Consent(string Userid, string tokenid)
        {
            SignDAL obj = new SignDAL();
            return obj.ValidateSign_Consent(Userid, tokenid);
        }
        public DataTable ValidateSign_DTAHConsent(string Userid, string tokenid)
        {
            SignDAL obj = new SignDAL();
            return obj.ValidateSign_DTAHConsent(Userid, tokenid);
        }

        public DataTable GetDigitalFlagProjectwise(string pid)
        {
            SignDAL obj = new SignDAL();
            return obj.GetDigitalFlagProjectwise(pid);
        }
        public DataTable Insert_Sign_Details(string Userid, string Roleid, string Projectid, string Reqid, string PNID, string DDID, string SignedText, string EncText, string createdby)
        {
            SignDAL obj = new SignDAL();
            return obj.Insert_Sign_Details(Userid, Roleid,Projectid,Reqid,PNID,DDID,SignedText,EncText,createdby);
        }

        public DataTable Insert_Sign_Details_IOSConsent(string Userid, string Roleid, string Projectid, string Reqid, string PNID, string DDID, string SignedText, string EncText, string createdby)
        {
            SignDAL obj = new SignDAL();
            return obj.Insert_Sign_Details_IOSConsent(Userid, Roleid, Projectid, Reqid, PNID, DDID, SignedText, EncText, createdby);
        }


        public DataTable Insert_Sign_DetailsFor_Consent(string Userid, string Roleid, string Projectid, string Reqid, string PNID, string DDID, string SignedText, string EncText, string createdby)
        {
            SignDAL obj = new SignDAL();
            return obj.Insert_Sign_DetailsFor_Consent(Userid, Roleid, Projectid, Reqid, PNID, DDID, SignedText, EncText, createdby);
        }

        public DataTable Insert_Sign_Details_Consent(string Userid, string Roleid, string Projectid, string Reqid, string PNID, string DDID, string SignedText, string EncText, string createdby)
        {
            SignDAL obj = new SignDAL();
            return obj.Insert_Sign_Details_Consent(Userid, Roleid, Projectid, Reqid, PNID, DDID, SignedText, EncText, createdby);
        }
        public DataTable Insert_Sign_Details_DTAHConsent(string Userid, string Roleid, string Projectid, string Reqid, string PNID, string DDID, string SignedText, string EncText, string createdby)
        {
            SignDAL obj = new SignDAL();
            return obj.Insert_Sign_Details_DTAHConsent(Userid, Roleid, Projectid, Reqid, PNID, DDID, SignedText, EncText, createdby);
        }
        public DataTable Insert_Errors_UI(string Userid, string PageURL, string ErrorMessage, string InsertedData)
        {
            SignDAL obj = new SignDAL();
            return obj.Insert_Errors_UI(Userid, PageURL, ErrorMessage, InsertedData);
        }
        public DataTable Insert_Sign_Details_scheme(string Userid, string Roleid, string Distid, string mandalid, string villageid, string habitation, string SignedText, string EncText, string createdby)
        {
            SignDAL obj = new SignDAL();
            return obj.Insert_Sign_Details_scheme(Userid, Roleid, Distid, mandalid, villageid, habitation, SignedText, EncText, createdby);
        }
    }
}
