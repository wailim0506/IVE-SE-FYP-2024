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

    $('#getCoordinateBtn').click(async function () {
        var place = $('#addName').val();

        if (place === '') {
            alert('Please enter a place name');
        } else {
            try {
                const coordinates = await geocodeAddress(place);
                if (coordinates) {
                    $('#addLatitude').val(coordinates.lat);
                    $('#addLongitude').val(coordinates.lon);

                } else {
                    console.log("No results found for the given place.");
                    alert("Please revise the place name.");
                }
            } catch (error) {
                console.error("Error fetching coordinates:", error);
                alert("Please try again.");
            }
        }
    });

    async function geocodeAddress(address) {
        address += ' Hong Kong';
        const url = `https://geocode.maps.co/search?q=${address}&api_key=67d5b4de82adb390148517pahdfb5bd`;

        try {
            const response = await fetch(url);

            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }

            const data = await response.json();
            if (data && data.length > 0) {
                return { lat: data[0]['lat'], lon: data[0]['lon'] };
            } else {
                return null;
            }
        } catch (error) {
            console.error("Fetching error:", error);
            return null;
        }
    }


});
