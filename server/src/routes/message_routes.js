const express = require('express');
const router = express.Router();
const { sendMessage } = require('../controllers/message_controller');
const { verifyAuth } = require('../middleware/auth_middleware');

// Apply auth middleware to all routes in this router
router.use(verifyAuth);

router.post('/send', sendMessage);

module.exports = router;
