const express = require('express');
const cors = require('cors');
const messageRoutes = require('./routes/message_routes');

const app = express();

app.use(cors());
app.use(express.json());

// Routes
app.use('/messages', messageRoutes);

// Health check endpoint
app.get('/health', (req, res) => {
    res.status(200).json({ status: 'ok', message: 'UniHive API is running' });
});

module.exports = app;
