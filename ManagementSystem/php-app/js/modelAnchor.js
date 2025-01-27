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
        var latLong = $(this).parent().siblings('.latlong').text().split(',');
        // Instead of reinitializing the map, use the existing map instance
        if (map3d) {
            const flyToCamera = {
                center: {
                    lat: parseFloat(latLong[0]),
                    lng: parseFloat(latLong[1]),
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