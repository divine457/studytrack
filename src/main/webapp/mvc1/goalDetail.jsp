<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, beans1.GoalBean, beans1.TaskBean" %>
<%
  GoalBean goal = (GoalBean) request.getAttribute("goal");
  ArrayList<TaskBean> taskList = (ArrayList<TaskBean>) request.getAttribute("taskList");
  if (taskList == null) taskList = new ArrayList<>();
  Integer progress = (Integer) request.getAttribute("progress");
  if (progress == null) progress = 0;
%>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>StudyTrack | Goal Detail</title>
<link rel="stylesheet" href="<%= request.getContextPath() %>/style1.css">
</head>
<body class="dark-page">
<div class="page-wrap">

  <header class="page-top">
    <div>
      <p class="page-logo">✦ StudyTrack</p>
      <h1><%= (goal == null) ? "Goal" : goal.getTitle() %></h1>
      <% if (goal != null) { %><p class="page-sub">📅 Deadline: <%= goal.getTargetDate() %></p><% } %>
    </div>
    <nav class="page-nav">
      <a href="<%= request.getContextPath() %>/index1.html">⌂ Home</a>
      <a href="<%= request.getContextPath() %>/DashboardServ">Overview</a>
      <a href="<%= request.getContextPath() %>/GoalServ">← Back to Goals</a>
    </nav>
  </header>

<% if (goal != null) { %>
  <section class="d-panel">
    <div class="d-card-foot">
      <b>Progress</b><span class="d-progress"><%= progress %>% done</span>
    </div>
    <div class="bar"><div class="fill" style="width:<%= progress %>%"></div></div>
  </section>

  <section class="d-panel">
    <h2>＋ Add Task</h2>
    <form method="post" action="<%= request.getContextPath() %>/TaskServ" class="d-form">
      <input type="hidden" name="goal_id" value="<%= goal.getGoalId() %>">
      <label>Title<input type="text" name="title" required placeholder="e.g. Do 1 B trace question"></label>
      <label>Deadline<input type="date" name="deadline"></label>
      <label>Priority
        <select name="priority"><option>high</option><option selected>medium</option><option>low</option></select>
      </label>
      <label>Description<input type="text" name="description"></label>
      <div class="form-action"><input type="submit" value="Add Task"></div>
    </form>
  </section>

  <h2>Tasks <span class="count-pill"><%= taskList.size() %></span></h2>
  <% if (taskList.isEmpty()) { %><p class="page-sub">No tasks yet. Add your first task above.</p><% } %>
  <% for (TaskBean t : taskList) { %>
    <article class="d-card d-task">
      <div class="d-task-main">
        <% if ("completed".equals(t.getStatus())) { %>
          <span class="done-check">✓</span> <s><%= t.getTitle() %></s> <span class="badge-done-d">Done</span>
        <% } else { %>
          <span class="todo-box-d"></span> <%= t.getTitle() %>
        <% } %>
        <p class="d-meta">📅 Deadline: <%= t.getDeadline() %></p>
      </div>
      <span class="badge badge-<%= t.getPriority() %>"><%= t.getPriority() %></span>
      <% if (!"completed".equals(t.getStatus())) { %>
      <form method="post" action="<%= request.getContextPath() %>/TaskServ" style="display:inline">
        <input type="hidden" name="action" value="complete">
        <input type="hidden" name="goal_id" value="<%= goal.getGoalId() %>">
        <input type="hidden" name="task_id" value="<%= t.getTaskId() %>">
        <input type="submit" value="Mark Completed">
      </form>
      <% } %>
      <form method="post" action="<%= request.getContextPath() %>/TaskServ" style="display:inline">
        <input type="hidden" name="action" value="delete">
        <input type="hidden" name="goal_id" value="<%= goal.getGoalId() %>">
        <input type="hidden" name="task_id" value="<%= t.getTaskId() %>">
        <input type="submit" class="btn-delete" value="Delete" onclick="return confirm('Delete this task?')">
      </form>
    </article>
  <% } %>
<% } %>

</div>
</body></html>