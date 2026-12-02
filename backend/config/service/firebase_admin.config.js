 
const admin = require('firebase-admin');
const tokenAccess = require('./services/token/firebaseServiceAccount.json')

if(!admin.getApps.length) {
    admin.initializeApp({credential: admin.credential.cert(tokenAccess)}); 
}


module.exports = admin; 