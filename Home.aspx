<%@ Page Title="Goldleaf | College Event Idea Voting"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Home.aspx.cs"
    Inherits="Collage_Event_management_system.Home" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Goldleaf | College Event Idea Voting

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="HeadContent"
    runat="server">

    <style>

        .hero {
            padding: 70px 0 40px;
        }

        .hero-grid {
            display: grid;
            grid-template-columns: 1.15fr 0.85fr;
            gap: 28px;
            align-items: center;
        }

        .hero-card,
        .panel,
        .card,
        .table-card,
        .form-card {
            background: white;
            border: 1px solid rgba(200,169,81,0.16);
            border-radius: var(--radius-xl);
            box-shadow: var(--shadow);
        }

        .hero-card {
            padding: 46px;
            position: relative;
            overflow: hidden;
        }

        .hero-card::after {
            content: '';
            position: absolute;
            inset: auto -30px -30px auto;
            width: 180px;
            height: 180px;
            background: radial-gradient(
                circle,
                rgba(200,169,81,0.22) 0%,
                rgba(200,169,81,0) 70%
            );
            pointer-events: none;
        }

        .eyebrow {
            display: inline-block;
            padding: 8px 12px;
            border-radius: 999px;
            background: var(--bg-soft);
            color: var(--accent);
            font-size: 0.82rem;
            font-weight: 700;
            letter-spacing: 0.04em;
            text-transform: uppercase;
        }

        .hero h1 {
            font-size: clamp(2rem, 3.8vw, 3.4rem);
            line-height: 1.08;
            margin: 18px 0 14px;
            font-weight: 700;
        }

        .hero p {
            color: var(--text-muted);
            font-size: 1.02rem;
        }

        .hero-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 24px;
        }

        .hero-side {
            background: linear-gradient(
                135deg,
                var(--bg-soft),
                white
            );
            border: 1px solid rgba(200,169,81,0.2);
            border-radius: var(--radius-xl);
            padding: 24px;
            min-height: 420px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .hero-stack {
            display: grid;
            gap: 14px;
        }

        .stat-pill {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: white;
            border-radius: 16px;
            padding: 14px 16px;
            border: 1px solid var(--border);
        }

        .stat-pill strong {
            font-size: 1.2rem;
        }

        .badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 10px;
            border-radius: 999px;
            border: 1px solid var(--border);
            color: var(--accent);
            font-size: 0.84rem;
            font-weight: 600;
            background: var(--bg-soft);
        }

        .section {
            padding: 28px 0 18px;
        }

        .section-title {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 18px;
        }

        .section-title h2 {
            margin: 0;
            font-size: 1.25rem;
        }

        .muted {
            color: var(--text-muted);
        }

        .grid-3 {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
        }

        .card {
            padding: 20px;
        }

        .event-card:hover,
        .tile:hover,
        .list-item:hover {
            transform: translateY(-3px);
            transition: transform 180ms ease;
        }

        .event-image {
            height: 170px;
            border-radius: 16px;
            background: linear-gradient(
                135deg,
                var(--accent-soft),
                #f8efe1
            );
            margin-bottom: 16px;
            position: relative;
            overflow: hidden;
        }

        .event-image::before,
        .event-image::after {
            content: '';
            position: absolute;
            border-radius: 50%;
            background: rgba(255,255,255,0.45);
        }

        .event-image::before {
            width: 120px;
            height: 120px;
            right: -20px;
            top: -20px;
        }

        .event-image::after {
            width: 160px;
            height: 160px;
            left: -20px;
            bottom: -30px;
        }

        .event-head {
            display: flex;
            justify-content: space-between;
            gap: 10px;
            margin-bottom: 8px;
        }

        .event-head h3 {
            margin: 0;
            font-size: 1.05rem;
        }

        .meta {
            color: var(--text-muted);
            font-size: 0.92rem;
        }

        .tag-row {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin: 12px 0;
        }

        .tag {
            border-radius: 999px;
            background: var(--bg-soft);
            color: var(--text-muted);
            padding: 6px 10px;
            font-size: 0.82rem;
        }

        .stats-grid {
            display: grid;
            grid-template-columns:
                repeat(4, minmax(0, 1fr));
            gap: 16px;
        }

        .stat-card {
            padding: 20px;
        }

        .stat-card .value {
            font-size: 1.55rem;
            font-weight: 700;
            margin-top: 8px;
        }

        .steps {
            display: grid;
            grid-template-columns:
                repeat(3, minmax(0, 1fr));
            gap: 18px;
        }

        .step {
            background: white;
            border: 1px solid var(--border);
            border-radius: 18px;
            padding: 22px;
        }

        .step .num {
            width: 40px;
            height: 40px;
            border-radius: 12px;
            background: linear-gradient(
                135deg,
                var(--accent),
                #f2d68a
            );
            color: white;
            display: grid;
            place-items: center;
            font-weight: 700;
            margin-bottom: 12px;
        }

        .list-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 16px 0;
            border-bottom: 1px solid var(--border);
        }

        .list-item:last-child {
            border-bottom: none;
        }

        .comment-head {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
        }

        @media (max-width: 900px) {

            .hero-grid {
                grid-template-columns: 1fr;
            }

            .grid-3 {
                grid-template-columns: 1fr;
            }

            .stats-grid {
                grid-template-columns:
                    repeat(2, minmax(0, 1fr));
            }

            .steps {
                grid-template-columns: 1fr;
            }

        }

        @media (max-width: 600px) {

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .hero-card {
                padding: 28px;
            }

            .hero-side {
                min-height: auto;
            }

        }

    </style>

</asp:Content>


<asp:Content ID="Content3"
    ContentPlaceHolderID="MainContent"
    runat="server">


    <!-- =========================================
         HERO SECTION
    ========================================== -->

    <section class="hero">

        <div class="container hero-grid">

            <div class="hero-card">

                <span class="eyebrow">
                    Premium campus voting platform
                </span>

                <h1>
                    Shape the next unforgettable campus event.
                </h1>

                <p>
                    Present, vote, and elevate student-led ideas
                    through a refined experience designed for
                    modern universities.
                </p>

                <div class="hero-actions">

                    <asp:HyperLink
                        ID="lnkExploreIdeas"
                        runat="server"
                        NavigateUrl="~/Browse.aspx"
                        CssClass="btn btn-primary">

                        Explore Event Ideas

                    </asp:HyperLink>


                    <asp:HyperLink
                        ID="lnkDashboard"
                        runat="server"
                        NavigateUrl="~/Dashboard.aspx"
                        CssClass="btn btn-secondary">

                        View Demo Dashboard

                    </asp:HyperLink>

                </div>

            </div>


            <div class="hero-side">

                <div class="hero-stack">

                    <div class="stat-pill">

                        <span>
                            Student submissions
                        </span>

                        <strong>
                            1,240
                        </strong>

                    </div>


                    <div class="stat-pill">

                        <span>
                            Live voting this month
                        </span>

                        <strong>
                            84%
                        </strong>

                    </div>


                    <div class="stat-pill">

                        <span>
                            Approved by faculty
                        </span>

                        <strong>
                            216
                        </strong>

                    </div>

                </div>


                <div class="badge">

                    ✨ Curated for premium campus experiences

                </div>

            </div>

        </div>

    </section>


    <!-- =========================================
         FEATURED EVENT IDEAS
    ========================================== -->

    <section class="section" id="ideas">

        <div class="container">

            <div class="section-title">

                <h2>
                    Featured Event Ideas
                </h2>


                <asp:HyperLink
                    ID="lnkViewAllIdeas"
                    runat="server"
                    NavigateUrl="~/Browse.aspx"
                    CssClass="muted">

                    View all

                </asp:HyperLink>

            </div>


            <div class="grid-3">


                <!-- EVENT 1 -->

                <article class="card event-card">

                    <div class="event-image"></div>

                    <div class="event-head">

                        <h3>
                            Rooftop Lantern Gala
                        </h3>

                        <span class="badge">
                            Trending
                        </span>

                    </div>

                    <p class="meta">

                        An elegant evening of student
                        showcases, live jazz, and rooftop
                        storytelling.

                    </p>

                    <div class="tag-row">

                        <span class="tag">
                            Culture
                        </span>

                        <span class="tag">
                            Community
                        </span>

                    </div>


                    <div class="list-item">

                        <span>
                            1,284 votes
                        </span>


                        <asp:HyperLink
                            ID="lnkDetails1"
                            runat="server"
                            NavigateUrl="~/Details.aspx"
                            CssClass="btn btn-secondary">

                            View Details

                        </asp:HyperLink>

                    </div>

                </article>


                <!-- EVENT 2 -->

                <article class="card event-card">

                    <div class="event-image"></div>

                    <div class="event-head">

                        <h3>
                            Innovation Sprint Lab
                        </h3>

                        <span class="badge">
                            Popular
                        </span>

                    </div>

                    <p class="meta">

                        A design-forward incubator featuring
                        startup mentors and rapid prototyping.

                    </p>

                    <div class="tag-row">

                        <span class="tag">
                            Innovation
                        </span>

                        <span class="tag">
                            Workshop
                        </span>

                    </div>


                    <div class="list-item">

                        <span>
                            1,112 votes
                        </span>


                        <asp:HyperLink
                            ID="lnkDetails2"
                            runat="server"
                            NavigateUrl="~/Details.aspx"
                            CssClass="btn btn-secondary">

                            View Details

                        </asp:HyperLink>

                    </div>

                </article>


                <!-- EVENT 3 -->

                <article class="card event-card">

                    <div class="event-image"></div>

                    <div class="event-head">

                        <h3>
                            Midnight Study Lounge
                        </h3>

                        <span class="badge">
                            New
                        </span>

                    </div>

                    <p class="meta">

                        A calm, premium campus experience
                        with wellness, coffee, and creative
                        sessions.

                    </p>

                    <div class="tag-row">

                        <span class="tag">
                            Wellness
                        </span>

                        <span class="tag">
                            Campus
                        </span>

                    </div>


                    <div class="list-item">

                        <span>
                            892 votes
                        </span>


                        <asp:HyperLink
                            ID="lnkDetails3"
                            runat="server"
                            NavigateUrl="~/Details.aspx"
                            CssClass="btn btn-secondary">

                            View Details

                        </asp:HyperLink>

                    </div>

                </article>


            </div>

        </div>

    </section>


    <!-- =========================================
         EVENT CATEGORIES
    ========================================== -->

    <section class="section" id="categories">

        <div class="container">

            <div class="section-title">

                <h2>
                    Event Categories
                </h2>


                <asp:HyperLink
                    ID="lnkExploreCategories"
                    runat="server"
                    NavigateUrl="~/Categories.aspx"
                    CssClass="muted">

                    Explore all

                </asp:HyperLink>

            </div>


            <div class="grid-3">


                <article class="card">

                    <h3>
                        Academic
                    </h3>

                    <p class="meta">

                        Seminars, workshops, and executive
                        speaker sessions.

                    </p>

                </article>


                <article class="card">

                    <h3>
                        Culture
                    </h3>

                    <p class="meta">

                        Performances, exhibitions, and
                        student-led showcases.

                    </p>

                </article>


                <article class="card">

                    <h3>
                        Wellness
                    </h3>

                    <p class="meta">

                        Recharging experiences that support
                        balance and creativity.

                    </p>

                </article>


            </div>

        </div>

    </section>


    <!-- =========================================
         HOW IT WORKS
    ========================================== -->

    <section class="section" id="how">

        <div class="container">

            <div class="section-title">

                <h2>
                    How it works
                </h2>

            </div>


            <div class="steps">


                <div class="step">

                    <div class="num">
                        1
                    </div>

                    <h3>
                        Submit an idea
                    </h3>

                    <p class="meta">

                        Share a concept with a striking title,
                        rich context, and creative direction.

                    </p>

                </div>


                <div class="step">

                    <div class="num">
                        2
                    </div>

                    <h3>
                        Collect votes
                    </h3>

                    <p class="meta">

                        Students engage with your proposal
                        through a polished voting experience.

                    </p>

                </div>


                <div class="step">

                    <div class="num">
                        3
                    </div>

                    <h3>
                        Launch the winner
                    </h3>

                    <p class="meta">

                        The top-rated ideas gain visibility,
                        approval, and a clear path to delivery.

                    </p>

                </div>


            </div>

        </div>

    </section>


    <!-- =========================================
         STATISTICS
    ========================================== -->

    <section class="section">

        <div class="container stats-grid">


            <div class="card stat-card">

                <span class="badge">
                    Live
                </span>

                <div class="value">
                    94%
                </div>

                <div class="meta">
                    Voting participation
                </div>

            </div>


            <div class="card stat-card">

                <span class="badge">
                    Faculty
                </span>

                <div class="value">
                    24h
                </div>

                <div class="meta">
                    Average review cycle
                </div>

            </div>


            <div class="card stat-card">

                <span class="badge">
                    Ideas
                </span>

                <div class="value">
                    312
                </div>

                <div class="meta">
                    Approved this term
                </div>

            </div>


            <div class="card stat-card">

                <span class="badge">
                    Students
                </span>

                <div class="value">
                    8.2k
                </div>

                <div class="meta">
                    Engaged users
                </div>

            </div>


        </div>

    </section>


    <!-- =========================================
         STUDENT REVIEWS
    ========================================== -->

    <section class="section">

        <div class="container">

            <div class="section-title">

                <h2>
                    What students say
                </h2>

            </div>


            <div class="grid-3">


                <article class="card">

                    <p>

                        “The experience feels elevated and
                        effortless. It makes the whole process
                        feel intentional.”

                    </p>

                    <div class="comment-head">

                        <strong>
                            Mina, Design Lead
                        </strong>

                        <span class="badge">
                            ★★★★★
                        </span>

                    </div>

                </article>


                <article class="card">

                    <p>

                        “Voting feels premium, clear, and
                        motivating. I love the polished
                        dashboard.”

                    </p>

                    <div class="comment-head">

                        <strong>
                            Daniel, Student Senator
                        </strong>

                        <span class="badge">
                            ★★★★★
                        </span>

                    </div>

                </article>


                <article class="card">

                    <p>

                        “The UI is beautifully simple and gives
                        every event idea room to shine.”

                    </p>

                    <div class="comment-head">

                        <strong>
                            Jules, Campus Ambassador
                        </strong>

                        <span class="badge">
                            ★★★★★
                        </span>

                    </div>

                </article>


            </div>

        </div>

    </section>


</asp:Content>