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

// Function to create and display loading modal
function showLoadingModal() {
    // Create modal container if it doesn't exist
    if (!$('#loadingModal').length) {
        const modalHTML = `
            <div id="loadingModal" class="loading-modal">
                <div class="loading-content">
                    <div class="loading-spinner"></div>
                    <p>Converting to Audio...</p>
                </div>
            </div>
        `;
        $('body').append(modalHTML);

        // Add CSS styles
        const modalStyle = `
            <style>
                .loading-modal {
                    display: none;
                    position: fixed;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background-color: rgba(0, 0, 0, 0.5);
                    z-index: 9999;
                    justify-content: center;
                    align-items: center;
                }
                .loading-content {
                    background-color: white;
                    padding: 20px;
                    border-radius: 5px;
                    text-align: center;
                    box-shadow: 0 0 10px rgba(0, 0, 0, 0.3);
                }
                .loading-spinner {
                    border: 5px solid #f3f3f3;
                    border-top: 5px solid #3498db;
                    border-radius: 50%;
                    width: 50px;
                    height: 50px;
                    animation: spin 2s linear infinite;
                    margin: 0 auto 15px;
                }
                @keyframes spin {
                    0% { transform: rotate(0deg); }
                    100% { transform: rotate(360deg); }
                }
            </style>
        `;
        $('head').append(modalStyle);
    }

    // Show the modal
    $('#loadingModal').css('display', 'flex');
}

// Function to hide loading modal
function hideLoadingModal() {
    $('#loadingModal').css('display', 'none');
}

$(document).ready(function () {
    $('#image').on('change', function () {
        var fileNames = $.map(this.files, function (file) {
            return file.name;
        }).join(', ');
        $('#fileNames').text(`Selected File: ${fileNames}`);
    });

    $('#convertToAudioBtn').on('click', function () {
        var descContent = localStorage.getItem('desc');
        var placeName = localStorage.getItem('placeName');
        var id = localStorage.getItem('hotSpotID');

        // Show loading modal before making the request
        showLoadingModal();

        fetch(`http://localhost:8000/php/Tool/textToSpeech.php?text=${descContent}&placeName=${placeName}&id=${id}`, {
            method: 'GET',
        })
            .then(response => response.text())
            .then(data => {
                // Hide loading modal and ensure it's properly removed
                hideLoadingModal();

                // Force browser to process UI updates before showing confirmation
                setTimeout(() => {
                    console.log(data);
                    if (confirm("Saved to Audio!\nProceed to Audio Page?")) {
                        window.location.href = `audio.php?placeName=${placeName}`;
                    }
                }, 50); // Small delay to ensure modal is gone
            })
            .catch(error => {
                // Hide loading modal in case of error
                hideLoadingModal();

                console.error('Error:', error);
                alert("An error occurred during conversion.");
            });
    });

});