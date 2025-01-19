function openEditModal() {
    var id = $(this).closest('tr').find('.id').text();
    var name = $(this).closest('tr').find('.name').text();
    var lat = parseFloat($(this).closest('tr').find('.lat').text());
    var long = parseFloat($(this).closest('tr').find('.long').text());
    var alt = parseFloat($(this).closest('tr').find('.alt').text());
    $('#editLatitude').val(lat);
    $('#editLongitude').val(long);
    $('#editAltitude').val(alt);
    $('#editID').val(id);
    $('#editName').val(name);
}

$(document).ready(function () {
    $('.delBtn').click(function () {
        var id = $(this).parent().siblings('.id').text();
        if (confirm(`Are you sure you want to delete this anchor (ID: ${id})?`)) {
            window.location.href = `../php/anchor.php?del=${id}`;
        };
    });

    $('.editBtn').click(openEditModal);

});
