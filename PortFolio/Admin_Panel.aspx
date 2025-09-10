<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admin_Panel.aspx.cs" Inherits="PortFolio.Admin_Panel" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel - Portfolio Management</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
         <link rel="stylesheet" href="Content/Admin_style.css">
</head>
<body>
    <form id="form1" runat="server">
        <!-- Header -->
        <div class="header">
            <div class="container">
                <div class="header-content">
                    <h1><i class="fas fa-cogs"></i> Portfolio Admin</h1>
                    <button type="button" class="mobile-menu-btn" id="mobileMenuBtn">
                        <i class="fas fa-bars"></i>
                    </button>
                    <ul class="nav-menu" id="navMenu">
                        <li><a href="Default.aspx"><i class="fas fa-eye"></i> View Portfolio</a></li>
                        <li><a href="#" onclick="showTab('projects'); return false;"><i class="fas fa-project-diagram"></i> Projects</a></li>
                        <li><a href="#" onclick="showTab('messages'); return false;"><i class="fas fa-envelope"></i> Messages</a></li>
                    </ul>
                </div>
            </div>
        </div>

        <div class="container">
            <!-- Tabs -->
            <div class="tabs">
                <div class="tab active" onclick="showTab('projects')"><i class="fas fa-project-diagram"></i> Projects</div>
                <div class="tab" onclick="showTab('messages')"><i class="fas fa-envelope"></i> Messages</div>
            </div>

            <!-- Projects Tab -->
            <div id="projectsTab" class="tab-content active">
                <div class="card">
                    <div class="card-header">
                        <h3><i class="fas fa-plus-circle"></i> Add New Project</h3>
                    </div>
                    <div class="card-body">
                        <div class="form-row">
                            <div class="form-col">
                                <div class="form-group">
                                    <label for="txtProjectName"><i class="fas fa-heading"></i> Project Name</label>
                                    <asp:TextBox ID="txtProjectName" runat="server" CssClass="form-control" placeholder="Enter project name"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvProjectName" runat="server" ControlToValidate="txtProjectName" 
                                        ErrorMessage="Project name is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                                </div>
                            </div>
                            <div class="form-col">
                                <div class="form-group">
                                    <label for="txtGithubLink"><i class="fab fa-github"></i> GitHub Link</label>
                                    <asp:TextBox ID="txtGithubLink" runat="server" CssClass="form-control" placeholder="https://github.com/username/project"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="form-row">
                            <div class="form-col full-width">
                                <div class="form-group">
                                    <label for="txtDescription"><i class="fas fa-align-left"></i> Description</label>
                                    <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Describe your project"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvDescription" runat="server" ControlToValidate="txtDescription" 
                                        ErrorMessage="Description is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                                </div>
                            </div>
                        </div>
                        <div class="form-row">
                            <div class="form-col">
                                <div class="form-group">
                                    <label for="txtImageUrl"><i class="fas fa-image"></i> Image URL</label>
                                    <asp:TextBox ID="txtImageUrl" runat="server" CssClass="form-control" placeholder="https://example.com/image.jpg"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-col">
                                <div class="form-group">
                                    <label for="txtDateCreated"><i class="fas fa-calendar-alt"></i> Date Created</label>
                                    <asp:TextBox ID="txtDateCreated" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <asp:Button ID="btnAddProject" runat="server" Text="Add Project" CssClass="btn btn-block" OnClick="btnAddProject_Click" />
                        <asp:Label ID="lblProjectMessage" runat="server" CssClass="validation-error" Visible="false"></asp:Label>
                    </div>
                </div>

                <div class="card">
                    <div class="card-header">
                        <h3><i class="fas fa-list"></i> Existing Projects</h3>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <asp:GridView ID="gvProjects" runat="server" CssClass="table" AutoGenerateColumns="False" 
                                OnRowDeleting="gvProjects_RowDeleting" DataKeyNames="project_id">
                                <Columns>
                                    <asp:BoundField DataField="project_name" HeaderText="Project Name" />
                                    <asp:BoundField DataField="description" HeaderText="Description" />
                                    <asp:BoundField DataField="date_created" HeaderText="Date Created" DataFormatString="{0:yyyy-MM-dd}" />
                                    <asp:TemplateField HeaderText="Actions">
                                        <ItemTemplate>
                                            <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn btn-danger btn-sm" 
                                                CommandName="Delete" OnClientClick="return confirm('Are you sure you want to delete this project?');" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataTemplate>
                                    <div class="empty-state">
                                        <i class="fas fa-inbox"></i>
                                        <p>No projects found. Add some projects to see them listed here.</p>
                                    </div>
                                </EmptyDataTemplate>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Messages Tab -->
            <div id="messagesTab" class="tab-content">
                <div class="card">
                    <div class="card-header">
                        <h3><i class="fas fa-envelope"></i> User Messages</h3>
                    </div>
                    <div class="card-body" id="messagesContainer">
                        <asp:Repeater ID="rptMessages" runat="server" OnItemCommand="rptMessages_ItemCommand">
                            <ItemTemplate>
                                <div class="message" id="message-<%# Eval("Id") %>">
                                    <div class="message-header">
                                        <span class="message-name"><%# Eval("Name") %></span>
                                        <span class="message-date"><%# Eval("CreatedAt", "{0:yyyy-MM-dd HH:mm}") %></span>
                                    </div>
                                    <div class="message-subject"><%# Eval("Subject") %></div>
                                    <div class="message-content"><%# Eval("Message") %></div>
                                    <div style="margin-top: 10px; display: flex; justify-content: space-between; align-items: center;">
                                        <span class="message-email"><i class="fas fa-envelope"></i> <%# Eval("Email") %></span>
                                        <asp:Button ID="btnDeleteMessage" runat="server" Text="Delete" CssClass="btn btn-danger btn-sm" 
                                            CommandArgument='<%# Eval("Id") %>' CommandName="DeleteMessage" 
                                            OnClientClick="startDeleteAnimation(this); return true;" />
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                        <asp:Label ID="lblNoMessages" runat="server" CssClass="empty-state" Text="No messages found." Visible="false"></asp:Label>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script>
        function showTab(tabName) {
            // Hide all tab contents
            document.getElementById('projectsTab').style.display = 'none';
            document.getElementById('messagesTab').style.display = 'none';

            // Remove active class from all tabs
            var tabs = document.getElementsByClassName('tab');
            for (var i = 0; i < tabs.length; i++) {
                tabs[i].classList.remove('active');
            }

            // Show the selected tab and set it as active
            document.getElementById(tabName + 'Tab').style.display = 'block';
            var tabElements = document.querySelectorAll('.tab');
            tabElements.forEach(function(tab) {
                if (tab.textContent.includes(tabName.charAt(0).toUpperCase() + tabName.slice(1))) {
                    tab.classList.add('active');
                }
            });
            
            // Close mobile menu if open
            document.getElementById('navMenu').classList.remove('active');
        }

        // Set today's date as default for the date field
        window.onload = function() {
            var today = new Date();
            var dd = String(today.getDate()).padStart(2, '0');
            var mm = String(today.getMonth() + 1).padStart(2, '0');
            var yyyy = today.getFullYear();

            today = yyyy + '-' + mm + '-' + dd;
            document.getElementById('<%= txtDateCreated.ClientID %>').value = today;

            // Mobile menu toggle
            document.getElementById('mobileMenuBtn').addEventListener('click', function () {
                document.getElementById('navMenu').classList.toggle('active');
            });
        };

        // Function to animate message deletion
        function startDeleteAnimation(button) {
            if (confirm('Are you sure you want to delete this message?')) {
                var messageDiv = button.closest('.message');
                messageDiv.classList.add('deleting');

                // Remove the element after animation completes
                setTimeout(function () {
                    messageDiv.style.display = 'none';
                }, 300);

                return true;
            }
            return false;
        }

        // Close mobile menu when clicking outside
        document.addEventListener('click', function (event) {
            var navMenu = document.getElementById('navMenu');
            var mobileMenuBtn = document.getElementById('mobileMenuBtn');

            if (!navMenu.contains(event.target) && !mobileMenuBtn.contains(event.target) && navMenu.classList.contains('active')) {
                navMenu.classList.remove('active');
            }
        });
    </script>
</body>
</html>