const app = require('./app');
const mongoose = require('mongoose');
const port = process.env.PORT || 3000;
mongoose.connect(process.env.MONGO_URI || 'mongodb://localhost:27017/bridgewear')
  .then(() => app.listen(port, () => console.log(`Server is running on http://localhost:${port}`)))
  .catch(error => { console.error(error); process.exitCode = 1; });
