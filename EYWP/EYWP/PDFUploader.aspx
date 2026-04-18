<%@ Page Title="Upload Essay" Language="C#" AutoEventWireup="true" CodeBehind="PDFUploader.aspx.cs" Inherits="EYWP.PDFUploader" %>

<!DOCTYPE html>
<html>
<head>
    <title>Upload Essay</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light">
    <div class="container mt-5" style="max-width:500px">
        <div class="card shadow-sm p-4">
            <h4 class="mb-4">Upload your essay</h4>
            <form id="form1" runat="server">
                <div class="mb-3">
                    <asp:FileUpload ID="fileUpload" runat="server" CssClass="form-control" />
                    <small class="text-muted">PDF files only, max 10MB</small>
                </div>
                <asp:Button ID="btnUpload" runat="server" Text="Upload" CssClass="btn btn-primary w-100" OnClick="btnUpload_Click" />
                <asp:Label ID="lblStatus" runat="server" EnableViewState="false" CssClass="d-block mt-3"></asp:Label>
            </form>
        </div>
    </div>
</body>
</html>