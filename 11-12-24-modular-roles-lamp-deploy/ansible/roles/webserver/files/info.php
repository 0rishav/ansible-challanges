<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rishav's DevOps Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/autobootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f7f6; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .hero-section { background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%); color: white; padding: 60px 0; text-align: center; margin-bottom: 30px; border-radius: 0 0 50px 50px; shadow: 0 10px 20px rgba(0,0,0,0.2); }
        .status-card { background: white; border-radius: 15px; padding: 25px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); transition: transform 0.3s; }
        .status-card:hover { transform: translateY(-5px); }
        .badge-custom { font-size: 0.9rem; padding: 8px 15px; border-radius: 20px; }
        .tech-icon { font-size: 2.5rem; color: #2a5298; margin-bottom: 15px; }
    </style>
</head>
<body>

<div class="hero-section">
    <h1>Social-App Node</h1>
    <p class="lead">Infrastructure Deployed & Managed by <b>Rishav</b> via Ansible</p>
    <div class="mt-3">
        <span class="badge bg-success badge-custom">Server Status: Online</span>
        <span class="badge bg-info badge-custom text-dark">Environment: Production</span>
    </div>
</div>

<div class="container">
    <div class="row g-4">
        <div class="col-md-4">
            <div class="status-card text-center">
                <div class="tech-icon">💻</div>
                <h4>Server Info</h4>
                <p class="text-muted">
                    <strong>OS:</strong> <?php echo PHP_OS; ?><br>
                    <strong>IP Address:</strong> <?php echo $_SERVER['SERVER_ADDR']; ?><br>
                    <strong>Server Software:</strong> <?php echo $_SERVER['SERVER_SOFTWARE']; ?>
                </p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="status-card text-center">
                <div class="tech-icon">🐘</div>
                <h4>PHP Engine</h4>
                <p class="text-muted">
                    <strong>Version:</strong> <?php echo phpversion(); ?><br>
                    <strong>Memory Limit:</strong> <?php echo ini_get('memory_limit'); ?><br>
                    <strong>Max Upload:</strong> <?php echo ini_get('upload_max_filesize'); ?>
                </p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="status-card text-center">
                <div class="tech-icon">⏰</div>
                <h4>Current Session</h4>
                <p class="text-muted">
                    <strong>Server Time:</strong> <?php echo date('Y-m-d H:i:s'); ?><br>
                    <strong>Uptime Hint:</strong> Check via `uptime` command<br>
                    <strong>Access via:</strong> <?php echo $_SERVER['HTTP_USER_AGENT']; ?>
                </p>
            </div>
        </div>
    </div>

    <div class="mt-5 p-4 bg-white rounded shadow-sm mb-5">
        <h3 class="text-center mb-4">Master Plan: Social-App Architecture</h3>
        <div class="progress mb-3" style="height: 30px;">
            <div class="progress-bar progress-bar-striped progress-bar-animated bg-primary" role="progressbar" style="width: 40%">Infrastructure (Done)</div>
            <div class="progress-bar bg-warning text-dark" role="progressbar" style="width: 30%">LAMP Stack (Deploying)</div>
            <div class="progress-bar bg-secondary" role="progressbar" style="width: 30%">App Code (Pending)</div>
        </div>
        <p class="text-center text-muted italic">"Mehnat itni khamoshi se karo ki kamyabi shor macha de."</p>
    </div>
</div>

<footer class="text-center pb-4 text-muted">
    &copy; <?php echo date('Y'); ?> Rishav | Automating the Future with Mahadev's Grace
</footer>

</body>
</html>