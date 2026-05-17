const https = require("https");
const fs = require("fs");
const express = require("express");
 
const app = express();

const sslOptions = {
  key: fs.readFileSync("./certs/localhost.key"),
  cert: fs.readFileSync("./certs/localhost.crt"),
};

app.get("/", (req, res) => {
  res.send("HTTPS is working with your self-signed RSA certificate!");
});

const PORT = 3443;
https.createServer(sslOptions, app).listen(PORT, () => {
  console.log(`Server running at https://localhost:${PORT}`);
});


