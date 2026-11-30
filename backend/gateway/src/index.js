const express=require('express'),cors=require('cors');const {createProxyMiddleware}=require('http-proxy-middleware');const app=express();app.use(cors());app.get('/health',(q,s)=>s.json({name:'nexora-api-gateway',status:'ok'}));
const routes=[['/api/auth',process.env.AUTH_URL||'http://localhost:3001'],['/api/products',process.env.PRODUCT_URL||'http://localhost:3002'],['/api/orders',process.env.ORDER_URL||'http://localhost:3003']];
for(const [path,target] of routes)app.use(path,createProxyMiddleware({target,changeOrigin:true,pathRewrite:{['^'+path]:''}}));
app.listen(process.env.PORT||8080,()=>console.log('API Gateway ready on 8080'));
