function openEditModal() {
    var row = $(this).closest('tr');
    var audioId = row.find('td:first').text();
    var title = row.find('td:nth-child(2)').text();
    var description = row.find('td').data('description') || '';

    $('#editAudioID').val(audioId);
    $('#editAudioTitle').val(title);
    $('#editAudioDescription').val(description);
}

$(document).ready(function () {
    // Edit button click handler
    $('.editBtn').click(openEditModal);

    // File input change handlers
    $('#audioFile').on('change', function () {
        var fileNames = Array.from(this.files).map(file => file.name).join(', ');
        $(this).next('.form-text').text(`Selected File: ${fileNames}`);
    });

    // Delete button click handler
    $('.delBtn').click(function () {
        var row = $(this).closest('tr');
        var audioId = row.find('td:first').text();
        var title = row.find('td:nth-child(2)').text();

        if (confirm(`Are you sure you want to delete audio "${title}" (ID: ${audioId})?`)) {
            window.location.href = `audio.php?del=${audioId}`;
        }
    });

    // Audio filter handler
    $('#audioFilter').change(function () {
        var status = $(this).val();
        // Implement filtering logic here
        // You might want to add a data-status attribute to your table rows
        if (status === 'all') {
            $('#audioList tr').show();
        } else {
            $('#audioList tr').hide();
            $(`#audioList tr[data-status="${status}"]`).show();
        }
    });
});
