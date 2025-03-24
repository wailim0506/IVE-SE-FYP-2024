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
        var id = $(this).closest('tr').find('.id').text();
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

    // Add event listener for model filter
    $('#modelSelect').change(function () {
        const selectedModelId = $(this).val();

        // Fetch filtered data
        $.ajax({
            url: 'http://localhost:8000/php/Tool/getFilteredAnchors.php',
            method: 'GET',
            data: {modelId: selectedModelId},
            success: function (response) {
                // Clear existing table rows
                $('#anchorList').empty();

                // Populate table with filtered data
                response.forEach(function (anchor) {
                    const row = `
                        <tr>
                            <td class="id text-center">${anchor.id}</td>
                            <td class="text-center mId" data-modelId="${anchor.modelId}">${anchor.modelName}</td>
                            <td class="latlong text-center" data-lat="${anchor.latitude}" data-lng="${anchor.longitude}" data-alt="${anchor.altitude}">
                                ${anchor.latitude}, ${anchor.longitude}, ${anchor.altitude}
                            </td>
                            <td class="text-center">
                                <div class="action-buttons">
                                    <button class="btn btn-primary btn-sm me-1 viewBtn">View<i class="material-icons">visibility</i></button>
                                    <button class="btn btn-warning btn-sm me-1 editBtn" onclick="location.href='editModelAnchor.php?id=${anchor.id}'">Edit<i class="material-icons">edit</i></button>
                                    <button class="btn btn-danger btn-sm delBtn">Delete<i class="material-icons">delete</i></button>
                                </div>
                            </td>
                        </tr>
                    `;
                    $('#anchorList').append(row);
                });

                // Reinitialize event handlers for new buttons
                $('.delBtn').click(function () {
                    var id = $(this).closest('tr').find('.id').text();
                    if (confirm(`Are you sure you want to delete this model's anchor (ID: ${id})?`)) {
                        window.location.href = `../php/modelAnchor.php?del=${id}`;
                    }
                });

                $('.editBtn').click(openEditModal);

                $('.viewBtn').click(function () {
                    var row = $(this).closest('tr');
                    var lat = row.find('.latlong').attr('data-lat');
                    var lng = row.find('.latlong').attr('data-lng');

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

                // Update map markers
                init3DMap(false, 22.308942172939737, 114.17449857421508);
            },
            error: function (xhr, status, error) {
                console.error('Error fetching filtered data:', error);
            }
        });
    });
});

// Make map3d accessible globally
window.map3d = map3d;