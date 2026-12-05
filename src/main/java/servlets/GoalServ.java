package servlets;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import beans1.GoalBean;
import dao.GoalDAO;

public class GoalServ extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("goalList", new GoalDAO().getAllGoals());
            request.getRequestDispatcher("/mvc1/goalList.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("message", "Error: " + e.getMessage());
            request.getRequestDispatcher("/mvc1/goalList.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            String action = request.getParameter("action");
            if ("delete".equals(action)) {
                int goalId = Integer.parseInt(request.getParameter("goal_id"));
                new GoalDAO().deleteGoal(goalId);
            } else { // add
                GoalBean g = new GoalBean();
                g.setTitle(request.getParameter("title"));
                g.setDescription(request.getParameter("description"));
                g.setCategory(request.getParameter("category"));
                g.setTargetDate(request.getParameter("target_date"));
                new GoalDAO().addGoal(g);
            }
        } catch (Exception e) {
            request.setAttribute("message", "Error: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/GoalServ");
    }
}