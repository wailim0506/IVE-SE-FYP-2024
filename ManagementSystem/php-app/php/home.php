<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AR Geospatial Management System - Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="stylesheet" href="../css/home.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
</head>

<body>
    <?php include 'components/navbar.php'; ?>

    <div class="main">
        <div class="container">
            <div class="welcome-section animated-fade row">
                <h1 class="welcome-title">Welcome Back</h1>
                <p class="text-muted">Manage and monitor your AR Geospatial App</p>
            </div>

            <div class="row justify-content-center">
                <div class="col-md-3 mb-4">
                    <div class="card dashboard-card animated-fade h-100" style="animation-delay: 0.5s"
                        onclick="window.location.href='modelAnchor.php'">
                        <div class="card-body text-center p-4 d-flex flex-column">
                            <i class="material-icons mb-3" style="font-size: 3rem; color: #6B73FF;">location_on</i>
                            <h4>Model's Anchor</h4>
                            <p class="text-muted mb-0">Manage and track model anchor points</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3 mb-4">
                    <div class="card dashboard-card animated-fade h-100" style="animation-delay: 0.6s"
                        onclick="window.location.href='model.php'">
                        <div class="card-body text-center p-4 d-flex flex-column">
                            <i class="material-icons mb-3" style="font-size: 3rem; color: #6B73FF;">view_in_ar</i>
                            <h4>Models</h4>
                            <p class="text-muted mb-0">View and manage 3D models</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3 mb-4">
                    <div class="card dashboard-card animated-fade h-100" style="animation-delay: 0.7s"
                        onclick="window.location.href='hotSpot.php'">
                        <div class="card-body text-center p-4 d-flex flex-column">
                            <i class="material-icons mb-3" style="font-size: 3rem; color: #6B73FF;">local_activity</i>
                            <h4>Hot Spots</h4>
                            <p class="text-muted mb-0">Manage Tourist Hot Spot</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3 mb-4">
                    <div class="card dashboard-card animated-fade h-100" style="animation-delay: 0.75s"
                        onclick="window.location.href='audio.php'">
                        <div class="card-body text-center p-4 d-flex flex-column">
                            <i class="material-icons mb-3" style="font-size: 3rem; color: #6B73FF;">audiotrack</i>
                            <h4>Audio</h4>
                            <p class="text-muted mb-0">Manage audio files and tracks</p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row justify-content-center">
                <div class="col-md-6 mb-4">
                    <div class="card dashboard-card animated-fade h-100" style="animation-delay: 0.8s"
                        onclick="window.location.href='user.php'">
                        <div class="card-body text-center p-4 d-flex flex-column">
                            <i class="material-icons mb-3" style="font-size: 3rem; color: #6B73FF;">people</i>
                            <h4>Users</h4>
                            <p class="text-muted mb-0">Manage user accounts</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 mb-4">
                    <div class="card dashboard-card animated-fade h-100" style="animation-delay: 0.9s"
                        onclick="window.location.href='userVisitingHistory.php'">
                        <div class="card-body text-center p-4 d-flex flex-column">
                            <i class="material-icons mb-3" style="font-size: 3rem; color: #6B73FF;">history</i>
                            <h4>Visit History</h4>
                            <p class="text-muted mb-0">Track user interactions and visits</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <?php //include 'components/footer.php'; ?>



    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>