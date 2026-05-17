## Simple exercise for a self-signed RSA certificate for a local webpage

### How to run

- Install the dependencies
```bash
npm install
```

- Generate the certificate
```bash
./digital_certificate.sh
```

- Start the server
```bash
node server.js
```

### Project structure

```bash
digital_cert/
├── certs/
│   ├── localhost.key
│   └── localhost.crt
├── digital_certificate.sh
├── node_modules
├── server.js
└── package.json
```
