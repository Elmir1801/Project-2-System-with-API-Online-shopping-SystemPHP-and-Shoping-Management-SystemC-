const db = require('../config/db');

exports.getAllOrders = (req, res) => {
  const sql = 'SELECT * FROM orders ORDER BY order_id DESC';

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

exports.getOrderById = (req, res) => {
  const { id } = req.params;

  const orderSql = 'SELECT * FROM orders WHERE order_id = ?';
  const detailsSql = 'SELECT * FROM order_details WHERE order_id = ?';

  db.query(orderSql, [id], (err, orderResults) => {
    if (err) {
      return res.status(500).json({ success: false, message: err.message });
    }

    if (orderResults.length === 0) {
      return res.status(404).json({ success: false, message: 'Order not found' });
    }

    db.query(detailsSql, [id], (err2, detailResults) => {
      if (err2) {
        return res.status(500).json({ success: false, message: err2.message });
      }

      res.json({
        success: true,
        order: orderResults[0],
        items: detailResults
      });
    });
  });
};

exports.createOrder = (req, res) => {
  const { customer_id, total_amount, status, items } = req.body;

  const orderSql = `
    INSERT INTO orders (customer_id, order_date, total_amount, status)
    VALUES (?, NOW(), ?, ?)
  `;

  db.query(orderSql, [customer_id, total_amount, status || 'Pending'], (err, orderResult) => {
    if (err) {
      return res.status(500).json({ success: false, message: err.message });
    }

    const orderId = orderResult.insertId;

    if (!items || items.length === 0) {
      return res.status(201).json({
        success: true,
        message: 'Order created successfully',
        order_id: orderId
      });
    }

    const detailValues = items.map(item => [
      orderId,
      item.product_id,
      item.quantity,
      item.price,
      item.quantity * item.price
    ]);

    const detailSql = `
      INSERT INTO order_details (order_id, product_id, quantity, price, subtotal)
      VALUES ?
    `;

    db.query(detailSql, [detailValues], (err2) => {
      if (err2) {
        return res.status(500).json({ success: false, message: err2.message });
      }

      items.forEach(item => {
        db.query(
          'UPDATE stock SET quantity = quantity - ? WHERE product_id = ?',
          [item.quantity, item.product_id]
        );
      });

      res.status(201).json({
        success: true,
        message: 'Order created successfully',
        order_id: orderId
      });
    });
  });
};

exports.updateOrderStatus = (req, res) => {
  const { id } = req.params;
  const { status } = req.body;

  const sql = 'UPDATE orders SET status = ? WHERE order_id = ?';

  db.query(sql, [status, id], (err) => {
    if (err) {
      return res.status(500).json({ success: false, message: err.message });
    }

    res.json({
      success: true,
      message: 'Order status updated successfully'
    });
  });
};
