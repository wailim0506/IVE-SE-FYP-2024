function openEditModal() {
    var name = $(this).parent().siblings('.name').text();
    var email = $(this).parent().siblings('.email').text();
    var date = $(this).parent().siblings('.date').text();
    var id = $(this).parent().siblings('.id').text();

    $('#editUserName').val(name);
    $('#editUserID').val(id);
    $('#editUserEmail').val(email);
    $('#editJoinDate').val(date);
}

$(document).ready(function () {
    $('.delBtn').click(function () {
        var id = $(this).parent().siblings('.id').text();
        if (confirm(`Are you sure you want to delete this user (ID: ${id})?`)) {
            window.location.href = `../php/user.php?del=${id}`;
        }
    });

    $('.editBtn').click(openEditModal);

    $('#userStatusFilter').change(function () {
        var status = $(this).val();
        window.location.href = `../php/user.php?status=${status}`;
    });
});