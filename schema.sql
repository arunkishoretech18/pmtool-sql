
CREATE TABLE Users (
    user_id        INT PRIMARY KEY AUTO_INCREMENT,
    full_name      VARCHAR(100) NOT NULL,
    email          VARCHAR(150) NOT NULL UNIQUE, 
    password_hash  VARCHAR(255) NOT NULL,        
    role           VARCHAR(50) DEFAULT 'member',  
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_email ON Users (email);


CREATE TABLE Teams (
    team_id     INT PRIMARY KEY AUTO_INCREMENT,
    team_name   VARCHAR(100) NOT NULL UNIQUE,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE User_Teams (
    user_id INT NOT NULL,
    team_id INT NOT NULL,
    role    VARCHAR(50) DEFAULT 'member',  

    PRIMARY KEY (user_id, team_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id) ON DELETE CASCADE
);


CREATE TABLE Projects (
    project_id   INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(150) NOT NULL,
    description  TEXT,
    team_id      INT NOT NULL,  
    start_date   DATE,
    end_date     DATE,
    status       VARCHAR(50) DEFAULT 'active',  

    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (team_id) REFERENCES Teams(team_id) ON DELETE CASCADE
);

CREATE INDEX idx_projects_team ON Projects (team_id);
CREATE INDEX idx_projects_status ON Projects (status);


CREATE TABLE Tasks (
    task_id      INT PRIMARY KEY AUTO_INCREMENT,
    title        VARCHAR(200) NOT NULL,
    description  TEXT,
    status       VARCHAR(50) DEFAULT 'pending', 
    priority     VARCHAR(50) DEFAULT 'medium',    
    due_date     DATE,

    project_id   INT NOT NULL,  
    assignee_id  INT,           

    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (project_id) REFERENCES Projects(project_id) ON DELETE CASCADE,
    FOREIGN KEY (assignee_id) REFERENCES Users(user_id) ON DELETE SET NULL
);

CREATE INDEX idx_tasks_project ON Tasks (project_id);
CREATE INDEX idx_tasks_assignee ON Tasks (assignee_id);
CREATE INDEX idx_tasks_status ON Tasks (status);
