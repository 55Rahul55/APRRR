using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Newtonsoft.Json;
using Org.BouncyCastle.Crypto;
using Org.BouncyCastle.Crypto.Parameters;
using Org.BouncyCastle.Security;
using System.Threading.Tasks;
using System.Text;
using System.Security.Cryptography;
using System.IO;
using System.Net.Http;
using Org.BouncyCastle.Crypto.Encodings;
using Org.BouncyCastle.Crypto.Engines;
using Org.BouncyCastle.Crypto.Digests;

namespace APRR.Views
{
    public partial class Testblockchain : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }
        #region Hash Generation
        static async Task<string> generateHashKeyBlockChian(string signfilepath, string PNID)
        {
            try
            {
                //AES Key Genarator
                byte[] appKey = GenerateSecureKey();

                //string username = "elarrm";// Pre prod
                //string password = "eLARRM@123";// Pre prod
                string username = "eLARRMBC"; // Live
                string password = "eLARRMBC@123";
                //Converting Password to SHA512
                byte[] PasswordBytes = Encoding.UTF8.GetBytes(password);
                SHA512 sha512 = SHA512.Create();
                byte[] hashBytes = sha512.ComputeHash(PasswordBytes);
                string hashedPassword = BitConverter.ToString(hashBytes).Replace("-", "").ToLower();

                string loginUrl = "http://docchain.bcpreprod.nic.in/v2.0/user/login"; // Pre Prod
               // string loginUrl = "http://docbcapi1.certificatechain.nic.in/v2.0/user/login"; // Live

                string loginresponseAfterDecrpt = await loginAPIAuth(loginUrl, username, hashedPassword, appKey);


                Loginaccesskeys loginresponsedecrptjson = JsonConvert.DeserializeObject<Loginaccesskeys>(loginresponseAfterDecrpt);
                string accessToken = loginresponsedecrptjson.access;

                string secureSecertKey = loginresponsedecrptjson.securesecretkey;


                string hashapiUrl = "http://docchain.bcpreprod.nic.in/v2.0/certificate/createhash";// Pre prod
               // string hashapiUrl = "http://docbcapi1.certificatechain.nic/v2.0/certificate/createhash";// Live






                string stateCode = "AP";
                string departmentID = "WDM";
                string certificatetype = "PN";
                string issueddate = DateTime.Now.ToString("yyyyMMdd");
                //string issueddate = "20231012";
                //  string unquiefilename = "PNID000004"; //genarate through unquie key
                //string unquiefilename = PNID.Substring(PNID.Length - 6);
                Random rd = new Random();
                 string unquiefilename = rd.Next(000000, 999999).ToString("D6");
               // string unquiefilename = PNID.Substring(PNID.Length - 6);
                string certid = stateCode + "-" + departmentID + "-" + certificatetype + "-" + issueddate + "-" + unquiefilename;
                string signerkey = "";
                string signature = "";
                string filePath = signfilepath;
                // string filePath = @"E:/APRR_PAPOLAVARAM_Sol_Backup/02092023_1243/APRR_PAPOLAVARAM/APRR_PAPOLAVARAM/Files/SignedDocument.pdf";
                byte[] fileContent = File.ReadAllBytes(filePath);
                byte[] filehashBytes = sha512.ComputeHash(fileContent);
                string FilehashValue = BitConverter.ToString(filehashBytes).Replace("-", "").ToLower();



                var preqdataformation = new
                {
                    statecode = stateCode,
                    dept = departmentID,
                    certificatetype = certificatetype,
                    issueddate = issueddate,
                    certificates = new[]
                    {
                        new{
                        //certid = "AP-RandR-POLAVARAM_PN-20231010-PNID000001",
                        certid = certid,
                        certdata = FilehashValue,
                        signerkey = signerkey,
                        signature = signature
                        }
                    }
                };
                string preqdataformationJson = JsonConvert.SerializeObject(preqdataformation);

                //string convertappKey = Encoding.UTF8.GetString(appKey);

                string encryptedpreqdataformation = New_EncryptBySymmetricKey(preqdataformationJson, secureSecertKey);

                var HashFilePayload = new
                {
                    preqheader = new
                    {
                        username = username,
                        authtoken = accessToken,
                        operation = "create_hash"
                    },
                    preqdata = encryptedpreqdataformation

                };


                string responsedatetime = "";
                string dataExtract = "";
                using (var httpClient = new HttpClient())
                {

                    try
                    {
                        string jsonRequestContent = JsonConvert.SerializeObject(HashFilePayload);

                        var request = new HttpRequestMessage(HttpMethod.Post, hashapiUrl);
                        request.Content = new StringContent(jsonRequestContent, Encoding.ASCII, "application/json");
                        request.Headers.Authorization = new System.Net.Http.Headers.AuthenticationHeaderValue("Bearer", accessToken);
                        HttpResponseMessage response = await httpClient.SendAsync(request);
                        if (response.IsSuccessStatusCode)
                        {
                            string apiResponse = await response.Content.ReadAsStringAsync();

                            Hashfiledatetime decrptjson = JsonConvert.DeserializeObject<Hashfiledatetime>(apiResponse);

                            responsedatetime = decrptjson.datetime;
                            dataExtract = decrptjson.data;


                        }
                        else
                        {
                            string apiResponse = await response.Content.ReadAsStringAsync();

                        }
                    }
                    catch (HttpRequestException ex)
                    {
                        // Console.WriteLine(ex);
                        throw new HttpRequestException("Hash Api Error:" + ex);



                    }

                }

                byte[] secureSecertKeystringToByte = Convert.FromBase64String(secureSecertKey);
                string decrptfinaldata = New_DecryptBySymmetricKey(dataExtract, secureSecertKey);
                string returnstring = decrptfinaldata.ToString();


                Blockchainobject Deserializationdecrptfinaldata = JsonConvert.DeserializeObject<Blockchainobject>(decrptfinaldata);


                string Blockchain_Status = "";
                string finalcertid = "";
                string finaltxtrefno = "";

                if (Deserializationdecrptfinaldata.validlist.Count > 0)
                {
                    foreach (var validlistitem in Deserializationdecrptfinaldata.validlist)
                    {
                        Blockchain_Status = "Success";
                        finalcertid = validlistitem.certid;
                        finaltxtrefno = validlistitem.txnrefno;
                    }
                }
                else
                {
                    //Console.WriteLine("validlist is empty");
                }
                if (Deserializationdecrptfinaldata.inValidlist.Count > 0)
                {
                    foreach (var INvalidlistitem in Deserializationdecrptfinaldata.inValidlist)
                    {
                        Blockchain_Status = INvalidlistitem.error_msg;
                        finalcertid = INvalidlistitem.certid;
                        finaltxtrefno = "";
                    }
                }
                else
                {
                    //Console.WriteLine("Invalidlist is empty");
                }

                //      DataTable dt = InsertHashDataDb(username, accessToken, secureSecertKey, certid, filePath, stateCode, departmentID,
                //certificatetype, issueddate, unquiefilename, certid, FilehashValue, signerkey, signature, encryptedpreqdataformation, Blockchain_Status, responsedatetime,
                //decrptfinaldata, finalcertid, finaltxtrefno);
                //      if (dt.Rows.Count > 0)
                //      {
                //          string id = dt.Rows[0]["ID"].ToString();
                //          string MESSAGE = dt.Rows[0]["MSG"].ToString();
                //          Console.WriteLine("id: " + id + "MESSAGE:  " + MESSAGE);
                //      }
                //      else
                //      {
                //          string id = dt.Rows[0]["ID"].ToString();
                //          string MESSAGE = dt.Rows[0]["MSG"].ToString();
                //          Console.WriteLine("id: " + id + "MESSAGE:  " + MESSAGE);
                //      }
                return returnstring;
            }

            catch (Exception ex)
            {
                throw ex;

            }

        }

        static async Task<string> loginAPIAuth(string loginUrl, string username, string hashedPassword, Byte[] appKey)
        {
            var loginPayload = new
            {
                username = username,
                password = hashedPassword,
                appkey = appKey
            };
            string jsonPayload = JsonConvert.SerializeObject(loginPayload);
            // Replace with your public key
            //  string publicKey = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAl9T2tj5R4yrLVyoWba/Tb4h26Xo4nnE4LWsufiffdBspo4JvuVzY02cM4GuR0G4qyXu3XLTpgIvDsOHyABl5qjW0DpYMJnfgdQlLbelmDXu8SV7vN4mdXFASAvaojBim33sRZQVb+xHEUTsgiusza2W/2LJHWiQEpPvB89IJnyKU4Tu/A3wkEpErPUCtOUP1OsNw4MH5X/j4YEiPrDfbjL91CrJmacKEEu8ZYZDl0zM3u1Tazs8QgPDWPYDxt39xcVcLiDh3/0ch9Mf0J/moEuqXCLgm6AMkW/cwf+4MVBLkT84Tq1wLUW2C2oXjDMIt3x2ZFI/6fmKsjz9CCZPkvwIDAQAB"; //Pre Prod

            // string publicKey = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAlw1D2thsNjk4EdSkIsyF nyKM6vAffuyLBq2FftzePoIl55g141i0hpdoVJ4Y2lQZdW7yucnvIWq8UPM1zJQH maakWEFBnEuSkg1VL7N+VBbvubAl1JCgrlRBW1R7V2jBopHJDAd00YwMLBHBH8Fz 2jv66L1pBAPAgk1IHMPTgoAOgPf88r+YTbZiByu2nlqLLN7ZuVFezC+/ss7rajbn GLodWI5k72dKYHddyYTG8KJGBLKiw8E8WFKi1TZT9zvxJQs+xb7yqRmYUwYPTPNg 4yUacmJ9Hd7Y9K+FzktZ8JuJsyp8DbcHklgSR6ALQtprtYapiVSmSdz+E/rdJXLPYQIDAQAB"; //Live
            string publicKey = "MIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAqTIW6nerTE1GODxYADIBAi3LfRjB5SlZNlUrEU8rPISW0q020nRL8waOZZj8s5RuWOUfn8DLvtOwpydRU3Xen /hcAvyP8PrmPRZzXXgeAjQ+j2ad30YXU2IGMiWsONdW1cmogBNEHY5aPMYvQtkHXrqjGzDxWmAQUT9UB+/eqqs+Vpz5SsAl6ZlF4OYavJ0egEX5Ff3AZ4bCI7h+EFAiPgsD6yjaoxrFXOEB0aZTZBBrUkeuzX5u4HfEph3IH4HmI6W+m5dtEkBJXXbA5sZ6o0kTeQsfvpJwj36X84gITpS4nw5NJuafLbtl9jY3mcj34L2cAoSVnvd+xZ+kYcJ6e1lACkUtP30SW3LG8ZJGT5X4/FLyV3XnNlTQhgXG+LNt0YKrLaftbFs23ziPQlm8bKjh/5aTKwDtz1rgVLkAWjOuP7jpYjtHGiK3xs3Z23Ak/4PkUZUcyMKvl+CEwSMOYzeE+g77TOrJBbY3B55qNocE9kt72YUz/6mTVvyQZK1T6vpKjk5jv71m65isJ+hK3PWYUL6fpewFxrBHIsx5oMr3xiEdG+fRjnn6GHPxL7mbkOQu0wSwaNIusw+Kq8J2kn1SemPYcj+cRi9lnjxzseqgc9rGbNben5aYVsjiN0Gly21rRyyOltbrdTTWCjMoOdtBCoaGcgbMldOcLzShsCAwEAAQ==";

            string encryptedJsonPayload = New_EncryptByPublicKey(jsonPayload, publicKey);
            using (var httpClient = new HttpClient())
            {
                var requestContent = new
                {
                    data = encryptedJsonPayload
                };

                string jsonRequestContent = JsonConvert.SerializeObject(requestContent);
                var request = new HttpRequestMessage(HttpMethod.Post, loginUrl);
                request.Content = new StringContent(jsonRequestContent, Encoding.ASCII, "application/json");
                HttpResponseMessage response = await httpClient.SendAsync(request);
                if (response.IsSuccessStatusCode)
                {
                    string apiResponse = await response.Content.ReadAsStringAsync();
                    //Console.WriteLine(apiResponse);
                    LoginModal DeserializationResponse = JsonConvert.DeserializeObject<LoginModal>(apiResponse);
                    string encryptedData = DeserializationResponse.data.encyptedaccessssk;
                    string Decrypt = New_DecryptBySymmetricKey(encryptedData, Convert.ToString(appKey));
                    //Console.WriteLine(Decrypt);
                    return Decrypt;


                }
                else
                {
                    throw new HttpRequestException("Login Api Error:" + response.StatusCode);
                }
            }
        }
        static byte[] GenerateSecureKey()
        {
            using (Aes KEYGEN = Aes.Create())
            {
                KEYGEN.GenerateKey();
                byte[] appKey = KEYGEN.Key;
                return appKey;
            }
        }
        static string EncryptWithKey(string data, string Key)
        {
            try
            {
                byte[] keyBytes = Convert.FromBase64String(Key);

                AsymmetricKeyParameter asymmetricKeyParameter = PublicKeyFactory.CreateKey(keyBytes);
                RsaKeyParameters rsaKeyParameters = (RsaKeyParameters)asymmetricKeyParameter;
                RSAParameters rsaParameters = new RSAParameters
                {
                    Modulus = rsaKeyParameters.Modulus.ToByteArrayUnsigned(),
                    Exponent = rsaKeyParameters.Exponent.ToByteArrayUnsigned()
                };

                using (RSACryptoServiceProvider rsa = new RSACryptoServiceProvider())
                {
                    rsa.ImportParameters(rsaParameters);
                    byte[] plaintext = Encoding.UTF8.GetBytes(data);
                    byte[] ciphertext = rsa.Encrypt(plaintext, false);
                    string cipherResult = Convert.ToBase64String(ciphertext);
                    return cipherResult;
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error: " + ex.Message);
                return null;
            }

        }
        static string EncryptAes256ecb(string data, string securekey)
        {
            try
            {
                byte[] keyBytes = Convert.FromBase64String(securekey);
                using (AesCryptoServiceProvider aesCrypto = new AesCryptoServiceProvider())
                {
                    aesCrypto.Mode = CipherMode.ECB;
                    aesCrypto.Padding = PaddingMode.PKCS7;
                    aesCrypto.KeySize = 256;
                    aesCrypto.Key = keyBytes;
                    using (MemoryStream msEncrypt = new MemoryStream())
                    {
                        using (ICryptoTransform encryptor = aesCrypto.CreateEncryptor())
                        {
                            using (CryptoStream csEncrypt = new CryptoStream(msEncrypt, encryptor, CryptoStreamMode.Write))
                            {
                                byte[] dataBytes = Encoding.UTF8.GetBytes(data);
                                csEncrypt.Write(dataBytes, 0, dataBytes.Length);
                            }
                        }
                        byte[] encrytedBytes = msEncrypt.ToArray();
                        string encrytedData = Convert.ToBase64String(encrytedBytes);
                        return encrytedData;
                    }
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error: " + ex.Message);
                return null;
            }


        }
        static string DecryptWithKey(string encryptedData, byte[] appKey)
        {
            try
            {
                byte[] dataToDecrypt = Convert.FromBase64String(encryptedData);
                using (AesManaged tdes = new AesManaged())
                {
                    tdes.KeySize = 256;
                    tdes.BlockSize = 128;
                    tdes.Key = appKey;
                    tdes.Mode = CipherMode.ECB;
                    tdes.Padding = PaddingMode.PKCS7;

                    ICryptoTransform decryptor = tdes.CreateDecryptor();
                    byte[] decryptedBytes = decryptor.TransformFinalBlock(dataToDecrypt, 0, dataToDecrypt.Length);

                    string decryptedData = Encoding.UTF8.GetString(decryptedBytes);
                    return decryptedData;
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

       

       
           #endregion





        static string initVector = "RkhLdZAadCfuAfcgTsGm+g==";

        public static string New_EncryptByPublicKey(string data, string base64PublicKey)
        {
            try
            {
                byte[] publicKeyBytes = Convert.FromBase64String(base64PublicKey);
                //X509CertificateStructure certificateStructure = X509CertificateStructure.GetInstance(publicKeyBytes);
                AsymmetricKeyParameter publicKey = PublicKeyFactory.CreateKey(publicKeyBytes);

                var engine = new OaepEncoding(new RsaEngine(), new Sha256Digest());

                engine.Init(true, publicKey);
                return Convert.ToBase64String(engine.ProcessBlock(Encoding.UTF8.GetBytes(data), 0, data.Length));
            }
            catch (Exception ex)
            {
                return "Error " + ex.Message.ToString();
            }
        }

        public static string New_DecryptBySymmetricKey(string encryptedSek, string appkey)
        {
            try
            {
                RijndaelManaged aes = new RijndaelManaged();
                aes.KeySize = 256;
                aes.BlockSize = 128;
                aes.Padding = PaddingMode.PKCS7;
                aes.Mode = CipherMode.CBC;
                using (RijndaelManaged aesAlg = new RijndaelManaged())
                {
                    byte[] ivbytes = Convert.FromBase64String(initVector);
                    byte[] appkeybytes = Convert.FromBase64String(appkey);

                    aesAlg.Key = appkeybytes;
                    aesAlg.IV = ivbytes;
                    aesAlg.Padding = PaddingMode.PKCS7;
                    aesAlg.Mode = CipherMode.CBC;

                    ICryptoTransform decryptor = aesAlg.CreateDecryptor(aesAlg.Key, aesAlg.IV);
                    byte[] dataToDecrypt = Convert.FromBase64String(encryptedSek);
                    using (MemoryStream msDecrypt = new MemoryStream(dataToDecrypt))
                    {
                        using (CryptoStream csDecrypt = new CryptoStream(msDecrypt, decryptor, CryptoStreamMode.Read))
                        {
                            using (StreamReader srDecrypt = new StreamReader(csDecrypt))
                            {
                                return srDecrypt.ReadToEnd();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                return "Error " + ex.Message.ToString();
            }
        }

        public static string New_EncryptBySymmetricKey(string data, string sek)
        {
            try
            {
                using (RijndaelManaged aesAlg = new RijndaelManaged())
                {
                    byte[] sekbytes = Convert.FromBase64String(sek);
                    byte[] ivbytes = Convert.FromBase64String(initVector);
                    aesAlg.Key = sekbytes;
                    aesAlg.IV = ivbytes;
                    aesAlg.Padding = PaddingMode.PKCS7;
                    aesAlg.Mode = CipherMode.CBC;

                    ICryptoTransform encryptor = aesAlg.CreateEncryptor(aesAlg.Key, aesAlg.IV);
                    //byte[] dataBytes = Convert.ToBase64String(data);

                    byte[] dataBytes = Encoding.UTF8.GetBytes(data);
                    using (MemoryStream msEncrypt = new MemoryStream())
                    {
                        using (CryptoStream csEncrypt = new CryptoStream(msEncrypt, encryptor, CryptoStreamMode.Write))
                        {
                            csEncrypt.Write(dataBytes, 0, dataBytes.Length);
                            csEncrypt.FlushFinalBlock();
                        }

                        // Convert encrypted data to Base64-encoded string
                        return Convert.ToBase64String(msEncrypt.ToArray());
                    }
                }
            }
            catch (Exception ex)
            {
                return "Error " + ex.Message.ToString();
            }
        }

        protected async void btngen_Click(object sender, EventArgs e)
        {
            try
            {
                string path = @"E:\Signpdf\PN2023138009.pdf";
                string hash = await generateHashKeyBlockChian(path, "PN2023138009");
                var jsn = JsonConvert.DeserializeObject<JsonResp>(hash);
                lblresp.Text =  jsn.validlist[0].txnrefno;
            }
            catch (Exception ex)
            {
                lblresp.Text = ex.Message.ToString();
               
            }
          
        }
    }
}