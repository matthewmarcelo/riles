let mysql = require("mysql");

let con = mysql.createConnection({
  host: "localhost",
  user: "riles_server",
  password: "RilesServerTest!2026",
  database: "riles",
});

con.connect(function (err) {
  if (err) throw err;
  console.log("Connected!");
});

var testObject = {
  userId: 1,
  temp: "30.0°C",
  title: "Quezon City",
};
var nearestStation = {
  userId: 1,
  id: 1,
  title: "GMA-Kamuning",
};

const express = require("express");
const bodyParser = require("body-parser");
const cors = require("cors");
const app = express();
const jsonParser = bodyParser.json();
app.use(cors());
const port = 6767;

// Define a route for GET requests to the root URL
app.get("/", (req, res) => {
  res.send("Hello World from Express!");
});
app.get("/api/test", (req, res) => {
  res.send(testObject);
});
app.get("/api/nearest", (req, res) => {
  con.query("SELECT * FROM nearest", function (err, result, fields) {
    if (err) throw err;
    console.log(result);
    res.send(result[0]);
  });
});

app.post("/api/nearest", jsonParser, (req, res) => {
  let changeNearestName = req.body.name;
  let sql = "UPDATE nearest SET name = '" + changeNearestName + "'";
  con.query(sql, function (err, result) {
    if (err) throw err;
    console.log(result.affectedRows + " record(s) updated");
    res.send(result.affectedRows + " record(s) updated");
  });
});

app.get("/api/createNearest", (req, res) => {
  let sql = "INSERT INTO nearest (name) VALUES ('Default Value')";
  con.query(sql, function (err, result) {
    if (err) throw err;
    console.log(result.affectedRows + " record(s) updated");
    res.send(result.affectedRows + " record(s) updated");
  });
});

app.get("/api/deleteNearest", (req, res) => {
  let sql = "DELETE FROM nearest";
  con.query(sql, function (err, result) {
    if (err) throw err;
    console.log(result.affectedRows + " record(s) updated");
    res.send(result.affectedRows + " record(s) updated");
  });
});

// Start the server
app.listen(port, () => {
  console.log(`Example app listening at http://localhost:${port}`);
});
