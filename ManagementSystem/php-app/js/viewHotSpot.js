function delImage(coverImage, id, fileName) {
    if (coverImage == fileName) {
        alert(`${coverImage} is the cover image. \nPlease change the cover image before deleting it.`);
    } else {
        if (confirm(`Are you sure you want to delete ${fileName}?`)) {
            window.location.href = `viewHotSpot.php?id=${id}&del=` + fileName;
        }
    }
}

function setAsCoverImage(coverImage, id, fileName) {
    if (coverImage == fileName) {
        alert(`${coverImage} is already the cover image.`);
        return;
    } else {
        window.location.href = `viewHotSpot.php?id=${id}&setCover=` + fileName;
    }
}

$(document).ready(function () {
    $('#image').on('change', function () {
        var fileNames = $.map(this.files, function (file) {
            return file.name;
        }).join(', ');
        $('#fileNames').text(`Selected File: ${fileNames}`);
    });
});