const express = require('express');
const OpenAI = require('openai');
const cors = require('cors');

// Create Express app
const app = express();

// Add CORS configuration here
const corsOptions = {
    origin: '*',
    methods: ['POST', 'OPTIONS'],
    allowedHeaders: ['Content-Type'],
    optionsSuccessStatus: 200
};
app.use(cors(corsOptions));
app.use(express.json());

const openai = new OpenAI({
    baseURL: 'https://api.deepseek.com',
    apiKey: 'sk-ccbb933fbf0e4d38830a52819ff9c761'
});

app.post('/api/chat', async (req, res) => {
    try {
        const { messages, temperature = 0.7 } = req.body;

        if (!messages || !Array.isArray(messages)) {
            return res.status(400).json({ error: 'Invalid messages format' });
        }

        const completion = await openai.chat.completions.create({
            messages: [
                { role: "system", content: "You are a helpful assistant." },
                ...messages
            ],
            model: "deepseek-chat",
            temperature: temperature,
            max_tokens: 8000
        });

        res.json({
            response: completion.choices[0].message.content,
            usage: completion.usage
        });
    } catch (error) {
        console.error('API Error:', error);
        res.status(500).json({
            error: error.message || 'Something went wrong'
        });
    }
});

const PORT = 3000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));