function openEditModal() {
    var id = $(this).parent().siblings('.id').text();
    var mId = $(this).parent().siblings('.mId').text();
    $('#editRecordID').val(id);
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
});