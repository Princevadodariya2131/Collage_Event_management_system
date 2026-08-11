<%@ Page Title="Notifications"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Notifications.aspx.cs"
    Inherits="Collage_Event_management_system.Notifications" %>


<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Notifications

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="HeadContent"
    runat="server">

</asp:Content>


<asp:Content ID="Content3"
    ContentPlaceHolderID="MainContent"
    runat="server">


    <main class="section">

        <div class="container">


            <!-- PAGE HEADER -->

            <div class="section-title">

                <h2>
                    Notifications
                </h2>

                <span class="badge">
                    Your updates
                </span>

            </div>


            <!-- NOTIFICATIONS PANEL -->

            <div class="panel">


                <!-- NOTIFICATION 1 -->

                <div class="list-item">

                    <span>
                        Faculty approved your latest proposal
                    </span>

                    <strong>
                        3h ago
                    </strong>

                </div>


                <!-- NOTIFICATION 2 -->

                <div class="list-item">

                    <span>
                        Two new comments on your idea
                    </span>

                    <strong>
                        Today
                    </strong>

                </div>


                <!-- NOTIFICATION 3 -->

                <div class="list-item">

                    <span>
                        Reminder: voting closes this Friday
                    </span>

                    <strong>
                        Tomorrow
                    </strong>

                </div>


            </div>

        </div>

    </main>


</asp:Content>