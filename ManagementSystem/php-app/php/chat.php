<!-- Frontend (index.html) -->
<!DOCTYPE html>
<html>
<head>
    <title>AI Chat Interface</title>
    <style>
        .chat-container { max-width: 800px; margin: 0 auto; }
        .message { margin: 10px; padding: 10px; border-radius: 5px; }
        .user { background: #e3f2fd; text-align: right; }
        .assistant { background: #f5f5f5; }
    </style>
</head>
<body>
    <div class="chat-container">
        <div id="chat-history"></div>
        <form id="chat-form">
            <input type="text" id="user-input" placeholder="Type your message">
            <button type="submit">Send</button>
        </form>
    </div>

    <script>
    document.getElementById('chat-form').addEventListener('submit', async (e) => {
        e.preventDefault();
        const input = document.getElementById('user-input');
        const message = input.value.trim();
        
        if (!message) return;

        // Add user message to chat
        displayMessage('user', message);
        
        try {
            const response = await fetch('backend.php', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({ message: message })
            });
            
            const data = await response.json();
            displayMessage('assistant', data.response);
            
        } catch (error) {
            console.error('Error:', error);
            displayMessage('system', 'Error communicating with AI');
        }
        
        input.value = '';
    });

    function displayMessage(role, text) {
        const div = document.createElement('div');
        div.className = `message ${role}`;
        div.textContent = text;
        document.getElementById('chat-history').appendChild(div);
    }
    </script>
</body>
</html>
