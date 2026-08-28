const http = require('http');
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');

const PORT = process.env.PORT || 3000;
const ROOT = __dirname;
const PUBLIC = path.join(ROOT, 'public');
const DATA_DIR = path.join(ROOT, 'data');
const DB = path.join(DATA_DIR, 'registrations.json');
fs.mkdirSync(DATA_DIR, { recursive: true });
if (!fs.existsSync(DB)) fs.writeFileSync(DB, '[]');

const mime = {'.html':'text/html; charset=utf-8','.css':'text/css; charset=utf-8','.js':'text/javascript; charset=utf-8','.svg':'image/svg+xml','.png':'image/png','.jpg':'image/jpeg','.jpeg':'image/jpeg','.webp':'image/webp','.json':'application/json'};
function send(res,status,body,type='text/plain; charset=utf-8',extra={}){res.writeHead(status,{'Content-Type':type,'Cache-Control':'no-store',...extra});res.end(body)}
function readDB(){try{return JSON.parse(fs.readFileSync(DB,'utf8'))}catch{return []}}
function writeDB(rows){fs.writeFileSync(DB,JSON.stringify(rows,null,2))}
function validEmail(v){return typeof v==='string' && /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v)}
function safe(s,max=100){return String(s||'').trim().slice(0,max)}

const server=http.createServer((req,res)=>{
  const url=new URL(req.url,`http://${req.headers.host}`);
  if(req.method==='POST' && url.pathname==='/api/register'){
    let body=''; req.on('data',c=>{body+=c;if(body.length>1e6) req.destroy()});
    req.on('end',()=>{
      try{
        const p=JSON.parse(body);
        const name=safe(p.name), email=safe(p.email,160), college=safe(p.college,180), category=safe(p.category,80);
        if(name.length<2 || !validEmail(email) || college.length<2 || !category) return send(res,400,JSON.stringify({ok:false,error:'Please provide a valid name, email, college and interest.'}),'application/json');
        const rows=readDB();
        if(rows.some(r=>r.email.toLowerCase()===email.toLowerCase())) return send(res,409,JSON.stringify({ok:false,error:'This email is already registered for the demo.'}),'application/json');
        const registration={id:'TF26-'+crypto.randomBytes(4).toString('hex').toUpperCase(),name,email,college,category,createdAt:new Date().toISOString()};
        rows.push(registration); writeDB(rows);
        return send(res,201,JSON.stringify({ok:true,registration}),'application/json');
      }catch(e){return send(res,400,JSON.stringify({ok:false,error:'Invalid request.'}),'application/json')}
    }); return;
  }
  if(req.method==='GET' && url.pathname==='/api/registrations'){
    const rows=readDB();
    return send(res,200,JSON.stringify({ok:true,count:rows.length,registrations:rows}),'application/json');
  }
  let pathname=decodeURIComponent(url.pathname); if(pathname==='/') pathname='/index.html';
  const file=path.normalize(path.join(PUBLIC,pathname));
  if(!file.startsWith(PUBLIC)) return send(res,403,'Forbidden');
  fs.stat(file,(err,st)=>{if(err||!st.isFile()) return send(res,404,'Not found'); send(res,200,fs.readFileSync(file),mime[path.extname(file)]||'application/octet-stream')});
});
server.listen(PORT,()=>console.log(`Techfest 2026 running at http://localhost:${PORT}`));
