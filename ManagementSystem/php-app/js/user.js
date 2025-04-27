$(document).ready(function () {
    $('.editBtn').click(function () {
        var row = $(this).closest('tr');
        var name = row.find('.name').text();
        var email = row.find('.email').text();
        var date = row.find('.date').text();
        var id = row.find('.id').text();

        $('#editUserName').val(name);
        $('#editUserID').val(id);
        $('#editUserEmail').val(email);
        $('#editJoinDate').val(date);
    });

    $('.delBtn').click(function () {
        var id = $(this).closest('tr').find('.id').text();
        if (confirm(`Are you sure you want to delete this user (ID: ${id})?`)) {
            window.location.href = `../php/user.php?del=${id}`;
        }
    });

    $('#userStatusFilter').change(function () {
        var status = $(this).val();
        window.location.href = `../php/user.php?status=${status}`;
    });
});