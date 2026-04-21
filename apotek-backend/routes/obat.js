const express = require("express");
const db = require("../db");
const router = express.Router();

// GET semua obat
router.get("/", (req, res) => {
  db.query("SELECT * FROM obat", (err, result) => {
    if (err) return res.status(500).json(err);
    res.json(result);
  });
});

// GET by ID
router.get("/:id", (req, res) => {
  db.query("SELECT * FROM obat WHERE id=?", [req.params.id], (err, result) => {
    if (err) return res.status(500).json(err);
    res.json(result[0]);
  });
});

// CREATE
router.post("/", (req, res) => {
  const { nama, stok, harga, tanggal_kadaluarsa } = req.body;

  db.query(
    "INSERT INTO obat (nama, stok, harga, tanggal_kadaluarsa) VALUES (?, ?, ?, ?)",
    [nama, stok, harga, tanggal_kadaluarsa],
    (err, result) => {
      if (err) return res.status(500).json(err);
      res.json({ message: "Data berhasil ditambahkan" });
    }
  );
});

// UPDATE
router.put("/:id", (req, res) => {
  const { nama, stok, harga, tanggal_kadaluarsa } = req.body;

  db.query(
    "UPDATE obat SET nama=?, stok=?, harga=?, tanggal_kadaluarsa=? WHERE id=?",
    [nama, stok, harga, tanggal_kadaluarsa, req.params.id],
    (err) => {
      if (err) return res.status(500).json(err);
      res.json({ message: "Data berhasil diupdate" });
    }
  );
});

// DELETE
router.delete("/:id", (req, res) => {
  db.query("DELETE FROM obat WHERE id=?", [req.params.id], (err) => {
    if (err) return res.status(500).json(err);
    res.json({ message: "Data berhasil dihapus" });
  });
});

module.exports = router;