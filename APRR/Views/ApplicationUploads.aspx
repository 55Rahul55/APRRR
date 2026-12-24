<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ApplicationUploads.aspx.cs" Inherits="APRR.Views.ApplicationUploads" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title> Uploads</title>
     <script type="text/javascript">
        function FileDetails() {            
            //TO get the File
            var file = document.getElementById("uploadFiles");
            var fsize = 0;

            if (file.files.length > 0) {

                for (var i = 0; i < file.files.length; i++) {
                    fsize = file.files.item(i).size;
                }

                if (fsize > 2147483648) {
                    alert("file size should not be more than 2GB");
                    file.value = '';
                    return false;
                }

            }
            else {
                alert('Please select a file');
                return false;
            }

        }
    </script>
</head>
<body>
   <form id="form1" runat="server">
        <div style="text-align:center;">
            <p style="font-family:Verdana; font-size:19px;"> <b> Single and Multiple Files Upload Upto 2 GB</b></p>
            <br />
            <b>Upload Files :</b> &nbsp;&nbsp; <asp:FileUpload runat="server" ID="uploadFiles" AllowMultiple="true" />
            <br />
            <br />
            <asp:Button runat="server" ID="btnUpload" Text="Upload" OnClick="btnUpload_Click"  OnClientClick="javascript:return FileDetails();" />
            <br />
            <asp:Label runat="server" ID="lblNoofFiles"></asp:Label> <br />
            <br />
            <asp:label runat="server" ID="lblFilesUploaded"></asp:label>
        </div>
    </form>
</body>
</html>
