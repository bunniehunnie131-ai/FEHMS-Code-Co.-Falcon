<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="FEMHS_Code_Co_Falcon.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

            <asp:Label ID="lblMainHeading" runat="server" Text="Welcome Back!"></asp:Label>
                    <br />
            <asp:Label ID="lblSubHeading" runat="server" Text="Login to access your account"></asp:Label>
                     <br />
                           <br />
                    <asp:TextBox ID="txtEmailAddress" runat="server" placeHolder="Email Address"></asp:TextBox>
                             <br />
                             <br />
                                <asp:TextBox ID="txtPassword" runat="server" placeHolder="Password"></asp:TextBox>
                                 <br />
                                <br />
                                 <asp:Button ID="btnLogin" runat="server" Text="Login" />
                                    
                                        <asp:HyperLink ID="hlForgotPassword" runat="server">Forgot Password?</asp:HyperLink>
                                         <br />
                                <br />
                                     <label>or</label>
                                   <br />
                                
                        <asp:Button ID="btnCreateNewAccount" runat="server" Text="Create New Account" />
                <br />
                <br />
              <label>Don't have an account?</label>
                <asp:HyperLink ID="hlRegister" runat="server">Register here</asp:HyperLink>
    
    

    
                  
    
</asp:Content>
