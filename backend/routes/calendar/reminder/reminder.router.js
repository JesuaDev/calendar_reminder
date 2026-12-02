const express = require('express'); 
const { postNewReminder, getRemindersToday } = require('../../../controllers/calendar/reminder/reminder.controller.js');
const router = express.Router(); 


router.post('/reminder', postNewReminder); 
router.get('/reminders/today', getRemindersToday)


module.exports = router; 
