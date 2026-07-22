const { initializeApp, cert } = require('firebase-admin/app');
const admin = require('firebase-admin');
const { getFirestore } = require('firebase-admin/firestore');
const dotenv = require('dotenv');

dotenv.config();

const path = require('path');
let serviceAccount;
try {
  serviceAccount = require(path.join(__dirname, '../../serviceAccount.json'));
} catch (e) {
  console.warn('Warning: serviceAccount.json not found in the server folder. Firebase Admin may not work correctly.');
}

try {
  initializeApp(
    serviceAccount ? { credential: cert(serviceAccount) } : {}
  );
  console.log('Firebase Admin initialized successfully');
} catch (error) {
  console.error('Firebase Admin initialization error', error.stack);
}

const db = getFirestore();

module.exports = { admin, db };
