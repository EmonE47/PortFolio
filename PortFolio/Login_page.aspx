<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login_page.aspx.cs" Inherits="PortFolio.Login_page" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login | Portfolio Admin</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
       <link rel="stylesheet" href="Content/LoginStyle.css">
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="login-card">
                <div class="logo">
                    <div class="logo-icon">
                        <i class="fas fa-lock"></i>
                    </div>
                    <h1>Portfolio Admin</h1>
                    <p>Access your management dashboard</p>
                </div>
                <div class="input-group">
                    <label><i class="fas fa-user"></i>Username</label>
                    <asp:TextBox ID="txtUsername" runat="server" placeholder="Enter your username"></asp:TextBox>
                </div>
                <div class="input-group">
                    <label><i class="fas fa-key"></i>Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
                </div>
                <div class="remember-me">
                    <asp:CheckBox ID="cbRememberMe" runat="server" />
                    <label for="cbRememberMe">Remember me</label>
                </div>
                <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn-login" OnClick="btnLogin_Click" />
                
                <!-- Error message label that was missing -->
                <asp:Label ID="lblErrorMessage" runat="server" CssClass="error-message" Visible="false"></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>