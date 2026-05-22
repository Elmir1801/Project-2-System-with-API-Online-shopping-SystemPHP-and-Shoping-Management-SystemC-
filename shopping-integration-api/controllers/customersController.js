const db = require('../config/db');

exports.getAllCustomers = (req, res) => {
  const sql = 'SELECT * FROM customers ORDER BY customer_id DESC';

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

exports.getCustomerById = (req, res) => {
  const { id } = req.params;
  const sql = 'SELECT * FROM customers WHERE customer_id = ?';

  db.query(sql, [id], (err, results) => {
    if (err) {
      return res.status(500).json({ success: false, message: err.message });
    }

    if (results.length === 0) {
      return res.status(404).json({ success: false, message: 'Customer not found' });
    }

    res.json({
      success: true,
      data: results[0]
    });
  });
};

exports.addCustomer = (req, res) => {
  const { first_name, last_name, email, contact_no, address } = req.body;

  const sql = `
    INSERT INTO customers (first_name, last_name, email, contact_no, address)
    VALUES (?, ?, ?, ?, ?)
  `;

  db.query(sql, [first_name, last_name, email, contact_no, address], (err, result) => {
    if (err) {
      return res.status(500).json({ success: false, message: err.message });
    }

    res.status(201).json({
      success: true,
      message: 'Customer added successfully',
      customer_id: result.insertId
    });
  });
};

exports.updateCustomer = (req, res) => {
  const { id } = req.params;
  const { first_name, last_name, email, contact_no, address } = req.body;

  const sql = `
    UPDATE customers
    SET first_name = ?, last_name = ?, email = ?, contact_no = ?, address = ?
    WHERE customer_id = ?
  `;

  db.query(sql, [first_name, last_name, email, contact_no, address, id], (err) => {
    if (err) {
      return res.status(500).json({ success: false, message: err.message });
    }

    res.json({
      success: true,
      message: 'Customer updated successfully'
    });
  });
};
