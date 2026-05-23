<%@ Page Title="Eradexo - Coming Soon" Language="C#" MasterPageFile="~/DrugEra.Master" AutoEventWireup="true" CodeBehind="eradexo.aspx.cs" Inherits="DrugEraPharma.eradexo" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        

        .coming-soon h1 {
            font-size: 48px;
            font-weight: bold;
            text-transform: uppercase;
            color:gold;
            margin-bottom: 20px;
            animation: fadeInDown 1s ease-in-out;
        }

        .coming-soon p {
            font-size: 18px;
            max-width: 600px;
            animation: fadeInUp 1.5s ease-in-out;
        }

      
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="coming-soon">
        <h1>Coming Soon</h1>
        <p>We are working hard to bring something amazing. Stay tuned!</p>

      </div>

   
</asp:Content>
