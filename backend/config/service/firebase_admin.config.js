 const { initializeApp, cert, getApps } = require('firebase-admin/app');
 const { getMessaging } = require('firebase-admin/messaging');
 

const serviceAccountPath =
    process.env.FIREBASE_SERVICE_ACCOUNT_PATH ||
    '../../services/token/firebaseServiceAccount.json';
 
if (!getApps().length) {
  initializeApp({
    credential: cert(serviceAccountPath),
  });
}

const messasing = getMessaging(); 

module.exports = messasing; 
