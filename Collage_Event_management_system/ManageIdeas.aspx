<%@ Page Title="Manage Event Ideas"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="ManageIdeas.aspx.cs"
    Inherits="Collage_Event_management_system.ManageIdeas" %>


<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Manage Event Ideas

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="HeadContent"
    runat="server">

    <style>

        .admin-search {
            max-width: 240px;
            margin-bottom: 18px;
        }

        .admin-table {
            width: 100%;
            border-collapse: collapse;
        }

        .admin-table th,
        .admin-table td {
            padding: 14px;
            text-align: left;
            border-bottom: 1px solid var(--border);
        }

        .admin-table th {
            font-weight: 700;
            color: var(--text);
            background: var(--bg-soft);
        }

        .admin-table tr:last-child td {
            border-bottom: none;
        }

        .status {
            display: inline-flex;
            align-items: center;
            padding: 6px 10px;
            border-radius: 999px;
            font-size: 0.82rem;
            font-weight: 600;
        }

        .status.approved {
            color: #287a45;
            background: #edf8f0;
        }

        .status.pending {
            color: #9a7515;
            background: #fff8df;
        }

        .status.rejected {
            color: #a33a3a;
            background: #fff0f0;
        }

        .action-link {
            color: var(--accent);
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
        }

        .action-link:hover {
            text-decoration: underline;
        }

    </style>

</asp:Content>


<asp:Content ID="Content3"
    ContentPlaceHolderID="MainContent"
    runat="server">


    <main class="section">

        <div class="container">


            <!-- PAGE HEADER -->

            <div class="section-title">

                <h2>
                    Manage Event Ideas
                </h2>

                <span class="badge">
                    Moderation control
                </span>

            </div>


            <!-- TABLE CARD -->

            <div class="table-card">


                <!-- SEARCH -->

                <asp:TextBox
                    ID="txtSearch"
                    runat="server"
                    CssClass="admin-search"
                    placeholder="Search ideas"
                    AutoPostBack="true"
                    OnTextChanged="txtSearch_TextChanged">
                </asp:TextBox>


                <!-- EVENT IDEAS TABLE -->

                <asp:GridView
                    ID="gvEventIdeas"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="admin-table"
                    GridLines="None" OnRowCommand="gvEventIdeas_RowCommand">

                    <Columns>


                        <!-- IDEA -->

                        <asp:BoundField
                            DataField="Idea"
                            HeaderText="Idea" />


                        <!-- CATEGORY -->

                        <asp:BoundField
                            DataField="Category"
                            HeaderText="Category" />


                        <!-- STATUS -->

                        <asp:TemplateField
                            HeaderText="Status">

                            <ItemTemplate>

                                <span
                                    class='<%# GetStatusClass(Eval("Status").ToString()) %>'>

                                    <%# Eval("Status") %>

                                </span>

                            </ItemTemplate>

                        </asp:TemplateField>


                        <!-- ACTIONS -->

                        <asp:TemplateField
                            HeaderText="Actions">

                            <ItemTemplate>

                                <asp:LinkButton
                                    ID="btnApprove"
                                    runat="server"
                                    CssClass="action-link"
                                    CommandName="ApproveIdea"
                                    CommandArgument='<%# Eval("IdeaId") %>'>

                                    Approve

                                </asp:LinkButton>


                                &nbsp;•&nbsp;

                                <asp:LinkButton
                                    ID="btnReject"
                                    runat="server"
                                    CssClass="action-link"
                                    CommandName="RejectIdea"
                                    CommandArgument='<%# Eval("IdeaId") %>'>

                                    Reject

                                </asp:LinkButton>

                                &nbsp;•&nbsp;

                                <asp:LinkButton
                                    ID="btnDelete"
                                    runat="server"
                                    CssClass="action-link"
                                    CommandName="DeleteIdea"
                                    CommandArgument='<%# Eval("IdeaId") %>'
                                    OnClientClick="return confirm('Are you sure you want to delete this idea?');">

                                    Delete

                                </asp:LinkButton>

                            </ItemTemplate>

                        </asp:TemplateField>


                    </Columns>

                </asp:GridView>


                <!-- MESSAGE -->

                <asp:Label
                    ID="lblMessage"
                    runat="server"
                    CssClass="meta">
                </asp:Label>


            </div>

        </div>

    </main>


</asp:Content>