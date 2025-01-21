function setDarkModePreference() {
    const isDarkMode = $('#darkModeToogle').text() === 'brightness_2';
    $('#html').attr('data-bs-theme', isDarkMode ? 'dark' : 'light');
    $('#darkModeToogle').text(isDarkMode ? 'wb_sunny' : 'brightness_2');
    $('nav').toggleClass('navbar-light navbar-dark bg-light bg-dark');
    $('#home_dashboard a, #viewHotSpot_back').css('color', isDarkMode ? 'white' : 'black');
    localStorage.setItem('darkMode', isDarkMode ? 'Y' : 'N');
}

function loadDarkModePreference() {
    const darkMode = localStorage.getItem('darkMode');
    if (darkMode) {
        const isDarkMode = darkMode === 'Y';
        $('#html').attr('data-bs-theme', isDarkMode ? 'dark' : 'light');
        $('#home_dashboard a, #viewHotSpot_back').css('color', isDarkMode ? 'white' : 'black');
        $('nav').toggleClass('navbar-light navbar-dark bg-light bg-dark', isDarkMode);
        $('#darkModeToogle').text(isDarkMode ? 'wb_sunny' : 'brightness_2');
    }
}

loadDarkModePreference();
$(document).ready(function () {
    var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
    var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl)
    });
    loadDarkModePreference();
    $('#darkModeToogle').click(setDarkModePreference);

    setTimeout(function () {
        var alert = document.querySelector('.alert');
        if (alert) {
            alert.classList.remove('show');
            alert.classList.add('fade');
        }
    }, 2000);
});