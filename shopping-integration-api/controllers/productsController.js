const db = require('../config/db');

exports.getAllProducts = (req, res) => {
  const sql = `
    SELECT 
      p.product_id,
      p.php_product_id,
      p.product_name,
      p.description,
      p.price,
      p.image,
      p.category,
      p.brand,
      COALESCE(s.quantity, 0) AS quantity
    FROM products p
    LEFT JOIN stock s ON p.product_id = s.product_id
    ORDER BY p.product_id DESC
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

exports.getProductById = (req, res) => {
  const { id } = req.params;

  const sql = `
    SELECT 
      p.product_id,
      p.php_product_id,
      p.product_name,
      p.description,
      p.price,
      p.image,
      p.category,
      p.brand,
      COALESCE(s.quantity, 0) AS quantity
    FROM products p
    LEFT JOIN stock s ON p.product_id = s.product_id
    WHERE p.product_id = ?
  `;

  db.query(sql, [id], (err, results) => {
    if (err) {
      return res.status(500).json({ success: false, message: err.message });
    }

    if (results.length === 0) {
      return res.status(404).json({ success: false, message: 'Product not found' });
    }

    res.json({
      success: true,
      data: results[0]
    });
  });
};

exports.addProduct = (req, res) => {
  const {
    php_product_id,
    product_name,
    description,
    price,
    image,
    category,
    brand
  } = req.body;

  const sql = `
    INSERT INTO products (php_product_id, product_name, description, price, image, category, brand)
    VALUES (?, ?, ?, ?, ?, ?, ?)
  `;

  db.query(
    sql,
    [php_product_id || null, product_name, description, price, image, category, brand],
    (err, result) => {
      if (err) {
        return res.status(500).json({ success: false, message: err.message });
      }

      const newProductId = result.insertId;

      const stockSql = `
        INSERT INTO stock (product_id, quantity, last_updated)
        VALUES (?, 0, NOW())
      `;

      db.query(stockSql, [newProductId], (stockErr) => {
        if (stockErr) {
          return res.status(500).json({ success: false, message: stockErr.message });
        }

        res.status(201).json({
          success: true,
          message: 'Product added successfully',
          product_id: newProductId,
          php_product_id: php_product_id || null
        });
      });
    }
  );
};

exports.updateProduct = (req, res) => {
  const { id } = req.params;
  const {
    php_product_id,
    product_name,
    description,
    price,
    image,
    category,
    brand
  } = req.body;

  const sql = `
    UPDATE products
    SET php_product_id = ?, product_name = ?, description = ?, price = ?, image = ?, category = ?, brand = ?
    WHERE product_id = ?
  `;

  db.query(
    sql,
    [php_product_id || null, product_name, description, price, image, category, brand, id],
    (err) => {
      if (err) {
        return res.status(500).json({ success: false, message: err.message });
      }

      res.json({
        success: true,
        message: 'Product updated successfully'
      });
    }
  );
};

exports.deleteProduct = (req, res) => {
  const { id } = req.params;

  const deleteStockSql = 'DELETE FROM stock WHERE product_id = ?';
  const deleteProductSql = 'DELETE FROM products WHERE product_id = ?';

  db.query(deleteStockSql, [id], (stockErr) => {
    if (stockErr) {
      return res.status(500).json({ success: false, message: stockErr.message });
    }

    db.query(deleteProductSql, [id], (err) => {
      if (err) {
        return res.status(500).json({ success: false, message: err.message });
      }

      res.json({
        success: true,
        message: 'Product deleted successfully'
      });
    });
  });
};