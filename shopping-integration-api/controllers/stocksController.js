const db = require('../config/db');

exports.getAllStocks = (req, res) => {
  const sql = `
    SELECT s.stock_id, s.product_id, p.product_name, s.quantity, s.last_updated
    FROM stock s
    INNER JOIN products p ON s.product_id = p.product_id
    ORDER BY s.stock_id DESC
  `;

  db.query(sql, (err, results) => {
    if (err) {
      return res.status(500).json({ success: false, message: err.message });
    }

    res.json({
      success: true,
      data: results
    });
  });
};

exports.getStockByProductId = (req, res) => {
  const { productId } = req.params;

  const sql = `
    SELECT s.stock_id, s.product_id, p.product_name, s.quantity, s.last_updated
    FROM stock s
    INNER JOIN products p ON s.product_id = p.product_id
    WHERE s.product_id = ?
    LIMIT 1
  `;

  db.query(sql, [productId], (err, results) => {
    if (err) {
      return res.status(500).json({ success: false, message: err.message });
    }

    if (results.length === 0) {
      return res.status(404).json({ success: false, message: 'Stock not found' });
    }

    res.json({
      success: true,
      data: results[0]
    });
  });
};

exports.addStock = (req, res) => {
  const { product_id, quantity } = req.body;

  const checkSql = `SELECT * FROM stock WHERE product_id = ?`;

  db.query(checkSql, [product_id], (checkErr, checkResults) => {
    if (checkErr) {
      return res.status(500).json({ success: false, message: checkErr.message });
    }

    if (checkResults.length > 0) {
      const updateSql = `
        UPDATE stock
        SET quantity = quantity + ?, last_updated = NOW()
        WHERE product_id = ?
      `;

      db.query(updateSql, [quantity, product_id], (updateErr) => {
        if (updateErr) {
          return res.status(500).json({ success: false, message: updateErr.message });
        }

        return res.status(200).json({
          success: true,
          message: 'Stock added successfully'
        });
      });
    } else {
      const insertSql = `
        INSERT INTO stock (product_id, quantity, last_updated)
        VALUES (?, ?, NOW())
      `;

      db.query(insertSql, [product_id, quantity], (insertErr, result) => {
        if (insertErr) {
          return res.status(500).json({ success: false, message: insertErr.message });
        }

        return res.status(201).json({
          success: true,
          message: 'Stock inserted successfully',
          stock_id: result.insertId
        });
      });
    }
  });
};

exports.updateStock = (req, res) => {
  const { productId } = req.params;
  const { quantity } = req.body;

  const sql = `
    UPDATE stock
    SET quantity = ?, last_updated = NOW()
    WHERE product_id = ?
  `;

  db.query(sql, [quantity, productId], (err, result) => {
    if (err) {
      return res.status(500).json({ success: false, message: err.message });
    }

    if (result.affectedRows === 0) {
      return res.status(404).json({
        success: false,
        message: 'Stock record not found'
      });
    }

    res.json({
      success: true,
      message: 'Stock updated successfully'
    });
  });
};

exports.deleteStock = (req, res) => {
  const { productId } = req.params;

  const checkSql = `
    SELECT s.stock_id, s.product_id, p.product_name, s.quantity
    FROM stock s
    INNER JOIN products p ON s.product_id = p.product_id
    WHERE s.product_id = ?
    LIMIT 1
  `;

  db.query(checkSql, [productId], (checkErr, checkResults) => {
    if (checkErr) {
      return res.status(500).json({ success: false, message: checkErr.message });
    }

    if (checkResults.length === 0) {
      return res.status(404).json({
        success: false,
        message: 'Stock record not found'
      });
    }

    if (checkResults[0].quantity <= 0) {
      return res.status(400).json({
        success: false,
        message: 'Product has no stock'
      });
    }

    const deleteSql = `DELETE FROM stock WHERE product_id = ?`;

    db.query(deleteSql, [productId], (deleteErr, deleteResult) => {
      if (deleteErr) {
        return res.status(500).json({ success: false, message: deleteErr.message });
      }

      if (deleteResult.affectedRows === 0) {
        return res.status(404).json({
          success: false,
          message: 'Stock record not found'
        });
      }

      res.json({
        success: true,
        message: 'Stock deleted successfully'
      });
    });
  });
};