<?php
session_start();
// Removed the form handling PHP code since we'll handle via AJAX
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AI Chat (No Refresh)</title>
    <style>
        /* Keep existing styles */
        .loading { opacity: 0.6; position: relative; }
        .loading::after {
            content: "⏳";
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            animation: spin 1s linear infinite;
        }
        @keyframes spin {
            to { transform: translateY(-50%) rotate(360deg); }
        }
    </style>
</head>
<body>
    <div class="chat-container">
        <h1>AI Chat</h1>
        <div class="chat-messages" id="chatMessages">
            <?php if (!empty($_SESSION['chat_messages'])): ?>
                <?php foreach ($_SESSION['chat_messages'] as $message): ?>
                    <div class="message <?= $message['role'] === 'user' ? 'user-message' : 'ai-message' ?>">
                        <strong><?= ucfirst($message['role']) ?>:</strong>
                        <p><?= nl2br(htmlspecialchars($message['content'])) ?></p>
                    </div>
                <?php endforeach; ?>
            <?php else: ?>
                <p>Start a conversation with the AI!</p>
            <?php endif; ?>
        </div>
        
        <form id="chatForm" class="chat-form">
            <input type="text" id="messageInput" placeholder="Type your message..." required>
            <button type="submit">Send</button>
            <button type="button" id="clearButton">Clear History</button>
        </form>
    </div>

    <script>
        const chatMessages = document.getElementById('chatMessages');
        const chatForm = document.getElementById('chatForm');
        const messageInput = document.getElementById('messageInput');
        const clearButton = document.getElementById('clearButton');

        // Load messages from sessionStorage on page load
        let messages = JSON.parse(sessionStorage.getItem('chat_messages')) || <?= json_encode($_SESSION['chat_messages'] ?? []) ?>;

        // Initial render
        renderMessages();

        chatForm.onsubmit = async (e) => {
            e.preventDefault();
            const userMessage = messageInput.value.trim();
            if (!userMessage) return;

            // Add user message
            addMessage('user', userMessage);
            messageInput.value = '';
            
            try {
                chatForm.querySelector('button').classList.add('loading');
                
                // Send directly to Node.js API
                const response = await fetch('http://localhost:3000/api/chat', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({
                        messages: [
                            ...messages,
                            { role: 'user', content: userMessage }
                        ],
                        temperature: 0.7
                    })
                });

                if (!response.ok) throw new Error(await response.text());
                
                const data = await response.json();
                addMessage('assistant', data.response);
                
            } catch (error) {
                console.error('Chat error:', error);
                addMessage('system', `Error: ${error.message}`);
            } finally {
                chatForm.querySelector('button').classList.remove('loading');
            }
        };

        clearButton.onclick = () => {
            messages = [];
            sessionStorage.removeItem('chat_messages');
            renderMessages();
        };

        function addMessage(role, content) {
            messages.push({ role, content });
            sessionStorage.setItem('chat_messages', JSON.stringify(messages));
            renderMessages();
        }

        function renderMessages() {
            chatMessages.innerHTML = messages.map(msg => `
                <div class="message ${roleClass(msg.role)}">
                    <strong>${capitalize(msg.role)}:</strong>
                    <p>${escapeHTML(msg.content).replace(/\n/g, '<br>')}</p>
                </div>
            `).join('');
            
            // Scroll to bottom
            chatMessages.scrollTop = chatMessages.scrollHeight;
        }

        function roleClass(role) {
            return role === 'user' ? 'user-message' : 'ai-message';
        }

        function capitalize(str) {
            return str.charAt(0).toUpperCase() + str.slice(1);
        }

        function escapeHTML(html) {
            const div = document.createElement('div');
            div.textContent = html;
            return div.innerHTML;
        }
    </script>
</body>
</html>