const express = require('express');
const app = express();
const dbHost = process.env.DATABASE_HOST || 'localhost';
app.get('/api', (req,res)=>res.json({message:'Hello from backend (prod-ready)', db: dbHost}));
app.get('/health', (req,res)=>res.sendStatus(200));
app.listen(3000, ()=>console.log('Backend listening on 3000'));