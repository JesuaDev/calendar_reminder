const express = require('express'); 
const router = express.Router(); 
const {postItemCalendar, getUnlockItem} = require('../../../controllers/calendar/advent/advent_canlendar.controller');
const {postGiftAdvent} =require('../../../controllers/calendar/advent/gift_advent.controller'); 


router.post('/calendar/advent', postItemCalendar);
router.post('/calendar/gift', postGiftAdvent); 
router.get('/calendar/advent', getUnlockItem);

module.exports = router; 