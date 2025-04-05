function openEditModal() {
    var row = $(this).closest('tr');
    var name = row.find('.name').text();
    var id = row.find('.id').text();
    var description = row.find('.description').text();
    $('#editName').val(name);
    $('#modelID').val(id);
    $('#editDescription').val(description);
}

$(document).ready(function () {
    $('.editBtn').click(openEditModal);

    $('#addModel').on('change', function () {
        var fileNames = Array.from(this.files).map(file => file.name).join(', ');
        $('#addModelFileNames').text(`Selected File: ${fileNames}`);
    });

    $('#addModel_GLB').on('change', function () {
        var fileNames = Array.from(this.files).map(file => file.name).join(', ');
        $('#addModelFileNames_glb').text(`Selected File: ${fileNames}`);
    });


    $('#addPreview').on('change', function () {
        var fileNames = Array.from(this.files).map(file => file.name).join(', ');
        $('#addImageFileNames').text(`Selected File: ${fileNames}`);
    });

    $('#editModel').on('change', function () {
        var fileNames = Array.from(this.files).map(file => file.name).join(', ');
        $('#editModelFileNames').text(`Selected File: ${fileNames}`);
    });

    $('#editModel_GLB').on('change', function () {
        var fileNames = Array.from(this.files).map(file => file.name).join(', ');
        $('#editModelFileNames_glb').text(`Selected File: ${fileNames}`);
    });

    $('#editPreview').on('change', function () {
        var fileNames = Array.from(this.files).map(file => file.name).join(', ');
        $('#editImageFileNames').text(`Selected File: ${fileNames}`);
    });

    $('.delBtn').click(function () {
        var id = $(this).closest('tr').find('.id').text();
        if (confirm(`Are you sure you want to delete this model (ID: ${id})?\nThe associated anchor points will also be deleted.`)) {
            window.location.href = `../php/model.php?del=${id}`;
        }
    });
});