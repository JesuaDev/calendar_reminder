
const express = require('express');
const { syncOrAddTokenFCM } = require('../../../../controllers/user/auth/tokens/token_fcm.controller');
const router = express.Router();


router.put('/user/token-fcm', syncOrAddTokenFCM)
module.exports = router; 
