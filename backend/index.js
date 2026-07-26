const express = require('express');
const cors    = require('cors');
const helmet  = require('helmet');
require('dotenv').config();

const authRoutes = require('./src/routes/auth');
const erp-systemRoutes = require('./src/routes/erp-system');
const { connectDB } = require('./src/config/db');

const app = express();
const PORT = process.env.PORT || 3001;

app.use(helmet());
app.use(cors({ origin: process.env.FRONTEND_URL || 'http://localhost:3000', credentials: true }));
app.use(express.json());

app.use('/api/auth',    authRoutes);
app.use('/api/erp-systems', erp-systemRoutes);

app.get('/health', (req, res) => res.json({ status: 'ok', service: 'ERP system' }));

connectDB().then(() => {
  app.listen(PORT, () => console.log(`ERP system API running on port ${PORT}`));
});
