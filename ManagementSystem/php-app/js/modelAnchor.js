let map3d; // Global variable to store map instance

function openEditModal() {
    // Get all data from the table row
    const row = $(this).closest('tr');
    const id = row.find('.id').text();
    const mId = row.find('[data-modelId]').attr('data-modelId');
    const [lat, lng, alt] = row.find('.latlong').text().split(', ');

    // Populate form fields
    $('#editRecordID').val(id);
    $('#editArContent').val(mId);
    $('#editLatitude').val(lat);
    $('#editLongitude').val(lng);
    $('#editAltitude').val(alt);
}

$(document).ready(function () {
    $('.delBtn').click(function () {
        var id = $(this).parent().siblings('.id').text();
        if (confirm(`Are you sure you want to delete this model's anchor (ID: ${id})?`)) {
            window.location.href = `../php/modelAnchor.php?del=${id}`;
        }
    });

    $('.editBtn').click(openEditModal);

    $('.reviewBtn').click(function () {
        var id = $(this).closest('tr').find('.id').text();
        window.location.href = `review.php?anchorId=${id}`;
    });

    $('.viewBtn').click(function () {
        var row = $(this).closest('tr');
        var lat = row.find('.latlong').attr('data-lat');
        var lng = row.find('.latlong').attr('data-lng');

        // Ensure we have valid coordinates and map instance
        if (map3d && lat && lng) {
            const flyToCamera = {
                center: {
                    lat: parseFloat(lat),
                    lng: parseFloat(lng),
                    altitude: 0
                },
                tilt: 50.5,
                range: 400
            };

            map3d.flyCameraTo({
                endCamera: flyToCamera,
                durationMillis: 2000,
            });
        }
    });
});

// Make map3d accessible globally
window.map3d = map3d;