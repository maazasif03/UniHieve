const { processMessage } = require('../services/message_service');

const sendMessage = async (req, res) => {
    try {
        const userId = req.user.uid;
        const { communityId, message } = req.body;

        if (!communityId || !message) {
            return res.status(400).json({ error: 'communityId and message are required' });
        }

        const result = await processMessage(userId, communityId, message);
        
        if (result.status === 'blocked') {
            return res.status(403).json({
                error: result.reason || 'Message blocked due to Community Guidelines',
                details: result
            });
        }
        
        return res.status(200).json(result);
    } catch (error) {
        console.error('Send message error:', error);
        return res.status(500).json({ error: error.message || 'Internal server error' });
    }
};

module.exports = { sendMessage };
