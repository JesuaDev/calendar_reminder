 const { initializeApp, cert, getApps } = require('firebase-admin/app');
 const { getMessaging } = require('firebase-admin/messaging');
const tokenAccess = require('../../../backend/services/token/firebaseServiceAccount.json')


if (!getApps().length) {
  initializeApp({
    credential: cert(tokenAccess),
  });
}

const messasing = getMessaging(); 

module.exports = messasing; 
