const express = require('express');
require('dotenv').config();

const app = express();

const testRoute = require('./routes/test');

app.use('/api/test', testRoute);

// serve frontend
app.use(express.static('../frontend'));

app.get('/', (req, res) => {
  res.send('Server is running');
});

const PORT = process.env.PORT || 3000;

app.listen(PORT, '127.0.0.1', () => {
  console.log(`Server running on port ${PORT}`);
});
