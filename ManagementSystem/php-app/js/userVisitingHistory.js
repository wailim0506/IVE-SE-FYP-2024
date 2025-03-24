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
        data: { datasets: [] },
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
                    ticks: { stepSize: 1 }
                },
                x: {
                    grid: { display: false }
                }
            }
        }
    });

    // Initialize visitsByTimeChart
    visitsByTimeChart = new Chart(document.getElementById('visitsByTimeChart'), {
        type: 'bar',
        data: { datasets: [] },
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
                    ticks: { stepSize: 1 }
                },
                x: {
                    grid: { display: false }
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

function analyzeTableData() {
    const startDate = document.getElementById('tableStartDate').value;
    const endDate = document.getElementById('tableEndDate').value;
    const modelAnchorId = document.getElementById('modelAnchorSelect').value;
    const modelAnchorText = document.getElementById('modelAnchorSelect').options[document.getElementById('modelAnchorSelect').selectedIndex].text;
    if (modelAnchorId === 'all') {
        alert("Please select a specific model location for analysis.");
        return;
    }

    // Gather currently visible table data
    const tableData = [];
    const rows = document.querySelectorAll('#visitingHistoryList tr');

    rows.forEach(row => {
        if (row.style.display !== 'none') {
            const cells = row.querySelectorAll('td');
            tableData.push({
                'RecordID': cells[0].textContent,
                'ModelLocation': cells[1].textContent,
                'VisitDate': cells[2].textContent,
                'VisitTime': cells[3].textContent
            });
        }
    });

    if (tableData.length === 0) {
        alert('No data available to analyze. Please adjust your filters.');
        return;
    }

    // Show the modal with loading indicator
    const analysisModal = new bootstrap.Modal(document.getElementById('analysisModal'));
    analysisModal.show();

    document.getElementById('loadingAnalysis').classList.remove('d-none');
    document.getElementById('analysisResult').classList.add('d-none');

    // Prepare data for the AI analysis
    const filterDescription = `
    - Date range: ${startDate || 'Not specified'} to ${endDate || 'Today'}
    - Location: ${modelAnchorId === 'all' ? 'All locations' : modelAnchorText}
    `;

    // Create a message for the AI to analyze
    let dataTable = '';
    tableData.forEach((record, index) => {
        dataTable += `${index + 1}. Location: ${record.ModelLocation}, Date: ${record.VisitDate}, Time: ${record.VisitTime}\n`;
    });

    const promptMessage = `As a data analyst, please analyze the following user visit history data for a geospatial AR application. 
    
    FILTER CRITERIA:
    ${filterDescription}
    
    DATASET (${tableData.length} records):
    ${dataTable}
    
    Please provide an analysis with these sections:
    1. SUMMARY: A brief overview of the data (number of visits, date range, locations)
    2. PATTERNS: Identify any patterns in visit times, dates, or locations
    3. INSIGHTS: Provide 2-3 key insights about user behavior or preferences
    4. RECOMMENDATIONS: Suggest 1-2 actionable recommendations based on this data
    
    Format your response in clear, concise paragraphs without using markdown formatting.`;

    // Define API endpoints
    const api1Url = 'http://localhost:8000/php/Tool/deepseek_api.php';
    const api2Url = 'http://localhost:8000/php/Tool/backUp_ai_api.php';

    // Configure payloads for both APIs
    const api1Payload = {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
            messages: [
                { role: 'user', content: promptMessage }
            ],
            temperature: 1.0
        })
    };

    const api2Payload = {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            message: promptMessage
        })
    };

    // First try with DeepSeek API
    fetch(api1Url, api1Payload)
        .then(response => {
            if (!response.ok) {
                throw new Error('DeepSeek API request failed');
            }
            return response.json();
        })
        .then(data => {
            displayAnalysisResult(data.response);
            console.log("DeepSeek API used successfully");
            console.log("Temperture: 1.0");
        })
        .catch(error => {
            console.error('DeepSeek API error:', error);
            console.log('Attempting Backup API...');

            // Fall back to the backup API
            fetch(api2Url, api2Payload)
                .then(response => {
                    if (!response.ok) {
                        throw new Error('Backup API request failed');
                    }
                    return response.json();
                })
                .then(data => {
                    displayAnalysisResult(data.response);
                    console.log("Backup API used successfully");
                })
                .catch(backupError => {
                    console.error('Backup API error:', backupError);
                    document.getElementById('loadingAnalysis').classList.add('d-none');
                    document.getElementById('analysisResult').innerHTML = `
                        <div class="alert alert-danger">
                            <h4>Error</h4>
                            <p>Failed to analyze data with both APIs. Please try again later.</p>
                            <p>Error details: Both primary and backup AI services are unavailable.</p>
                        </div>
                    `;
                    document.getElementById('analysisResult').classList.remove('d-none');
                });
        });
}

// Helper function to display analysis results
function displayAnalysisResult(responseText) {
    document.getElementById('loadingAnalysis').classList.add('d-none');
    const resultElement = document.getElementById('analysisResult');

    // Basic HTML escaping
    const escapeHtml = (text) => {
        return text
            .replace(/&/g, "&amp;")
            .replace(/</g, "&lt;")
            .replace(/>/g, "&gt;");
    };

    // Simple plain text display with paragraph breaks
    let htmlContent = '<div class="analysis-content p-3">';

    // Split by section headers and apply minimal formatting
    let content = escapeHtml(responseText);
    content = content
        // Add section headers
        .replace(/SUMMARY:/g, '<h5 class="mt-3">Summary</h5>')
        .replace(/PATTERNS:/g, '<h5 class="mt-4">Patterns</h5>')
        .replace(/INSIGHTS:/g, '<h5 class="mt-4">Insights</h5>')
        .replace(/RECOMMENDATIONS:/g, '<h5 class="mt-4">Recommendations</h5>')
        // Convert line breaks to paragraphs
        .replace(/\n\n/g, '</p><p class="mb-2">')
        .replace(/\n/g, '<br>');

    // Wrap in paragraphs
    htmlContent += '<p class="mb-2">' + content + '</p>';
    htmlContent += '</div>';

    // Apply the formatted content
    resultElement.innerHTML = htmlContent;
    resultElement.classList.remove('d-none');
}

// Function to export filtered data to PDF
function exportToPDF() {
    const startDate = document.getElementById('tableStartDate').value || 'Not specified';
    const endDate = document.getElementById('tableEndDate').value || 'Today';
    const modelAnchorId = document.getElementById('modelAnchorSelect').value;
    const modelAnchorText = document.getElementById('modelAnchorSelect').options[document.getElementById('modelAnchorSelect').selectedIndex].text;

    // Get the current visible rows from the table
    const rows = document.querySelectorAll('#visitingHistoryList tr');
    const visibleRows = Array.from(rows).filter(row => row.style.display !== 'none');

    if (visibleRows.length === 0) {
        alert('No data available to export. Please adjust your filters.');
        return;
    }

    // Initialize jsPDF
    const { jsPDF } = window.jspdf;
    const doc = new jsPDF();

    // Add title
    doc.setFontSize(18);
    doc.setTextColor(0, 51, 102);
    doc.text('AR Geospatial Visiting History Report', 14, 22);

    // Add filter information
    doc.setFontSize(11);
    doc.setTextColor(0, 0, 0);
    doc.text(`Report generated on: ${new Date().toLocaleString()}`, 14, 30);
    doc.text(`Date range: ${startDate} to ${endDate}`, 14, 36);
    doc.text(`Location: ${modelAnchorId === 'all' ? 'All locations' : modelAnchorText}`, 14, 42);
    doc.text(`Total records: ${visibleRows.length}`, 14, 48);

    // Prepare table data
    const tableData = [];
    visibleRows.forEach(row => {
        const cells = row.querySelectorAll('td');
        tableData.push([
            cells[0].textContent, // Record ID
            cells[1].textContent, // Model Location
            cells[2].textContent, // Visit Date
            cells[3].textContent, // Visit Time
        ]);
    });

    // Add table to PDF
    doc.autoTable({
        startY: 55,
        head: [['Record ID', 'Model Location', 'Visit Date', 'Visit Time']],
        body: tableData,
        theme: 'grid',
        headStyles: {
            fillColor: [0, 51, 102],
            textColor: [255, 255, 255],
            fontStyle: 'bold'
        },
        alternateRowStyles: {
            fillColor: [240, 240, 240]
        },
        styles: {
            cellPadding: 3,
            fontSize: 10
        }
    });

    // Add footer
    const pageCount = doc.internal.getNumberOfPages();
    for (let i = 1; i <= pageCount; i++) {
        doc.setPage(i);
        doc.setFontSize(10);
        doc.setTextColor(100, 100, 100);
        doc.text(
            `Page ${i} of ${pageCount} - AR Geospatial Management System`,
            doc.internal.pageSize.getWidth() / 2,
            doc.internal.pageSize.getHeight() - 10,
            { align: 'center' }
        );
    }

    // Save the PDF
    doc.save(`Visit_History_${new Date().toISOString().slice(0, 10)}.pdf`);
}

function exportToExcel() {
    const startDate = document.getElementById('tableStartDate').value || 'Not specified';
    const endDate = document.getElementById('tableEndDate').value || 'Today';
    const modelAnchorId = document.getElementById('modelAnchorSelect').value;
    const modelAnchorText = document.getElementById('modelAnchorSelect').options[document.getElementById('modelAnchorSelect').selectedIndex].text;

    // Get the current visible rows from the table
    const rows = document.querySelectorAll('#visitingHistoryList tr');
    const visibleRows = Array.from(rows).filter(row => row.style.display !== 'none');

    if (visibleRows.length === 0) {
        alert('No data available to export. Please adjust your filters.');
        return;
    }

    // Prepare data for Excel
    const excelData = [
        ['AR Geospatial Visiting History Report'],
        [''],
        ['Report generated on:', new Date().toLocaleString()],
        ['Date range:', `${startDate} to ${endDate}`],
        ['Location:', modelAnchorId === 'all' ? 'All locations' : modelAnchorText],
        ['Total records:', visibleRows.length.toString()],
        [''],
        ['Record ID', 'Model Location', 'Visit Date', 'Visit Time'] // Header row
    ];

    // Add data rows
    visibleRows.forEach(row => {
        const cells = row.querySelectorAll('td');
        excelData.push([
            cells[0].textContent, // Record ID
            cells[1].textContent, // Model Location
            cells[2].textContent, // Visit Date
            cells[3].textContent  // Visit Time
        ]);
    });

    // Create worksheet and workbook
    const ws = XLSX.utils.aoa_to_sheet(excelData);
    const wb = XLSX.utils.book_new();

    // Set column widths
    const cols = [
        { wch: 12 },  // Record ID width
        { wch: 40 },  // Model Location width
        { wch: 15 },  // Visit Date width
        { wch: 15 }   // Visit Time width
    ];
    ws['!cols'] = cols;

    // Style the header row (row 8 in our data structure)
    for (let i = 0; i < 4; i++) {
        const cellRef = XLSX.utils.encode_cell({ r: 7, c: i });
        if (!ws[cellRef]) ws[cellRef] = {};
        ws[cellRef].s = { font: { bold: true } };
    }

    // Add the worksheet to the workbook
    XLSX.utils.book_append_sheet(wb, ws, 'Visit History');

    // Generate Excel file and trigger download
    XLSX.writeFile(wb, `Visit_History_${new Date().toISOString().slice(0, 10)}.xlsx`);
}