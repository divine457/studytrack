<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, beans1.TaskBean" %>
<%
  ArrayList<TaskBean> taskList = (ArrayList<TaskBean>) request.getAttribute("taskList");
  if (taskList == null) taskList = new ArrayList<>();
%>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>StudyTrack | Remaining Tasks</title>
<link rel="stylesheet" href="<%= request.getContextPath() %>/style1.css">
</head>
<body class="dark-page">
<div class="page-wrap">

  <header class="page-top">
    <div>
      <p class="page-logo">✦ StudyTrack</p>
      <h1>☑ Remaining Tasks</h1>
      <p class="page-sub">Everything still to do, in deadline order.</p>
    </div>
    <nav class="page-nav">
      <a href="<%= request.getContextPath() %>/index1.html">⌂ Home</a>
      <a href="<%= request.getContextPath() %>/DashboardServ">Overview</a>
      <a href="<%= request.getContextPath() %>/GoalServ">My Goals</a>
    </nav>
  </header>

  <h2>Remaining <span class="count-pill"><%= taskList.size() %></span></h2>
  <% if (taskList.isEmpty()) { %>
    <section class="d-panel">
      <h2>All done. 🎉</h2>
      <p class="page-sub">No remaining tasks. Your future self says thanks.</p>
    </section>
  <% } %>
  <% for (TaskBean t : taskList) { %>
    <article class="d-card d-task">
      <div class="d-task-main">
        <span class="todo-box-d"></span> <%= t.getTitle() %>
        <p class="d-meta">📅 Deadline: <%= t.getDeadline() %></p>
      </div>
      <span class="badge badge-<%= t.getPriority() %>"><%= t.getPriority() %></span>
      <a class="outline-btn" href="<%= request.getContextPath() %>/TaskServ?goal_id=<%= t.getGoalId() %>">Open Goal →</a>
    </article>
  <% } %>

</div>
</body></html>