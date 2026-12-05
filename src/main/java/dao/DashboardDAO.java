package dao;

import java.sql.*;
import util.DBConnection;

public class DashboardDAO {

    private int count(String sql) throws Exception {
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    // Total Goals - from goals table
    public int getTotalGoals() throws Exception {
        return count("SELECT COUNT(*) FROM goals");
    }

    // Total Tasks - from tasks table
    public int getTotalTasks() throws Exception {
        return count("SELECT COUNT(*) FROM tasks");
    }

    // Completed Tasks - from tasks table
    public int getCompletedTasks() throws Exception {
        return count("SELECT COUNT(*) FROM tasks WHERE status='completed'");
    }

    // Pending Tasks - from tasks table (everything not completed)
    public int getPendingTasks() throws Exception {
        return count("SELECT COUNT(*) FROM tasks WHERE status != 'completed'");
    }

    // Overall Progress - calculated from tasks, not stored in DB
    public int getOverallProgress() throws Exception {
        int total = getTotalTasks();
        if (total == 0) return 0;
        return getCompletedTasks() * 100 / total;
    }
}
