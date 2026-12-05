<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, beans1.GoalBean" %>
<%
  ArrayList<GoalBean> goalList = (ArrayList<GoalBean>) request.getAttribute("goalList");
  if (goalList == null) goalList = new ArrayList<>();
  String message = (String) request.getAttribute("message");
%>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>StudyTrack | My Goals</title>
<link rel="stylesheet" href="<%= request.getContextPath() %>/style1.css">
</head>
<body class="dark-page">
<div class="page-wrap">

  <header class="page-top">
    <div>
      <p class="page-logo">✦ StudyTrack</p>
      <h1>◎ My Goals</h1>
      <p class="page-sub">Set a goal, break it into tasks, and watch the bar fill up.</p>
    </div>
    <nav class="page-nav">
      <a href="<%= request.getContextPath() %>/index1.html">⌂ Home</a>
      <a href="<%= request.getContextPath() %>/DashboardServ">Overview</a>
      <a href="<%= request.getContextPath() %>/TaskServ?action=remaining">Remaining Tasks</a>
    </nav>
  </header>

  <% if (message != null) { %><p class="error"><%= message %></p><% } %>

  <section class="d-panel">
    <h2>＋ Add Goal</h2>
    <form method="post" action="<%= request.getContextPath() %>/GoalServ" class="d-form">
      <label>Title<input type="text" name="title" required placeholder="e.g. Pass FE"></label>
      <label>Category<input type="text" name="category" placeholder="Study"></label>
      <label>Target Date<input type="date" name="target_date"></label>
      <label>Description<input type="text" name="description" placeholder="What does done look like?"></label>
      <div class="form-action"><input type="submit" value="Add Goal"></div>
    </form>
  </section>

  <h2>My Goals <span class="count-pill"><%= goalList.size() %></span></h2>
  <% if (goalList.isEmpty()) { %><p class="page-sub">No goals yet. Add your first one above.</p><% } %>
  <div class="d-grid">
  <% for (GoalBean g : goalList) { %>
    <article class="d-card">
      <div class="d-card-head">
        <b><%= g.getTitle() %></b>
        <span class="badge-cat-d"><%= g.getCategory() %></span>
      </div>
      <div class="bar"><div class="fill" style="width:<%= g.getProgress() %>%"></div></div>
      <p class="d-text"><%= g.getDescription() %></p>
      <p class="d-meta">📅 Deadline: <%= g.getTargetDate() %></p>
      <div class="d-card-foot">
        <span class="d-progress"><%= g.getProgress() %>% done</span>
        <a class="outline-btn" href="<%= request.getContextPath() %>/TaskServ?goal_id=<%= g.getGoalId() %>">Open Tasks →</a>
        <form method="post" action="<%= request.getContextPath() %>/GoalServ" style="display:inline">
          <input type="hidden" name="action" value="delete">
          <input type="hidden" name="goal_id" value="<%= g.getGoalId() %>">
          <input type="submit" class="btn-delete" value="Delete" onclick="return confirm('Delete this goal and all its tasks?')">
        </form>
      </div>
    </article>
  <% } %>
  </div>

</div>
</body></html>