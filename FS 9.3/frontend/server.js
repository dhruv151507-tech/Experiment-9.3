const express = require('express');
const app = express();
app.get('/', (req,res)=>res.send('Hello from frontend (prod-ready)!'));
app.get('/health', (req,res)=>res.sendStatus(200));
app.listen(80, ()=>console.log('Frontend listening on 80'));