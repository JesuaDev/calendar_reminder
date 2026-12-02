const express = require('express'); 
const { postTag } = require('../../../../controllers/calendar/reminder/additionals/tags.controller');
const router = express.Router(); 

router.post('/tag', postTag);

module.exports = router; 