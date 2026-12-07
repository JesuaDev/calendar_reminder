
require('dotenv').config();
const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;
const connection = require('./config/database/connection_mongodb');

const { cronAdvent } = require('./jobs/cron_advent.job');
const Device = require('./models/user/auth/token_fcm.model');
const messaging = require('./config/service/firebase_admin.config');




cronAdvent();

const cors = require('cors');
const corsConfiguration = {
  origin: "*",
  methods: ["GET", "POST", "PUT", "DELETE"],
  allowedHeaders: ['Content-Type', 'Authorization'],
}

app.use(cors(corsConfiguration));
app.use(express.json());



connection();

const profileRouter = require('./routes/user/profile.router');
const userRouter = require('./routes/user/user.router');
const publicationRouter = require('./routes/user/publications/publications.router');
const authRouter = require('./routes/user/auth/auth.router');
const tokenRouter = require('./routes/user/auth/tokens/tokens.router');
const tokenFCMRouter = require('./routes/user/auth/tokens/token_fcm.router');
const tagsRouter = require('./routes/calendar/reminder/additionals/tags.router');
const reminderRouter = require('./routes/calendar/reminder/reminder.router');
const adventCalendarRouter = require('./routes/calendar/advent/advent_calendar.router');

const ping = require('./jobs/ping_pong');

app.use('/', authRouter);
app.use('/', userRouter);
app.use('/', profileRouter);
app.use('/', publicationRouter);
app.use('/', tokenRouter);
app.use('/', tokenFCMRouter);
app.use('/', tagsRouter);
app.use('/', reminderRouter);
app.use('/', adventCalendarRouter);

app.use('/', ping);
app.listen(PORT, () => {
  try {
    console.log(`El servidor esta corriendo en http://localhost:${PORT}`);
  }
  catch (error) {
    console.log(error)
  }
})






