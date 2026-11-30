const mysql = require('mysql2/promise');
module.exports = mysql.createPool({host:process.env.DB_HOST||'localhost',user:process.env.DB_USER||'nexora',password:process.env.DB_PASSWORD||'nexorapass',database:process.env.DB_NAME||'nexora',waitForConnections:true,connectionLimit:10});
