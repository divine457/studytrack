package dao;

import java.sql.*;
import java.util.ArrayList;
import beans1.TaskBean;
import util.DBConnection;

public class TaskDAO {

    private TaskBean rowToBean(ResultSet rs) throws Exception {
        TaskBean t = new TaskBean();
        t.setTaskId(rs.getInt("task_id"));
        t.setGoalId(rs.getInt("goal_id"));
        t.setTitle(rs.getString("title"));
        t.setDescription(rs.getString("description"));
        Date d = rs.getDate("deadline");
        t.setDeadline(d == null ? "" : d.toString());
        t.setPriority(rs.getString("priority"));
        t.setStatus(rs.getString("status"));
        Timestamp ts = rs.getTimestamp("completed_at");
        t.setCompletedAt(ts == null ? "" : ts.toString());
        return t;
    }

    public void addTask(TaskBean t) throws Exception {
        String sql = "INSERT INTO tasks (goal_id, title, description, deadline, priority) VALUES (?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, t.getGoalId());
            ps.setString(2, t.getTitle());
            ps.setString(3, t.getDescription());
            if (t.getDeadline() == null || t.getDeadline().isEmpty()) ps.setNull(4, Types.DATE);
            else ps.setString(4, t.getDeadline());
            ps.setString(5, t.getPriority());
            ps.executeUpdate();
        }
    }

    public ArrayList<TaskBean> getTasksByGoal(int goalId) throws Exception {
        ArrayList<TaskBean> list = new ArrayList<>();
        String sql = "SELECT * FROM tasks WHERE goal_id=? ORDER BY deadline ASC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, goalId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(rowToBean(rs));
        }
        return list;
    }

    public ArrayList<TaskBean> getRemainingTasks() throws Exception {
        ArrayList<TaskBean> list = new ArrayList<>();
        String sql = "SELECT * FROM tasks WHERE status != 'completed' ORDER BY deadline ASC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(rowToBean(rs));
        }
        return list;
    }

    public void completeTask(int taskId) throws Exception {
        String sql = "UPDATE tasks SET status='completed', completed_at=NOW() WHERE task_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, taskId);
            ps.executeUpdate();
        }
    }

    public int getProgress(int goalId) throws Exception {
        String sql = "SELECT COUNT(*) AS total, SUM(CASE WHEN status='completed' THEN 1 ELSE 0 END) AS done FROM tasks WHERE goal_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, goalId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                int total = rs.getInt("total");
                int done = rs.getInt("done");
                if (total == 0) return 0;
                return done * 100 / total;
            }
        }
        return 0;
    }
    public void deleteTask(int taskId) {
        String sql = "DELETE FROM tasks WHERE task_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, taskId); ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
}
