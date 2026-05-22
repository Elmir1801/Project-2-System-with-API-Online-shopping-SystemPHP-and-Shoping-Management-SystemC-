const express = require('express');
const router = express.Router();
const stocksController = require('../controllers/stocksController');

router.get('/', stocksController.getAllStocks);
router.get('/:productId', stocksController.getStockByProductId);
router.post('/', stocksController.addStock);
router.put('/:productId', stocksController.updateStock);
router.delete('/:productId', stocksController.deleteStock);

module.exports = router;