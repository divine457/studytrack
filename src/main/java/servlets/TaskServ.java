package servlets;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import beans1.TaskBean;
import dao.GoalDAO;
import dao.TaskDAO;

public class TaskServ extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "detail";
        try {
            TaskDAO dao = new TaskDAO();
            if ("remaining".equals(action)) {
                request.setAttribute("taskList", dao.getRemainingTasks());
                request.getRequestDispatcher("/mvc1/remaining.jsp").forward(request, response);
            } else { // detail: tasks for one goal
                int goalId = Integer.parseInt(request.getParameter("goal_id"));
                request.setAttribute("goal", new GoalDAO().getGoalById(goalId));
                request.setAttribute("taskList", dao.getTasksByGoal(goalId));
                request.setAttribute("progress", dao.getProgress(goalId));
                request.getRequestDispatcher("/mvc1/goalDetail.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("message", "Error: " + e.getMessage());
            request.getRequestDispatcher("/mvc1/goalList.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        int goalId = 0;
        try { goalId = Integer.parseInt(request.getParameter("goal_id")); } catch (Exception e) { }
        try {
            TaskDAO dao = new TaskDAO();
            if ("complete".equals(action)) {
                dao.completeTask(Integer.parseInt(request.getParameter("task_id")));
            } else if ("delete".equals(action)) {
                dao.deleteTask(Integer.parseInt(request.getParameter("task_id")));
            } else { // add
                TaskBean t = new TaskBean();
                t.setGoalId(goalId);
                t.setTitle(request.getParameter("title"));
                t.setDescription(request.getParameter("description"));
                t.setDeadline(request.getParameter("deadline"));
                t.setPriority(request.getParameter("priority"));
                dao.addTask(t);
            }
        } catch (Exception e) {
            request.setAttribute("message", "Error: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/TaskServ?goal_id=" + goalId);
    }
}