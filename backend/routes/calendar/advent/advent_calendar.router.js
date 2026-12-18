const express = require('express'); 
const router = express.Router(); 
const {postItemCalendar, getUnlockItem} = require('../../../controllers/calendar/advent/advent_canlendar.controller');
const {postGiftAdvent} =require('../../../controllers/calendar/advent/gift_advent.controller'); 
const { getDecoration, updateDecoration } = require('../../../controllers/calendar/advent/tree_decoration.controller');


router.get('/calendar/advent', getUnlockItem);
router.get('/calendar/tree', getDecoration);

router.post('/calendar/advent', postItemCalendar);
router.post('/calendar/gift', postGiftAdvent); 

router.patch('/calendar/tree', updateDecoration)
module.exports = router; 