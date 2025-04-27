<nav class="navbar navbar-expand-lg"
     style="background: transparent !important; box-shadow: none !important; backdrop-filter: none !important;">
    <div class="container">
        <a class="navbar-brand" href="home.php">AR Geospatial Management System</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'home.php' ? 'active' : ''; ?>"
                       href="home.php">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link <?php echo (basename($_SERVER['PHP_SELF']) == 'modelAnchor.php' || basename($_SERVER['PHP_SELF']) == 'editModelAnchor.php') ? 'active' : ''; ?>"
                       href="modelAnchor.php">Model's Location</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'model.php' ? 'active' : ''; ?>"
                       href="model.php">Model</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'audio.php' ? 'active' : ''; ?>"
                       href="audio.php">Audio</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link <?php echo (basename($_SERVER['PHP_SELF']) == 'hotSpot.php' || basename($_SERVER['PHP_SELF']) == 'viewHotSpot.php') ? 'active' : ''; ?>"
                       href="hotSpot.php">Hot Spot</a>
                </li>
                <!--                <li class="nav-item">-->
                <!--                    <a class="nav-link -->
                <?php //echo basename($_SERVER['PHP_SELF']) == 'user.php' ? 'active' : ''; ?><!--"-->
                <!--                       href="user.php">User</a>-->
                <!--                </li>-->
                <li class="nav-item">
                    <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'userVisitingHistory.php' ? 'active' : ''; ?>"
                       href="userVisitingHistory.php">Visit Data Analysis</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'accountSetting.php' ? 'active' : ''; ?>"
                       href="accountSetting.php">Setting</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="../index.php?action=logout">Logout</a>
                </li>
            </ul>
        </div>
    </div>
</nav>
