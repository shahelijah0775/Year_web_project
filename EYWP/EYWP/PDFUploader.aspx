<%@ Page Title="Upload Essay" Language="C#" AutoEventWireup="true" CodeBehind="PDFUploader.aspx.cs" Inherits="EYWP.PDFUploader" MasterPageFile="~/Site.Master"%>

<asp:Content ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .upload-page {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-height: 70vh;
            text-align: center;
        }

        .upload-title {
            font-family: 'Playfair Display', serif;
            font-size: 2.8rem;
            color: var(--crimson);
            margin-bottom: 12px;
        }

        .upload-subtitle {
            font-family: 'EB Garamond', serif;
            font-size: 1.1rem;
            color: var(--text);
            opacity: 0.7;
            margin-bottom: 48px;
        }

        .upload-box {
            background: white;
            border: 1px solid var(--light);
            padding: 48px 64px;
            width: 100%;
            max-width: 560px;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 24px;
        }

        .file-drop-area {
            width: 100%;
            border: 2px dashed var(--light);
            padding: 32px;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 12px;
            cursor: pointer;
            transition: border-color 0.2s;
        }

        .file-drop-area:hover {
            border-color: var(--crimson);
        }

        .file-icon {
            font-size: 2.5rem;
            color: var(--crimson);
            opacity: 0.6;
        }

        .file-drop-label {
            font-family: 'EB Garamond', serif;
            font-size: 1rem;
            color: var(--text);
            opacity: 0.6;
        }

        .file-upload-control {
            width: 100%;
        }

        .btn-upload {
            background: var(--crimson);
            color: #F5F0E8;
            border: none;
            padding: 14px 48px;
            font-family: 'EB Garamond', serif;
            font-size: 1.1rem;
            cursor: pointer;
            letter-spacing: 0.08em;
            width: 100%;
            transition: background 0.2s;
        }

        .btn-upload:hover { background: #6B1414; }

        .upload-hint {
            font-family: 'EB Garamond', serif;
            font-size: 0.9rem;
            color: var(--text);
            opacity: 0.5;
        }

        .status-msg {
            margin-top: 16px;
            font-family: 'EB Garamond', serif;
            font-size: 1rem;
        }
    </style>
</asp:Content>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <div class="upload-page">
        <div class="upload-title">Upload your essay</div>
        <div class="upload-subtitle">Submit a handwritten or printed PDF for AI analysis</div>

        <div class="upload-box">
            <div class="file-drop-area">
                <div class="file-icon"></div>
                <div class="file-drop-label">Select your PDF file</div>
                <asp:FileUpload ID="fileUpload" runat="server" CssClass="file-upload-control" />
            </div>

            <asp:Button ID="btnUpload" runat="server" Text="Upload & Analyse"
                CssClass="btn-upload" OnClick="btnUpload_Click" />

            <div class="upload-hint">PDF only · max 10MB</div>
        </div>

        <asp:Label ID="lblStatus" runat="server" EnableViewState="false" CssClass="status-msg" />
    </div>
</asp:Content>