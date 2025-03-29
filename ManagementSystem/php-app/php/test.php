<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>USDZ to GLB Converter</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
        }
        input[type="text"], input[type="file"] {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
        }
        button {
            padding: 10px 15px;
            background-color: #4CAF50;
            color: white;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background-color: #45a049;
        }
        #result {
            margin-top: 20px;
            padding: 10px;
            border: 1px solid #ddd;
            display: none;
        }
        .success {
            color: green;
        }
        .error {
            color: red;
        }
        .loading {
            display: none;
            margin-top: 10px;
        }
    </style>
</head>
<body>
    <h1>USDZ to GLB File Converter</h1>
    
    <form id="conversionForm">
        <div class="form-group">
            <label for="file">Upload a USDZ file:</label>
            <input type="file" name="file" id="file" accept=".usdz" required>
        </div>
        
        <div class="form-group">
            <label for="outputFileName">Output File Name (without extension):</label>
            <input type="text" name="outputFileName" id="outputFileName" placeholder="Enter desired output file name">
        </div>
        
        <button type="submit">Convert to GLB</button>
    </form>
    
    <div id="loading" class="loading">
        Converting... Please wait...
    </div>
    
    <div id="result"></div>

    <script>
        document.getElementById('conversionForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const fileInput = document.getElementById('file');
            const outputFileName = document.getElementById('outputFileName').value;
            const resultDiv = document.getElementById('result');
            const loadingDiv = document.getElementById('loading');
            
            if (!fileInput.files[0]) {
                resultDiv.innerHTML = '<p class="error">Please select a file.</p>';
                resultDiv.style.display = 'block';
                return;
            }
            
            // Create form data
            const formData = new FormData();
            formData.append('file', fileInput.files[0]);
            if (outputFileName) {
                formData.append('outputFileName', outputFileName);
            }
            
            // Show loading indicator
            loadingDiv.style.display = 'block';
            resultDiv.style.display = 'none';
            
            // Send the request to the API
            fetch('Tool/modelConversionTool.php', {
                method: 'POST',
                body: formData
            })
            .then(response => response.json())
            .then(data => {
                loadingDiv.style.display = 'none';
                resultDiv.style.display = 'block';
                
                if (data.success) {
                    resultDiv.innerHTML = `
                        <p class="success">${data.message}</p>
                        <p>File saved as: ${data.fileName}</p>
                        <p>Full path: ${data.filePath}</p>
                    `;
                } else {
                    resultDiv.innerHTML = `<p class="error">${data.message}</p>`;
                }
            })
            .catch(error => {
                loadingDiv.style.display = 'none';
                resultDiv.style.display = 'block';
                resultDiv.innerHTML = `<p class="error">Error: ${error.message}</p>`;
            });
        });
    </script>
</body>
</html>