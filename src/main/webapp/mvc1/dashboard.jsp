<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, beans1.GoalBean, beans1.TaskBean" %>
<%
  Integer totalGoals = (Integer) request.getAttribute("totalGoals");
  Integer completedTasks = (Integer) request.getAttribute("completedTasks");
  Integer pendingTasks = (Integer) request.getAttribute("pendingTasks");
  Integer overallProgress = (Integer) request.getAttribute("overallProgress");
  if (totalGoals == null) totalGoals = 0;
  if (completedTasks == null) completedTasks = 0;
  if (pendingTasks == null) pendingTasks = 0;
  if (overallProgress == null) overallProgress = 0;
  ArrayList<GoalBean> goalList = (ArrayList<GoalBean>) request.getAttribute("goalList");
  if (goalList == null) goalList = new ArrayList<>();
  ArrayList<TaskBean> upcomingTasks = (ArrayList<TaskBean>) request.getAttribute("upcomingTasks");
  if (upcomingTasks == null) upcomingTasks = new ArrayList<>();
  String today = (String) request.getAttribute("today");
  if (today == null) today = "";
  String message = (String) request.getAttribute("message");
  int hour = java.time.LocalTime.now().getHour();
  String greeting = (hour < 12) ? "Good morning" : (hour < 18) ? "Good afternoon" : "Good evening";
  int degrees = overallProgress * 36 / 10; // % -> degrees for the circle (100% = 360)
  String progressMsg = "Just getting started.";
  if (overallProgress == 100) progressMsg = "All done. Amazing work!";
  else if (overallProgress >= 50) progressMsg = "You're doing great!";
  else if (overallProgress > 0) progressMsg = "Good progress - keep going!";
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>StudyTrack | Dashboard</title>
<link rel="stylesheet" href="<%= request.getContextPath() %>/style1.css">
</head>
<body class="home-page">
<div class="home-container">

  <aside class="sidebar">
    <h2 class="logo">✦ StudyTrack</h2>
    <p class="tagline">Dream · Plan · Achieve</p>
    <nav>
  <a href="<%= request.getContextPath() %>/index1.html">⌂ Home</a>
  <a class="active" href="<%= request.getContextPath() %>/DashboardServ">◎ Overview</a>
  <a href="<%= request.getContextPath() %>/GoalServ">◎ My Goals</a>
  <a href="<%= request.getContextPath() %>/TaskServ?action=remaining">☑ Tasks</a>
</nav>
<div class="sidebar-message">
  You can be ambitious<br>
  without being cruel<br>
  to yourself.
</div>
<div class="sidebar-heart">♡</div>

  </aside>

  <main class="dashboard">
    <header class="welcome">
      <div>
        <h1><%= greeting %>, Divine! 👋</h1>
        <p>Keep going towards your goals!</p>
      </div>
      <div class="date"><%= today %></div>
    </header>

    <% if (message != null) { %><p class="error"><%= message %></p><% } %>

    <section class="stats-grid">
      <div class="stat-card">
        <p class="stat-label">🏳 Total Goals</p>
        <p class="stat-number"><%= totalGoals %></p>
      </div>
      <div class="stat-card">
        <p class="stat-label">✓ Completed Tasks</p>
        <p class="stat-number"><%= completedTasks %></p>
      </div>
      <div class="stat-card">
        <p class="stat-label">◷ Pending Tasks</p>
        <p class="stat-number"><%= pendingTasks %></p>
      </div>
      <div class="stat-card">
        <p class="stat-label">▥ Overall Progress</p>
        <p class="stat-number"><%= overallProgress %>%</p>
      </div>
    </section>

    <div class="dashboard-columns">
      <section class="panel progress-panel">
        <h3>▥ Your Progress</h3>
        <div class="progress-wrap">
          <div class="progress-circle" style="background: conic-gradient(#7FB2F0 <%= degrees %>deg, #26315E <%= degrees %>deg);">
            <div class="progress-inner"><%= overallProgress %>%</div>
          </div>
          <div class="progress-text">
            <h4><%= progressMsg %> ✨</h4>
            <p>Keep up the good work on your goals.</p>
            <a class="outline-btn" href="<%= request.getContextPath() %>/GoalServ">View Details →</a>
          </div>
        </div>
        <div class="mountain">
  <svg viewBox="0 0 200 110" xmlns="http://www.w3.org/2000/svg">
    <polygon points="0,110 62,38 96,84 132,22 200,110" fill="#2E4066"/>
    <polygon points="132,22 148,44 132,50 117,40" fill="#DCE9FA"/>
    <polygon points="62,38 76,56 62,61 49,52" fill="#C9D9F2"/>
    <line x1="132" y1="22" x2="132" y2="4" stroke="#7FB2F0" stroke-width="2"/>
    <polygon points="132,4 148,8 132,13" fill="#7FB2F0"/>
  </svg>
</div>
      </section>

      <section class="panel">
        <div class="panel-head">
          <h3>📅 Upcoming Tasks</h3>
          <a href="<%= request.getContextPath() %>/TaskServ?action=remaining">View All →</a>
        </div>
        <% if (upcomingTasks.isEmpty()) { %>
          <p class="muted">All done. No upcoming tasks.</p>
        <% } %>
        <% int shown = 0; for (TaskBean t : upcomingTasks) { if (shown >= 5) break; shown++; %>
          <div class="upcoming-item">
            <span class="check-box"></span>
            <div class="upcoming-main">
              <b><%= t.getTitle() %></b>
              <span class="badge badge-<%= t.getPriority() %>"><%= t.getPriority() %></span><br>
              <span class="muted">Due: <%= t.getDeadline() %></span>
            </div>
          </div>
        <% } %>
      </section>
    </div>

    <section class="panel">
      <div class="panel-head">
        <h3>◎ My Goals</h3>
        <a href="<%= request.getContextPath() %>/GoalServ">View All →</a>
      </div>
      <div class="goals-grid">
        <% for (GoalBean g : goalList) { %>
          <div class="goal-card">
            <b><%= g.getTitle() %></b><br>
            <span class="muted"><%= g.getCategory() %></span><br>
            <span class="muted">📅 Deadline: <%= g.getTargetDate() %></span>
            <div class="bar"><div class="fill" style="width:<%= g.getProgress() %>%"></div></div>
            <span><%= g.getProgress() %>%</span><br>
            <a class="outline-btn" href="<%= request.getContextPath() %>/TaskServ?goal_id=<%= g.getGoalId() %>">Open Tasks →</a>
          </div>
        <% } %>
        <% if (goalList.isEmpty()) { %><p class="muted">No goals yet. Add your first goal from My Goals.</p><% } %>
      </div>
    </section>

    <section class="quote-card">
      <h3>Keep going.</h3>
      <p>Your future self will thank you.</p>
    </section>

  </main>
</div>
</body>
</html>
