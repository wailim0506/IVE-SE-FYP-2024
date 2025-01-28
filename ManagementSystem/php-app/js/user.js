$(document).ready(function () {
    // Click handler for edit button
    $('.editBtn').click(function () {
        // Get the parent row and find the data
        var row = $(this).closest('tr');
        var name = row.find('.name').text();
        var email = row.find('.email').text();
        var date = row.find('.date').text();
        var id = row.find('.id').text();

        // Populate the modal fields
        $('#editUserName').val(name);
        $('#editUserID').val(id);
        $('#editUserEmail').val(email);
        $('#editJoinDate').val(date);
    });

    // Delete button handler
    $('.delBtn').click(function () {
        var id = $(this).closest('tr').find('.id').text();
        if (confirm(`Are you sure you want to delete this user (ID: ${id})?`)) {
            window.location.href = `../php/user.php?del=${id}`;
        }
    });

    // Status filter handler
    $('#userStatusFilter').change(function () {
        var status = $(this).val();
        window.location.href = `../php/user.php?status=${status}`;
    });
});