<?php
include './php/databaseConnection.php';
include './php/aes_gcm_utils.php';

// Add logout handling
if (isset($_GET['action']) && $_GET['action'] == 'logout') {
    session_start();
    session_destroy();
    // Add style to hide content initially
    echo '<style>.main-content { display: none; }</style>';
    echo '<script>
        window.onload = function() {
            showLogoutAnimation();
        };
    </script>';
}

if (isset($_POST['username_email']) && isset($_POST['password'])) {
    $uname = $_POST['username_email'];
    $pw = $_POST['password'];

    $sql = "SELECT Password FROM admin WHERE UserName = '$uname'";
    
    $result = mysqli_query($conn, $sql);
    if (mysqli_num_rows($result) > 0) {
        $row = mysqli_fetch_assoc($result);
        $encrypted_pw = $row['Password'];
        $decrypted_pw = decryptData($uname, $encrypted_pw);
        if ($decrypted_pw === $pw) {
            header("Location: ./php/home.php");
        } else {
            header("Location: index.php?alert=error&type=pw");
        }
    } else {
        header("Location: index.php?alert=error&type=user");
    }
}

if (isset($_GET['alert']) && isset($_GET['type'])) {
    $alert = $_GET['alert'];
    $type = $_GET['type'];
    if ($alert == 'error') {
        echo "<div class='alert alert-danger alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        if ($type == 'user') {
            echo "Invalid username!";
        }else{
            echo "Invalid password!";
        }
        echo "<button type='button' class='btn-close d-none' data-bs-dismiss='alert' aria-label='Close'></button></div>"; 
        echo "<script>
                setTimeout(function() {
                    document.querySelector('.alert').classList.remove('show');
                }, 1500);
            </script>";
    }
}
?>

<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AR Geospatial Anchor Manager - Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="./css/index.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
</head>
<body>
    <div id="particles-js"></div>

    <!-- Logout overlay -->
    <div class="loading-overlay logout-overlay" id="logout-overlay">
        <div id="loading-particles-js"></div>
        <div class="loading-content">
            <div class="jumping-dots">
                <div class="dot"></div>
                <div class="dot"></div>
                <div class="dot"></div>
            </div>
            <h4 class="text-white mb-2">Logging out</h4>
            <p class="logout-message text-white-50 mb-0"></p>
        </div>
    </div>

    <!-- Login overlay -->
    <div class="loading-overlay login-overlay">
        <div id="loading-particles-js-login"></div>
        <div class="loading-content">
            <div class="jumping-dots">
                <div class="dot"></div>
                <div class="dot"></div>
                <div class="dot"></div>
            </div>
            <h4 class="text-white mb-2">Logging in</h4>
            <p class="welcome-message text-white-50 mb-0"></p>
        </div>
    </div>

    <!-- Wrap the main content -->
    <div class="main-content">
        <div class="container min-vh-100 d-flex align-items-center justify-content-center">
            <div class="row w-100 justify-content-center">
                <div class="col-md-4">
                    <div class="text-center mb-4">
                        <i class="material-icons system-icon">map</i>
                        <h3 class="text-white mb-0">AR Geospatial</h3>
                        <p class="text-white-50">Management System</p>
                    </div>
                    <div class="glass-card">
                        <div class="login-header">
                            <h4 class="text-center">Login</h4>
                        </div>
                        <div class="card-body">
                            <form method="POST" action="index.php">
                                <div class="mb-4">
                                    <label for="username_email" class="form-label">Username</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-transparent border-end-0">
                                            <i class="material-icons text-white-50">person</i>
                                        </span>
                                        <input type="text" class="form-control border-start-0" id="username" name="username_email" required>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label for="password" class="form-label">Password</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-transparent border-end-0">
                                            <i class="material-icons text-white-50">lock</i>
                                        </span>
                                        <input type="password" class="form-control border-start-0" id="password" name="password" required>
                                        <span class="input-group-text bg-transparent border-start-0 password-toggle">
                                            <i class="material-icons text-white-50">visibility_off</i>
                                        </span>
                                    </div>
                                </div>
                                <div class="mb-4 d-flex justify-content-between align-items-center">
                                    <div class="form-check">
                                        <input type="checkbox" class="form-check-input" id="rememberMe" name="rememberMe">
                                        <label class="form-check-label" for="rememberMe">Remember me</label>
                                    </div>
                                    <a href="#" class="forgot-password">Forgot Password?</a>
                                </div>
                                <div class="d-grid mt-4">
                                    <button type="submit" class="btn btn-login text-white">LOGIN</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="container position-fixed bottom-0 start-50 translate-middle-x pb-3">
            <p class="text-center copyright mb-0">© 2025 STSE FYP</p>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/particles.js/2.0.0/particles.min.js"></script>
    <script>
        // Particle configuration function
        function initParticles(elementId) {
            particlesJS(elementId, {
                particles: {
                    number: {
                        value: 50,
                        density: {
                            enable: true,
                            value_area: 800
                        }
                    },
                    color: {
                        value: '#ffffff'
                    },
                    shape: {
                        type: 'circle'
                    },
                    opacity: {
                        value: 0.3,
                        random: true,
                        animation: {
                            enable: true,
                            speed: 1,
                            opacity_min: 0.1,
                            sync: false
                        }
                    },
                    size: {
                        value: 5,
                        random: true,
                        animation: {
                            enable: true,
                            speed: 2,
                            size_min: 0.1,
                            sync: false
                        }
                    },
                    line_linked: {
                        enable: true,
                        distance: 150,
                        color: '#ffffff',
                        opacity: 0.2,
                        width: 1
                    },
                    move: {
                        enable: true,
                        speed: 1,
                        direction: 'none',
                        random: true,
                        straight: false,
                        out_mode: 'out',
                        bounce: false
                    }
                },
                interactivity: {
                    detect_on: 'canvas',
                    events: {
                        onhover: {
                            enable: true,
                            mode: 'bubble'
                        },
                        resize: true
                    },
                    modes: {
                        bubble: {
                            distance: 150,
                            size: 6,
                            duration: 2,
                            opacity: 0.4,
                            speed: 3
                        }
                    }
                },
                retina_detect: true
            });
        }

        // Initialize both particle systems
        initParticles('particles-js');
        initParticles('loading-particles-js-login');

        document.querySelector('form').addEventListener('submit', function(e) {
            e.preventDefault();
            const overlay = document.querySelector('.login-overlay'); // Changed selector
            const welcomeMessage = document.querySelector('.welcome-message');
            const form = this;
            
            const messages = [
                "Welcome back! We're preparing your dashboard...",
                "Just a moment... We're almost there!",
            ];
            
            let currentMessage = 0;
            
            // Show loading overlay
            overlay.style.display = 'flex';
            setTimeout(() => {
                overlay.classList.add('show');
                // Refresh loading particles after overlay is visible
                initParticles('loading-particles-js-login');
            }, 10);

            // Cycle through welcome messages
            function cycleMessage() {
                welcomeMessage.classList.remove('show');
                setTimeout(() => {
                    welcomeMessage.textContent = messages[currentMessage];
                    welcomeMessage.classList.add('show');
                    currentMessage = (currentMessage + 1) % messages.length;
                }, 500);
            }

            cycleMessage(); // Show first message
            const messageInterval = setInterval(cycleMessage, 1500); // Cycle every 2 seconds

            

            // Simulate loading time
            setTimeout(() => {
                clearInterval(messageInterval);
                form.submit();
            }, 3000);
        });

        // Password visibility toggle
        document.querySelector('.password-toggle').addEventListener('click', function() {
            const passwordInput = document.querySelector('#password');
            const icon = this.querySelector('i');
            
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                icon.textContent = 'visibility';
            } else {
                passwordInput.type = 'password';
                icon.textContent = 'visibility_off';
            }
        });

        // Enter key support
        document.addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                const activeElement = document.activeElement;
                if (activeElement.tagName === 'INPUT') {
                    e.preventDefault();
                    if (activeElement.id === 'username') {
                        document.querySelector('#password').focus();
                    } else if (activeElement.id === 'password') {
                        document.querySelector('form').submit();
                    }
                }
            }
        });

        // Remember Me functionality
        const rememberMe = localStorage.getItem('rememberMe');
        if (rememberMe) {
            document.querySelector('#username').value = localStorage.getItem('username') || '';
            document.querySelector('#password').value = localStorage.getItem('password') || '';
            document.querySelector('#rememberMe').checked = true;
        }

        document.querySelector('form').addEventListener('submit', function() {
            if (document.querySelector('#rememberMe').checked) {
                localStorage.setItem('rememberMe', true);
                localStorage.setItem('username', document.querySelector('#username').value);
                localStorage.setItem('password', document.querySelector('#password').value);                
            } else {
                localStorage.removeItem('rememberMe');
                localStorage.removeItem('username');
                localStorage.removeItem('password');
            }
        });

        // Add logout animation function
        function showLogoutAnimation() {
            const overlay = document.querySelector('.logout-overlay'); // Changed selector
            const logoutMessage = document.querySelector('.logout-message');
            const mainContent = document.querySelector('.main-content');
            
            // Ensure content stays hidden
            mainContent.style.display = 'none';
            
            const messages = [
                "Goodbye! Signing you out safely...",
                "Thank you for using our system!",
                "Have a great day!",
                "See you next time!",
                "Looking forward to your next login!"
            ];
            
            let currentMessage = 0;
            
            overlay.style.display = 'flex';
            setTimeout(() => {
                overlay.classList.add('show');
                initParticles('loading-particles-js');
            }, 10);

            function cycleMessage() {
                logoutMessage.classList.remove('show');
                setTimeout(() => {
                    logoutMessage.textContent = messages[currentMessage];
                    logoutMessage.classList.add('show');
                    currentMessage = (currentMessage + 1) % messages.length;
                }, 500);
            }

            cycleMessage();
            const messageInterval = setInterval(cycleMessage, 1500);

            setTimeout(() => {
                clearInterval(messageInterval);
                window.location.href = 'index.php';
            }, 3000);
        }

        // Check for logout parameter in URL
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('action') === 'logout') {
            showLogoutAnimation();
        }
    </script>
</body>

</html>
