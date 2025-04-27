function openEditModal() {
    var row = $(this).closest('tr');
    var name = row.find('.name').text();
    var id = row.find('.id').text();
    var description = row.find('.description').text();
    $('#editName').val(name);
    $('#modelID').val(id);
    $('#editDescription').val(description);
}


function validateFileSize(fileInput, fileNamesDivId) {
    const maxSizeBytes = 1000 * 1024 * 1024; // 1000MB in bytes
    const files = fileInput.files;
    let isValid = true;

    if (files.length > 0) {
        for (let i = 0; i < files.length; i++) {
            if (files[i].size > maxSizeBytes) {
                alert(`File "${files[i].name}" exceeds the maximum size of 1000MB. Please select a smaller file.`);
                fileInput.value = '';
                document.getElementById(fileNamesDivId).textContent = '';
                isValid = false;
                break;
            }
        }
    }

    return isValid;
}

$(document).ready(function () {
    $('.editBtn').click(openEditModal);

    $('#addModel').on('change', function () {
        if (validateFileSize(this, 'addModelFileNames')) {
            var fileNames = Array.from(this.files).map(file => file.name).join(', ');
            $('#addModelFileNames').text(`Selected File: ${fileNames}`);
        }
    });

    $('#addModel_GLB').on('change', function () {
        if (validateFileSize(this, 'addModelFileNames_glb')) {
            var fileNames = Array.from(this.files).map(file => file.name).join(', ');
            $('#addModelFileNames_glb').text(`Selected File: ${fileNames}`);
        }
    });

    $('#addPreview').on('change', function () {
        if (validateFileSize(this, 'addImageFileNames')) {
            var fileNames = Array.from(this.files).map(file => file.name).join(', ');
            $('#addImageFileNames').text(`Selected File: ${fileNames}`);
        }
    });

    $('#editModel').on('change', function () {
        if (validateFileSize(this, 'editModelFileNames')) {
            var fileNames = Array.from(this.files).map(file => file.name).join(', ');
            $('#editModelFileNames').text(`Selected File: ${fileNames}`);
        }
    });

    $('#editModel_GLB').on('change', function () {
        if (validateFileSize(this, 'editModelFileNames_glb')) {
            var fileNames = Array.from(this.files).map(file => file.name).join(', ');
            $('#editModelFileNames_glb').text(`Selected File: ${fileNames}`);
        }
    });

    $('#editPreview').on('change', function () {
        if (validateFileSize(this, 'editImageFileNames')) {
            var fileNames = Array.from(this.files).map(file => file.name).join(', ');
            $('#editImageFileNames').text(`Selected File: ${fileNames}`);
        }
    });

    $('.delBtn').click(function () {
        var id = $(this).closest('tr').find('.id').text();
        if (confirm(`Are you sure you want to delete this model (ID: ${id})?\nThe associated anchor points will also be deleted.`)) {
            window.location.href = `../php/model.php?del=${id}`;
        }
    });
});
