$(document).ready(function () {
    // Model anchor filter
    $('#modelAnchorSelect').change(function () {
        filterTable();
    });

    // Search functionality
    $('#searchInput').on('keyup', function () {
        filterTable();
    });

    // Sorting
    $('.sortable').click(function () {
        const column = $(this).data('column');
        const table = document.getElementById('visitingHistoryTable');
        sortTable(column, table);

        // Update sort icons
        $('.sort-icon').css('transform', 'rotate(0deg)');
        const icon = $(this).find('.sort-icon');
        icon.css('transform', icon.css('transform') === 'rotate(180deg)' ? 'rotate(0deg)' : 'rotate(180deg)');
    });

    // Initialize date inputs with last 30 days
    const today = new Date();
    const thirtyDaysAgo = new Date(today);
    thirtyDaysAgo.setDate(today.getDate() - 30);

    $('#endDate').val(today.toISOString().split('T')[0]);
    $('#startDate').val(thirtyDaysAgo.toISOString().split('T')[0]);

    // Initialize charts
    initializeCharts();

    // Form submit handler
    $('#chartFiltersForm').on('submit', function (e) {
        e.preventDefault();
        updateCharts();
    });

    // Add event listeners for filters
    $('#searchInput').on('keyup', filterTable);
    $('#modelAnchorSelect').on('change', filterTable);

    // Initialize tooltips
    $('[data-bs-toggle="tooltip"]').tooltip();
});

function filterTable() {
    const searchText = $('#searchInput').val().toLowerCase();
    const selectedAnchor = $('#modelAnchorSelect').val();

    $('#visitingHistoryList tr').each(function () {
        const row = $(this);
        const modelAnchor = row.find('td:eq(2)').text().trim();
        const rowText = row.text().toLowerCase();

        const matchesSearch = searchText === '' || rowText.includes(searchText);
        const matchesAnchor = selectedAnchor === 'all' || modelAnchor === selectedAnchor;

        row.toggle(matchesSearch && matchesAnchor);
    });
}

function sortTable(column, table) {
    const rows = Array.from(table.tBodies[0].rows);
    const direction = table.dataset.sortDirection === 'asc' ? -1 : 1;

    // Sort the rows
    rows.sort((a, b) => {
        const aCol = a.cells[column].textContent.trim();
        const bCol = b.cells[column].textContent.trim();

        if (isDate(aCol) && isDate(bCol)) {
            return direction * (new Date(aCol) - new Date(bCol));
        }
        return direction * aCol.localeCompare(bCol);
    });

    // Remove existing rows
    while (table.tBodies[0].firstChild) {
        table.tBodies[0].removeChild(table.tBodies[0].firstChild);
    }

    // Add sorted rows
    table.tBodies[0].append(...rows);

    // Toggle direction
    table.dataset.sortDirection = direction === 1 ? 'asc' : 'desc';
}

function isDate(date) {
    return !isNaN(Date.parse(date));
}

function refreshTable() {
    const startDate = document.getElementById('tableStartDate').value;
    const endDate = document.getElementById('tableEndDate').value;
    const modelAnchorId = document.getElementById('modelAnchorSelect').value;

    fetch(`http://localhost:8000/php/Tool/getFilteredVisitHistory.php?startDate=${startDate}&endDate=${endDate}&modelAnchorId=${modelAnchorId}`)
        .then(response => response.json())
        .then(data => {
            const tbody = document.getElementById('visitingHistoryList');
            tbody.innerHTML = '';

            data.forEach(record => {
                const row = document.createElement('tr');
                row.innerHTML = `
                    <td class="text-center">${record.recordId}</td>
                    <!--<td class="text-center">${record.userId}</td>-->
                    <td>${record.location}</td>
                    <td class="text-center">${record.visitDate}</td>
                    <td class="text-center">${record.visitTime}</td>
                `;
                tbody.appendChild(row);
            });
        })
        .catch(error => console.error('Error:', error));
}

// Add event listeners for filter controls
document.getElementById('tableStartDate').addEventListener('change', refreshTable);
document.getElementById('tableEndDate').addEventListener('change', refreshTable);
document.getElementById('modelAnchorSelect').addEventListener('change', refreshTable);

// Set default end date to today
document.getElementById('tableEndDate').valueAsDate = new Date();

// Initial table load
refreshTable();

let visitsByDateChart, visitsByTimeChart;

function initializeCharts() {
    // Initialize visitsByDateChart
    visitsByDateChart = new Chart(document.getElementById('visitsByDateChart'), {
        type: 'line',
        data: {datasets: []},
        options: {
            responsive: true,
            plugins: {
                title: {
                    display: true,
                    text: 'Visit Trends'
                },
                legend: {
                    position: 'bottom'
                }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: {stepSize: 1}
                },
                x: {
                    grid: {display: false}
                }
            }
        }
    });

    // Initialize visitsByTimeChart
    visitsByTimeChart = new Chart(document.getElementById('visitsByTimeChart'), {
        type: 'bar',
        data: {datasets: []},
        options: {
            responsive: true,
            plugins: {
                title: {
                    display: true,
                    text: 'Visits Distribution by Hour'
                },
                legend: {
                    position: 'bottom'
                }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: {stepSize: 1}
                },
                x: {
                    grid: {display: false}
                }
            }
        }
    });

    updateCharts();
}

function updateCharts() {
    const modelAnchor = $('#chartModelAnchorSelect').val();
    const startDate = $('#startDate').val();
    const endDate = $('#endDate').val();

    // Validate dates
    if (!startDate || !endDate) {
        alert('Please select both start and end dates');
        return;
    }

    if (new Date(startDate) > new Date(endDate)) {
        alert('Start date cannot be later than end date');
        return;
    }

    // Show loading state
    $('#visitsByDateChart, #visitsByTimeChart').css('opacity', '0.5');

    $.get('http://localhost:8000/php/Tool/getChartData.php', {
        modelAnchor: modelAnchor,
        startDate: startDate,
        endDate: endDate
    }, function (data) {
        if (data.dateData.labels.length === 0) {
            alert('No data found for the selected period');
        }
        updateDateChart(data.dateData);
        updateTimeChart(data.timeData);
        $('#visitsByDateChart, #visitsByTimeChart').css('opacity', '1');
    }).fail(function () {
        alert('Error fetching data');
        $('#visitsByDateChart, #visitsByTimeChart').css('opacity', '1');
    });
}

function updateDateChart(data) {
    visitsByDateChart.data = {
        labels: data.labels,
        datasets: [{
            label: 'Total Visits',
            data: data.visits,
            backgroundColor: 'rgba(107, 115, 255, 0.2)',
            borderColor: 'rgba(107, 115, 255, 1)',
            borderWidth: 1,
            tension: 0.4
        },
            {
                label: 'Unique Users',
                data: data.uniqueUsers,
                backgroundColor: 'rgba(255, 99, 132, 0.2)',
                borderColor: 'rgba(255, 99, 132, 1)',
                borderWidth: 1,
                tension: 0.4
            }]
    };
    visitsByDateChart.update();
}

function updateTimeChart(data) {
    visitsByTimeChart.data = {
        labels: data.labels,
        datasets: [{
            label: 'Visits by Hour',
            data: data.visits,
            backgroundColor: 'rgba(255, 99, 132, 0.2)',
            borderColor: 'rgba(255, 99, 132, 1)',
            borderWidth: 1
        }]
    };
    visitsByTimeChart.update();
}

function resetFilters() {
    const today = new Date();
    const thirtyDaysAgo = new Date(today);
    thirtyDaysAgo.setDate(today.getDate() - 30);

    $('#chartModelAnchorSelect').val('all');
    $('#endDate').val(today.toISOString().split('T')[0]);
    $('#startDate').val(thirtyDaysAgo.toISOString().split('T')[0]);

    updateCharts();
}