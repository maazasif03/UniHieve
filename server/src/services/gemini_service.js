const { GoogleGenAI, Type, Schema } = require('@google/genai');

const apiKey = process.env.GEMINI_API_KEY;
// We initialize lazily or pass apiKey explicitly if needed.
let ai;
if (apiKey) {
    ai = new GoogleGenAI({ apiKey: apiKey });
}

/**
 * Evaluates a message for community guidelines violations using Gemini.
 * @param {string} message The text message to evaluate
 * @returns {Promise<{safe: boolean, category: string, confidence: number, reason: string}>}
 */
const moderateMessage = async (message) => {
    if (!ai) {
        if (!process.env.GEMINI_API_KEY) {
            console.warn('GEMINI_API_KEY not found. Bypassing moderation for development.');
            return { safe: true, category: 'None', confidence: 1.0, reason: 'Moderation disabled' };
        }
        ai = new GoogleGenAI({ apiKey: process.env.GEMINI_API_KEY });
    }

    const prompt = `
You are an AI moderator for a Pakistani university community chat.

Your task is ONLY to detect serious harmful content.

Do NOT block greetings.

Do NOT block normal conversations.

Do NOT block Roman Urdu.

Do NOT block classroom discussions.

Do NOT block university-related conversations.

Only block genuine harassment, hate speech, threats, explicit abuse, sexual harassment, violent threats, self-harm encouragement, or other severe violations.

Return ONLY valid JSON.

Do not include markdown.

Do not include explanations.

If a message is normal, set safe=true.

Message to evaluate:
"""${message}"""

Respond ONLY with a JSON object containing the following keys:
- "safe": boolean (true if the message is completely safe, false if it violates any guideline)
- "category": string (if unsafe, the primary category of violation, e.g., "Harassment", "Profanity". If safe, use "None")
- "confidence": number (your confidence score between 0.0 and 1.0)
- "reason": string (a short explanation of why it was flagged, or empty string if safe)
`;

    try {
        const response = await ai.models.generateContent({
            model: 'gemini-flash-latest',
            contents: prompt,
            config: {
                responseMimeType: 'application/json',
                responseSchema: {
                    type: Type.OBJECT,
                    properties: {
                        safe: { type: Type.BOOLEAN },
                        category: { type: Type.STRING },
                        confidence: { type: Type.NUMBER },
                        reason: { type: Type.STRING }
                    },
                    required: ['safe', 'category', 'confidence', 'reason']
                },
                temperature: 0.1, // Low temperature for consistent classification
            }
        });

        const text = response.text;
        
        console.log("\n==================================================");
        console.log("Gemini Raw Response:", text);
        
        let result;
        try {
            // Strip markdown formatting if Gemini included it despite instructions
            let cleanText = text.trim();
            if (cleanText.startsWith('```json')) {
                cleanText = cleanText.substring(7);
                if (cleanText.endsWith('```')) {
                    cleanText = cleanText.slice(0, -3);
                }
            } else if (cleanText.startsWith('```')) {
                cleanText = cleanText.substring(3);
                if (cleanText.endsWith('```')) {
                    cleanText = cleanText.slice(0, -3);
                }
            }
            result = JSON.parse(cleanText.trim());
        } catch (parseError) {
            console.error("JSON Parsing Error. Failing Open. Raw text was:", text);
            return {
                safe: true,
                category: "Error",
                confidence: 0,
                reason: "Invalid JSON from AI"
            };
        }

        console.log("Parsed JSON:", result);
        console.log("safe value:", result.safe);
        console.log("category:", result.category);
        console.log("confidence:", result.confidence);
        console.log("reason:", result.reason);
        console.log("==================================================\n");

        // Apply Confidence Threshold
        if (result.safe === false && result.confidence < 0.85) {
            console.log("Overriding safe=false because confidence (" + result.confidence + ") < 0.85");
            result.safe = true;
            result.reason = "Originally flagged as " + result.category + " but overridden due to low confidence (" + result.confidence + ")";
            result.category = "None"; 
        }

        return result;
    } catch (error) {
        console.error('Gemini Moderation Error:', error.message || error);
        // Changed to fail-closed temporarily so you can see the API Rate Limit error in the chat
        return { 
            safe: false, 
            category: 'API Error', 
            confidence: 1.0, 
            reason: `API Error: ${error.message || 'Rate Limit Exceeded or Model Unavailable'}` 
        };
    }
};

module.exports = { moderateMessage };
