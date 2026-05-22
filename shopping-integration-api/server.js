const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');

dotenv.config();

const app = express();

app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

const productRoutes = require('./routes/products');
const stockRoutes = require('./routes/stocks');
const orderRoutes = require('./routes/orders');
const customerRoutes = require('./routes/customers');

app.use('/api/products', productRoutes);
app.use('/api/stocks', stockRoutes);
app.use('/api/orders', orderRoutes);
app.use('/api/customers', customerRoutes);

app.get('/', (req, res) => {
  res.json({
    success: true,
    message: 'Shopping Integration API is running'
  });
});

app.get('/health', (req, res) => {
  res.json({
    success: true,
    status: 'ok'
  });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server started on port ${PORT}`);
});
