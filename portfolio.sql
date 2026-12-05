CREATE TABLE IF NOT EXISTS goals (
    goal_id INT NOT NULL AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    target_date DATE NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    PRIMARY KEY (goal_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS tasks (
    task_id INT NOT NULL AUTO_INCREMENT,
    goal_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    deadline DATE NULL,
    priority VARCHAR(20) NOT NULL DEFAULT 'medium',
    status VARCHAR(30) NOT NULL DEFAULT 'not_started',
    completed_at DATETIME NULL,
    PRIMARY KEY (task_id),
    KEY idx_tasks_goal_id (goal_id),
    KEY idx_tasks_status_deadline (status, deadline),
    CONSTRAINT fk_tasks_goal FOREIGN KEY (goal_id)
      REFERENCES goals(goal_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;