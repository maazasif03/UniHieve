const { moderateMessage } = require('../server/src/services/gemini_service');
require('dotenv').config({ path: '../server/.env' });

(async () => {
    console.log("Testing 'fuck'...");
    const res1 = await moderateMessage('fuck');
    console.log(res1);

    console.log("\nTesting 'go to hell'...");
    const res2 = await moderateMessage('go to hell');
    console.log(res2);
})();
