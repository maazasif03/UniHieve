const { db, admin } = require('../config/firebase');
const { FieldValue } = require('firebase-admin/firestore');
const { moderateMessage } = require('./gemini_service');

const processMessage = async (userId, communityId, messageText) => {
    // 1. Verify user exists and belongs to community
    const userRef = db.collection('users').doc(userId);
    const userDoc = await userRef.get();
    
    if (!userDoc.exists) {
        throw new Error('User not found');
    }
    
    const userData = userDoc.data();
    if (userData.universityId !== communityId) {
        throw new Error('User does not belong to this community');
    }

    // 2. Run Moderation
    const moderationResult = await moderateMessage(messageText);

    if (moderationResult.safe) {
        // Safe: Save to Firestore in community messages
        const messageData = {
            senderId: userId,
            senderName: userData.name || 'Unknown',
            senderEmail: userData.email,
            message: messageText,
            timestamp: FieldValue.serverTimestamp(),
            type: 'text',
            senderProfileImage: userData.profileImage || null
        };

        const docRef = await db.collection('communities')
            .doc(communityId)
            .collection('messages')
            .add(messageData);
            
        // Include doc ID and actual timestamp for client-side response
        return {
            status: 'success',
            messageId: docRef.id,
            data: {
                ...messageData,
                timestamp: new Date().toISOString() // approximation for immediate client return
            }
        };
    } else {
        // Unsafe: Do not save message, increment strikes, save log
        
        // Save to moderation_logs
        await db.collection('moderation_logs').add({
            userId,
            communityId,
            message: messageText,
            category: moderationResult.category,
            confidence: moderationResult.confidence,
            reason: moderationResult.reason,
            blocked: true,
            timestamp: FieldValue.serverTimestamp()
        });

        // Increment user strikeCount
        await userRef.update({
            strikeCount: FieldValue.increment(1)
        });

        return {
            status: 'blocked',
            reason: moderationResult.reason || 'Community Guidelines violation',
            category: moderationResult.category
        };
    }
};

module.exports = { processMessage };
