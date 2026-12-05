package dao;

import java.sql.*;
import java.util.ArrayList;
import beans1.GoalBean;
import util.DBConnection;

public class GoalDAO {

    public void addGoal(GoalBean g) throws Exception {
        String sql = "INSERT INTO goals (title, description, category, target_date) VALUES (?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, g.getTitle());
            ps.setString(2, g.getDescription());
            ps.setString(3, g.getCategory());
            if (g.getTargetDate() == null || g.getTargetDate().isEmpty()) ps.setNull(4, Types.DATE);
            else ps.setString(4, g.getTargetDate());
            ps.executeUpdate();
        }
    }

    public ArrayList<GoalBean> getAllGoals() throws Exception {
        ArrayList<GoalBean> list = new ArrayList<>();
        String sql = "SELECT * FROM goals ORDER BY target_date ASC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            TaskDAO taskDAO = new TaskDAO();
            while (rs.next()) {
                GoalBean g = new GoalBean();
                g.setGoalId(rs.getInt("goal_id"));
                g.setTitle(rs.getString("title"));
                g.setDescription(rs.getString("description"));
                g.setCategory(rs.getString("category"));
                Date d = rs.getDate("target_date");
                g.setTargetDate(d == null ? "" : d.toString());
                g.setStatus(rs.getString("status"));
                list.add(g);
                
                
            }
            
         // progress is calculated from tasks, not stored
            for (GoalBean g : list) g.setProgress(new TaskDAO().getProgress(g.getGoalId()));
            return list;
        }
        
        
    }

    public GoalBean getGoalById(int goalId) throws Exception {
        for (GoalBean g : getAllGoals()) if (g.getGoalId() == goalId) return g;
        return null;
    }
    public void deleteGoal(int goalId) {
        try (Connection con = DBConnection.getConnection()) {
            try (PreparedStatement ps = con.prepareStatement("DELETE FROM tasks WHERE goal_id=?")) {
                ps.setInt(1, goalId); ps.executeUpdate();
            }
            try (PreparedStatement ps = con.prepareStatement("DELETE FROM goals WHERE goal_id=?")) {
                ps.setInt(1, goalId); ps.executeUpdate();
            }
        } catch (Exception e) { e.printStackTrace(); }
    }
    
}
