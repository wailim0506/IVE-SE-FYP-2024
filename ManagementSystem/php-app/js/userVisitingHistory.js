$(document).ready(function () {
    $('#modelAnchorSelect').change(function () {
        var id = $(this).val();
        window.location.href = `../php/userVisitingHistory.php?id=${id}`;
    });
});