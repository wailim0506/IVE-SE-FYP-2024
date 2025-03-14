function openEditModal() {
    var id = $(this).closest('tr').find('.id').text();
    var name = $(this).closest('tr').find('.name').text();
    var location = $(this).closest('tr').find('.location').text();
    $('#editID').val(id);
    $('#editLocation').val(location);
    $('#editName').val(name);
}

$(document).ready(function () {
    $('.delBtn').click(function () {
        var id = $(this).closest('tr').find('.id').text();
        if (confirm(`Are you sure you want to delete this place (ID: ${id})?`)) {
            window.location.href = `../php/hotSpot.php?del=${id}`;
        }
        ;
    });

    $('.editBtn').click(openEditModal);

    $('#idFilter').change(function () {
        var id = $(this).val();
        window.location.href = `../php/hotSpot.php?ID=${id}`;
    });

    $('#addImage').on('change', function () {
        var fileNames = $.map(this.files, function (file) {
            return file.name;
        }).join(', ');
        $('#fileNames').text(`Selected File: ${fileNames}`);
    });
});
