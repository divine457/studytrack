package servlets;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Locale;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import dao.DashboardDAO;
import dao.GoalDAO;
import dao.TaskDAO;

public class DashboardServ extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            DashboardDAO dao = new DashboardDAO();
            request.setAttribute("totalGoals", dao.getTotalGoals());
            request.setAttribute("completedTasks", dao.getCompletedTasks());
            request.setAttribute("pendingTasks", dao.getPendingTasks());
            request.setAttribute("overallProgress", dao.getOverallProgress());
            request.setAttribute("goalList", new GoalDAO().getAllGoals());
            request.setAttribute("upcomingTasks", new TaskDAO().getRemainingTasks());
            String today = LocalDate.now()
                .format(DateTimeFormatter.ofPattern("MMM d, yyyy (EEE)", Locale.ENGLISH));
            request.setAttribute("today", today);
        } catch (Exception e) {
            request.setAttribute("message", "Error: " + e.getMessage());
            request.setAttribute("totalGoals", 0);
            request.setAttribute("completedTasks", 0);
            request.setAttribute("pendingTasks", 0);
            request.setAttribute("overallProgress", 0);
            request.setAttribute("today", "");
        }
        request.getRequestDispatcher("/mvc1/dashboard.jsp").forward(request, response);
    }
}
