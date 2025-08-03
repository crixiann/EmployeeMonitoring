<?php
// This file renders the sidebar for reuse in dashboard.php, view.php, etc.
if (session_status() === PHP_SESSION_NONE)
    session_start();
?>
<aside class="sidebar">
    <div class="sidebar-header">
        <i class="fas fa-tachometer-alt"></i>
        <h2>Employee Monitor</h2>
    </div>
    <div class="user-profile">
        <div class="user-avatar"><?= strtoupper(substr(htmlspecialchars($_SESSION['username']), 0, 1)) ?></div>
        <div class="user-info">
            <h3><?= htmlspecialchars($_SESSION['username']) ?></h3>
            <p><?= htmlspecialchars($_SESSION['role']) ?></p>
        </div>
    </div>
    <ul class="nav-menu">
        <?php if (isset($_SESSION['role']) && $_SESSION['role'] === 'employee'): ?>
            <li class="nav-item">
                <a href="dashboard.php"
                    class="nav-link<?= basename($_SERVER['PHP_SELF']) === 'dashboard.php' ? ' active' : '' ?>">
                    <i class="fas fa-home"></i>
                    Overview
                </a>
            </li>
            <li class="nav-item">
                <a href="view_task.php"
                    class="nav-link<?= basename($_SERVER['PHP_SELF']) === 'view_task.php' ? ' active' : '' ?>">
                    <i class="fas fa-clipboard-check"></i>
                    Tasks
                </a>
            </li>
        <?php elseif (isset($_SESSION['role']) && $_SESSION['role'] === 'manager'): ?>
            <li class="nav-item">
                <a href="dashboard.php"
                    class="nav-link<?= basename($_SERVER['PHP_SELF']) === 'dashboard.php' ? ' active' : '' ?>">
                    <i class="fas fa-home"></i>
                    Overview
                </a>
            </li>
            <li class="nav-item">
                <a href="attendance_records.php"
                    class="nav-link<?= basename($_SERVER['PHP_SELF']) === 'attendance_records.php' ? ' active' : '' ?>">
                    <i class="fas fa-calendar-check"></i>
                    Attendance
                </a>
            </li>
            <li class="nav-item">
                <a href="task.php"
                    class="nav-link<?= basename($_SERVER['PHP_SELF']) === 'task.php' ? ' active' : '' ?>">
                    <i class="fas fa-clipboard-check"></i>
                    Task Management
                </a>
            </li>
        <?php elseif (isset($_SESSION['role']) && $_SESSION['role'] === 'admin'): ?>
            <li class="nav-item">
                <a href="dashboard.php"
                    class="nav-link<?= basename($_SERVER['PHP_SELF']) === 'dashboard.php' ? ' active' : '' ?>">
                    <i class="fas fa-home"></i>
                    Overview
                </a>
            </li>
            <li class="nav-item">
                <a href="view.php" class="nav-link<?= basename($_SERVER['PHP_SELF']) === 'view.php' ? ' active' : '' ?>">
                    <i class="fas fa-users"></i>
                    Employee List
                </a>
            </li>
            <li class="nav-item">
                <a href="attendance_records.php"
                    class="nav-link<?= basename($_SERVER['PHP_SELF']) === 'attendance_records.php' ? ' active' : '' ?>">
                    <i class="fas fa-calendar-check"></i>
                    Attendance
                </a>
            </li>
            <li class="nav-item">
                <a href="leave_management.php"
                    class="nav-link<?= basename($_SERVER['PHP_SELF']) === 'leave_management.php' ? ' active' : '' ?>">
                    <i class="fas fa-plane-departure"></i>
                    Leave Management
                </a>
            </li>
            <li class="nav-item">
            <a href="event_logs.php"
                class="nav-link<?= basename($_SERVER['PHP_SELF']) === 'event_logs.php' ? ' active' : '' ?>">
                    <i class="fas fa-clipboard-list"></i>
                    Event Logs
                </a>
            </li>
            <li class="nav-item">
            <a href="task.php"
                class="nav-link<?= basename($_SERVER['PHP_SELF']) === 'task.php' ? ' active' : '' ?>">
                    <i class="fas fa-clipboard-check"></i>
                    Task Management
                </a>
            </li>
            <!-- Add this with the other nav items in sidebar.php -->

            <li class="nav-item">
                <a href="performance.php"
                    class="nav-link <?= basename($_SERVER['PHP_SELF']) == 'performance.php' ? 'active' : '' ?>">
                    <i class="fas fa-tachometer-alt"></i>
                    <span>Performance</span>
                </a>
            </li>

            <li class="nav-item">
                <a href="analytics.php"
                    class="nav-link <?= basename($_SERVER['PHP_SELF']) == 'analytics.php' ? 'active' : '' ?>">
                    <i class="fas fa-chart-line"></i>
                    <span>Analytics</span>
                </a>
            </li>

            <li class="nav-item">
            <a href="settings.php" class="nav-link<?= basename($_SERVER['PHP_SELF']) === 'settings.php' ? ' active' : '' ?>">
                <i class="fas fa-cog"></i>
                Settings
            </a>
        </li>

        <?php endif; ?>
    </ul>
    <div style="margin-top: auto;">
        <a href="logout.php" class="nav-link">
            <i class="fas fa-sign-out-alt"></i>
            Logout
        </a>
    </div>
</aside>
<style>
      /* Sidebar and layout styles from dashboard.php */
        .sidebar {
            background-color: var(--dark);
            color: rgba(255, 255, 255, 0.9);
            padding: 2rem 1.5rem;
            position: sticky;
            top: 0;
            height: 100vh;
            box-shadow: var(--shadow);
            display: flex;
            flex-direction: column;
        }

        .sidebar-header {
            display: flex;
            align-items: center;
            margin-bottom: 2rem;
        }

        .sidebar-header i {
            font-size: 1.5rem;
            margin-right: 0.75rem;
            color: var(--primary);
        }

        .sidebar-header h2 {
            font-weight: 600;
            font-size: 1.25rem;
            color: white;
        }

        .user-profile {
            display: flex;
            align-items: center;
            margin-bottom: 1.5rem;
            padding-bottom: 1.5rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .user-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background-color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 1rem;
            font-weight: bold;
            font-size: 1.25rem;
            color: white;
        }

        .user-info h3 {
            font-weight: 500;
            margin-bottom: 0.25rem;
            color: white;
        }

        .user-info p {
            font-size: 0.85rem;
            color: rgba(255, 255, 255, 0.7);
        }

        .nav-menu {
            list-style: none;
            margin-bottom: 1rem;
        }

        .nav-item {
            margin-bottom: 0.5rem;
        }

        .nav-link {
            display: flex;
            align-items: center;
            padding: 0.75rem 1rem;
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            border-radius: var(--border-radius);
            transition: var(--transition);
        }

        .nav-link:hover,
        .nav-link.active {
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
        }

        .nav-link i {
            margin-right: 0.75rem;
            width: 20px;
            text-align: center;
            color: rgba(255, 255, 255, 0.7);
        }
        .nav-link.active i {
            color: var(--primary);
        }
</style>
