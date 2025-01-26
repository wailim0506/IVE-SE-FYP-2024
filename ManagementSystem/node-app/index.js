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

const crypto = require('crypto');
const ALGORITHM = 'aes-256-gcm';
const IV_LENGTH = 12; // For GCM, 12 bytes is recommended
const SALT_LENGTH = 16; // 16 bytes salt
const ITERATIONS = 100000;
const KEY_LENGTH = 32; // 32 bytes = 256 bits

function decrypt(encryptedHex, password) {
    try {
        // Convert hex to buffer
        const encryptedBuffer = Buffer.from(encryptedHex, 'hex');

        // Extract components
        const salt = encryptedBuffer.subarray(0, SALT_LENGTH);
        const iv = encryptedBuffer.subarray(SALT_LENGTH, SALT_LENGTH + IV_LENGTH);
        const tag = encryptedBuffer.subarray(SALT_LENGTH + IV_LENGTH, SALT_LENGTH + IV_LENGTH + 16);
        const content = encryptedBuffer.subarray(SALT_LENGTH + IV_LENGTH + 16);

        // Derive key using PBKDF2
        const key = crypto.pbkdf2Sync(password, salt, ITERATIONS, KEY_LENGTH, 'sha512');

        // Create decipher instance
        const decipher = crypto.createDecipheriv(ALGORITHM, key, iv);
        decipher.setAuthTag(tag);

        // Decrypt the content
        const decrypted = Buffer.concat([
            decipher.update(content),
            decipher.final()
        ]);

        return decrypted.toString('utf8');

    } catch (error) {
        console.error('Decryption error:', error);
        throw new Error('Decryption failed - possible invalid key or corrupted data');
    }
}


const openai = new OpenAI({
    baseURL: 'https://api.deepseek.com',
    apiKey: decrypt("89d86a8d43f97b784ad5a1259721ba9ee6769309e4de977184dbb246552c15de2a8ceadcc083f24efbd030e470bf4792c483f8fd88619e6bc912aaf61b79320394b94ed7b70ad9fd6b21bbd54c9910", "api")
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