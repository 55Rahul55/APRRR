using System.Data.SqlClient;

namespace DAL
{
    public class Connections2
    {
        private static SqlConnection GetConnection(string server,
                                                    string userName,
                                                    string password,
                                                    string database)
        {
            string connectionString = "server=" + server + ";"
                    + "uid=" + userName + ";"
                    + "pwd=" + password + ";"
                    + "database=" + database + "; Pooling= false";


            return (new SqlConnection(connectionString));


        }

        //


        public static SqlConnection GetConnection()
        {
            //  LIVE    
            return GetConnection("10.10.120.224\\TMSDB", "tmsstguser", "Tm$T621Ogin0O9", "APRR");//Live DB 86
            //return GetConnection("10.96.43.86", "sa", "sa@12345", "APRR");//Live DB 86    

            //  UAT         
            //  return GetConnection("APOTPT-UATDB04", "APCRDAUAT", "1qaz!QAZ", "APRR");//UAT DB 86

            //return GetConnection("ELARRM-DB-UAT", "sa", "sa@12345", "APRR");//UAT DB 91 
        }
        public static SqlConnection GetAPRRPACKAGEConnection()
        {
            //  LIVE
            return GetConnection("10.10.120.224\\TMSDB", "tmsstguser", "Tm$T621Ogin0O9", "APRR_Packages");//Live DB 86

            //return GetConnection("10.10.120.238\\TMSDB", "sa", "sa@12345", "APRR_Packages");//Live DB 86    

            //  UAT         
            // return GetConnection("APOTPT-UATDB04", "APCRDAUAT", "1qaz!QAZ", "APRR_Packages");//UAT DB 86

            //return GetConnection("ELARRM-DB-UAT", "sa", "sa@12345", "APRR_Packages");//UAT DB 91
        }



    }
}
