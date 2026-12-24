// server.js
const express = require('express');
const mongoose = require('mongoose');
const session = require('express-session');
const bcrypt = require('bcrypt');
const Message = require('./models/message');
const Game = require('./models/game');
const app = express();
const PORT = 3000;

app.set('view engine', 'ejs');

// Session setup
app.use(session({
  secret: 'your-secret-key',
  resave: false,
  saveUninitialized: false
}));

// Middleware to read form data
app.use(express.urlencoded({ extended: true }));

// Serve files from the public directory
app.use(express.static('public'));

// Connect to MongoDB
mongoose.connect('mongodb://localhost:27017/contactFormDB')
  .then(() => console.log('✅ Connected to MongoDB'))
  .catch(err => console.log('❌ Database connection error:', err));


// Route for home page
app.get('/', (req, res) => {
  res.render('index', { user: req.session.user, message: req.query.message || '' });
});

// Route for contact page
app.get('/contact', (req, res) => {
  res.render('contact', { user: req.session.user, message: req.query.message || '' });
});

// Route for about page
app.get('/stats', async (req, res) => {
  const games = await Game.find({ user: req.session.userId });
  res.render('stats', { user: req.session.user, games: games, message: req.query.message || '' });
});

app.get("/login", (req, res) => {
  res.render("login", { user: req.session.user, message: req.query.message || "" });
});

app.get("/register", (req, res) => {
  res.render("register", { user: req.session.user, message: req.query.message || "" });
});

app.get("/dashboard", async (req, res) => {
  if (!req.session.user) {
    res.redirect("/login?message=Please login to access your dashboard");
    return;
  }
  const games = await Game.find({ user: req.session.userId });
  res.render('dashboard', { user: req.session.user, username: req.session.user.username, games: games });
});

app.get("/logout", (req, res) => {
  req.session.destroy((err) => {
    if (err) {
      console.error(err);
      return res.redirect('/games');
    }
    res.redirect("/?message=You have been successfully logged out.");
  });
});

const User = require('./models/user');

// Register route
app.post("/register", async (req, res) => {
  const { username, password } = req.body;
  const hashedPassword = await bcrypt.hash(password, 10);

  try {
    const newUser = new User({ username, password: hashedPassword });
    await newUser.save();
    res.redirect("/register?message=You have been successfully registered!");
  } catch (err) {
    res.redirect("/register?message=Username already exists. Try a different one.");
  }
});

// Login route
app.post('/login', async (req, res) => {
  const { username, password } = req.body;
  const user = await User.findOne({ username });

  if (!user){
    res.redirect('/login?message=User not found.');
    return;
  }

  const validPassword = await bcrypt.compare(password, user.password);
  if (!validPassword){
    res.redirect('/login?message=Incorrect Password.');
    return;
  }

  req.session.userId = user._id;
  req.session.user = user;

  res.redirect(`/?message=Welcome back, ${username}`);
});



//  MODIFY THIS AREA TO REFLECT YOUR CONTACT FORM

app.post('/contact', async (req, res) => {
  const { name, email, message } = req.body;
  const newMessage = new Message({ name, email, message });
  await newMessage.save();
  console.log('✅ New message saved to database');
  res.render('thanks', { user: req.session.user, name: name, email: email, message: message });
});

app.post('/addGame', async (req, res) => {
  const { title, genre, playtime, platform } = req.body;
  const newGame = new Game({ title, genre, playtime, platform, user: req.session.userId });
  await newGame.save();
  console.log('✅ New game saved to database');
  res.redirect('/dashboard?message=Game added successfully!');
});

app.post('/removeGame', async (req, res) => {
  const title = req.body.title;
  try {
    await Game.deleteOne({ title: title, user: req.session.userId });
    res.redirect('/dashboard?message=Game removed successfully!');
  } catch (err) {
    console.error(err);
    res.status(500).send('Error occurred while removing the game.');
  }
});

app.get('/games', async (req, res) => {
  const genre = req.query.genre || 'All';
  try {
    if (genre != 'All') {
      const games = await Game.find({ genre: genre, user: req.session.userId });
      res.render('games', { user: req.session.user, games: games, message: req.query.message || '' });
    } else {
      const games = await Game.find({ user: req.session.userId });
      res.render('games', { user: req.session.user, games: games, message: req.query.message || '' });
    }
  } catch (err) {
    console.error(err);
    res.status(500).send('Error occurred while fetching games.');
  }
});

// Start the server
app.listen(PORT, () => {
  console.log(`Server running at http://localhost:${PORT}`);
});