require("dotenv").config();
const express = require("express");
const cors = require("cors");

const app = express();

app.use(cors());
app.use(express.json());

app.use("/api/obat", require("./routes/obat"));

app.listen(process.env.PORT, () => {
  console.log("Server jalan di port " + process.env.PORT);
});