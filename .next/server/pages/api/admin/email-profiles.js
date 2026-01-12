"use strict";(()=>{var a={};a.id=4348,a.ids=[4348],a.modules={2066:(a,b,c)=>{c.d(b,{A5:()=>m,UV:()=>q,Xv:()=>o,mc:()=>p});var d=c(3498),e=c.n(d),f=c(55511),g=c.n(f),h=c(21572),i=c.n(h);let j=e().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0}),k=process.env.EMAIL_ENCRYPTION_KEY||"ansar-email-secure-key-2025-v1-prod",l="aes-256-cbc";async function m(){let a=await j.getConnection();try{let[b]=await a.query("SELECT * FROM email_profiles ORDER BY profile_key ASC");return b}finally{a.release()}}async function n(a){let b=await j.getConnection();try{let[c]=await b.query("SELECT * FROM email_profiles WHERE profile_key = ? AND is_active = 1 LIMIT 1",[a]);if(0===c.length)return null;let d=c[0],e=function(a){let b=g().createHash("sha256").update(k).digest(),c=a.split(":"),d=Buffer.from(c[0],"hex"),e=c[1],f=g().createDecipheriv(l,b,d),h=f.update(e,"hex","utf8");return h+=f.final("utf8")}(d.smtp_password);return{...d,smtp_password_decrypted:e}}finally{b.release()}}async function o(a){let b=await j.getConnection();try{let c=function(a){let b=g().createHash("sha256").update(k).digest(),c=g().randomBytes(16),d=g().createCipheriv(l,b,c),e=d.update(a,"utf8","hex");return e+=d.final("hex"),c.toString("hex")+":"+e}(a.smtp_password),[d]=await b.query("SELECT id FROM email_profiles WHERE profile_key = ? LIMIT 1",[a.profile_key]);if(d.length>0)return await b.query(`UPDATE email_profiles SET
          profile_name = ?,
          provider_type = ?,
          email_address = ?,
          from_name = ?,
          reply_to = ?,
          smtp_host = ?,
          smtp_port = ?,
          smtp_encryption = ?,
          smtp_authentication = ?,
          smtp_username = ?,
          smtp_password = ?,
          connection_timeout = ?,
          max_retries = ?,
          is_active = ?,
          updated_by = ?,
          updated_at = NOW()
        WHERE profile_key = ?`,[a.profile_name,a.provider_type,a.email_address,a.from_name,a.reply_to||null,a.smtp_host,a.smtp_port,a.smtp_encryption,+!!a.smtp_authentication,a.smtp_username,c,a.connection_timeout||30,a.max_retries||3,+(!1!==a.is_active),a.updated_by||null,a.profile_key]),d[0].id;{let[d]=await b.query(`INSERT INTO email_profiles (
          profile_key, profile_name, provider_type, email_address, from_name,
          reply_to, smtp_host, smtp_port, smtp_encryption, smtp_authentication,
          smtp_username, smtp_password, connection_timeout, max_retries,
          is_active, created_by
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,[a.profile_key,a.profile_name,a.provider_type,a.email_address,a.from_name,a.reply_to||null,a.smtp_host,a.smtp_port,a.smtp_encryption,+!!a.smtp_authentication,a.smtp_username,c,a.connection_timeout||30,a.max_retries||3,+(!1!==a.is_active),a.updated_by||null]);return d.insertId}}finally{b.release()}}async function p(a,b){let c=await n(a);if(!c)return{success:!1,message:"Email profile not found or inactive"};try{let d=i().createTransport({host:c.smtp_host,port:c.smtp_port,secure:"ssl"===c.smtp_encryption,auth:c.smtp_authentication?{user:c.smtp_username,pass:c.smtp_password_decrypted}:void 0,connectionTimeout:1e3*(c.connection_timeout||30),greetingTimeout:15e3,socketTimeout:45e3});if(await d.verify(),b){let a=new Date().toLocaleString("en-GB",{day:"2-digit",month:"short",year:"numeric",hour:"2-digit",minute:"2-digit",second:"2-digit"});await d.sendMail({from:`"${c.from_name}" <${c.email_address}>`,replyTo:c.reply_to||c.email_address,to:b,subject:`Test Email from ${c.profile_name}`,html:`
          <!DOCTYPE html>
          <html>
          <head>
            <style>
              body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; line-height: 1.6; color: #333; }
              .container { max-width: 600px; margin: 0 auto; padding: 20px; }
              .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 30px; text-align: center; border-radius: 8px 8px 0 0; }
              .content { background: #f9fafb; padding: 30px; border-radius: 0 0 8px 8px; }
              .info-box { background: white; border-left: 4px solid #667eea; padding: 15px; margin: 15px 0; border-radius: 4px; }
              .info-label { font-weight: 600; color: #667eea; font-size: 12px; text-transform: uppercase; }
              .info-value { color: #374151; margin-top: 5px; }
              .success-badge { background: #d1fae5; color: #065f46; padding: 8px 16px; border-radius: 20px; display: inline-block; font-weight: 600; font-size: 14px; }
              .footer { text-align: center; margin-top: 20px; padding-top: 20px; border-top: 1px solid #e5e7eb; color: #6b7280; font-size: 12px; }
            </style>
          </head>
          <body>
            <div class="container">
              <div class="header">
                <h1 style="margin: 0; font-size: 24px;">✅ Test Email Successful</h1>
                <p style="margin: 10px 0 0 0; opacity: 0.9;">SMTP Configuration Verified</p>
              </div>
              <div class="content">
                <div style="text-align: center; margin-bottom: 20px;">
                  <span class="success-badge">✓ Connection Verified</span>
                </div>
                
                <p style="font-size: 14px; color: #374151;">
                  This is a test email to confirm that your SMTP configuration is working correctly.
                </p>

                <div class="info-box">
                  <div class="info-label">Email Profile</div>
                  <div class="info-value">${c.profile_name}</div>
                </div>

                <div class="info-box">
                  <div class="info-label">From Address</div>
                  <div class="info-value">${c.email_address}</div>
                </div>

                <div class="info-box">
                  <div class="info-label">SMTP Server</div>
                  <div class="info-value">${c.smtp_host}:${c.smtp_port} (${c.smtp_encryption.toUpperCase()})</div>
                </div>

                <div class="info-box">
                  <div class="info-label">Test Date & Time</div>
                  <div class="info-value">${a}</div>
                </div>

                <div style="background: #eff6ff; border: 1px solid #bfdbfe; padding: 15px; border-radius: 4px; margin-top: 20px;">
                  <p style="margin: 0; font-size: 13px; color: #1e40af;">
                    <strong>✓ Success!</strong> If you received this email, your SMTP configuration is working perfectly.
                  </p>
                </div>

                <div class="footer">
                  <p style="margin: 0;">This is an automated test email from <strong>ANSAR TECHNOLOGIES</strong></p>
                  <p style="margin: 5px 0 0 0;">Email Profile Management System</p>
                </div>
              </div>
            </div>
          </body>
          </html>
        `,text:`
Test Email Successful

This is a test email to confirm that your SMTP configuration is working correctly.

Email Profile: ${c.profile_name}
From Address: ${c.email_address}
SMTP Server: ${c.smtp_host}:${c.smtp_port} (${c.smtp_encryption.toUpperCase()})
Test Date & Time: ${a}

If you received this email, your SMTP configuration is working perfectly.

---
This is an automated test email from ANSAR TECHNOLOGIES
Email Profile Management System
        `})}let e=await j.getConnection();try{await e.query(`UPDATE email_profiles SET 
          last_test_at = NOW(),
          test_status = 'success',
          test_message = ?
        WHERE profile_key = ?`,[b?`Test email sent to ${b}`:"Connection successful",a])}finally{e.release()}return{success:!0,message:b?`Test email sent successfully to ${b}`:"SMTP connection successful"}}catch(c){let b=await j.getConnection();try{await b.query(`UPDATE email_profiles SET 
          last_test_at = NOW(),
          test_status = 'failed',
          test_message = ?
        WHERE profile_key = ?`,[c.message||"Connection failed",a])}finally{b.release()}return{success:!1,message:c.message||"SMTP connection failed"}}}async function q(a,b){let c=await j.getConnection();try{let[d]=await c.query("UPDATE email_profiles SET is_active = ?, updated_at = NOW() WHERE profile_key = ?",[+!!b,a]);return d.affectedRows>0}finally{c.release()}}},3498:a=>{a.exports=require("mysql2/promise")},21572:a=>{a.exports=require("nodemailer")},55511:a=>{a.exports=require("crypto")},71068:(a,b,c)=>{c.r(b),c.d(b,{config:()=>q,default:()=>p,handler:()=>s});var d={};c.r(d),c.d(d,{default:()=>m});var e=c(29046),f=c(8667),g=c(33480),h=c(86435),i=c(88251),j=c(2066);async function k(a){if(!a)return{valid:!1,username:null,adminId:null};try{let b=await (0,i.P)("SELECT username FROM admin_sessions WHERE hash = ? LIMIT 1",[a]);if(!Array.isArray(b)||0===b.length)return{valid:!1,username:null,adminId:null};let{username:c}=b[0],d=await (0,i.P)("SELECT id FROM admins WHERE username = ? LIMIT 1",[c]);if(!Array.isArray(d)||0===d.length)return{valid:!1,username:c,adminId:null};return{valid:!0,username:c,adminId:d[0].id}}catch(a){return console.error("Error verifying admin session:",a),{valid:!1,username:null,adminId:null}}}async function l(a){try{let b=await (0,i.P)(`
        SELECT DISTINCT p.name
        FROM permissions p
        JOIN role_permissions rp ON p.id = rp.permission_id
        JOIN admin_roles ar ON rp.role_id = ar.role_id
        JOIN admins a ON ar.admin_id = a.id
        WHERE a.id = ?
      `,[a]);return Array.isArray(b)?b.map(a=>a.name):[]}catch(a){return console.error("Get permissions error:",a),[]}}async function m(a,b){try{let c=a.headers.authorization?.replace("Bearer ","")||"",{valid:d,username:e,adminId:f}=await k(c);if(!d||!f)return b.status(401).json({error:"Unauthorized"});let g=await l(f);if(!g.includes("email_profiles_view"))return b.status(403).json({error:"Forbidden: Insufficient permissions"});if("GET"===a.method){let a=(await (0,j.A5)()).map(a=>({...a,smtp_password:"********"}));return b.status(200).json({success:!0,profiles:a})}if("POST"===a.method){if(!g.includes("email_profiles_edit"))return b.status(403).json({error:"Forbidden: Insufficient permissions"});let{profile_key:c,profile_name:d,provider_type:f,email_address:h,from_name:i,reply_to:k,smtp_host:l,smtp_port:m,smtp_encryption:n,smtp_authentication:o,smtp_username:p,smtp_password:q,connection_timeout:r,max_retries:s,is_active:t}=a.body;if(!c||!d||!f||!h||!i)return b.status(400).json({error:"Missing required fields: profile_key, profile_name, provider_type, email_address, from_name"});if(!l||!m||!n||!p||!q)return b.status(400).json({error:"Missing required SMTP fields"});let u=l,v=m,w=n;"gmail"===f&&(u="smtp.gmail.com",v=587,w="tls");let x=await (0,j.Xv)({profile_key:c,profile_name:d,provider_type:f,email_address:h,from_name:i,reply_to:k||null,smtp_host:u,smtp_port:parseInt(v),smtp_encryption:w,smtp_authentication:!1!==o,smtp_username:p,smtp_password:q,connection_timeout:r?parseInt(r):30,max_retries:s?parseInt(s):3,is_active:!1!==t,updated_by:e});return b.status(200).json({success:!0,message:"Email profile saved successfully",profile_id:x})}return b.status(405).json({error:"Method not allowed"})}catch(a){return console.error("[Email Profiles API] Error:",a),b.status(500).json({error:"Internal server error",details:a.message})}}var n=c(58112),o=c(18766);let p=(0,h.M)(d,"default"),q=(0,h.M)(d,"config"),r=new g.PagesAPIRouteModule({definition:{kind:f.A.PAGES_API,page:"/api/admin/email-profiles",pathname:"/api/admin/email-profiles",bundlePath:"",filename:""},userland:d,distDir:".next",relativeProjectDir:""});async function s(a,b,c){let d=await r.prepare(a,b,{srcPage:"/api/admin/email-profiles"});if(!d){b.statusCode=400,b.end("Bad Request"),null==c.waitUntil||c.waitUntil.call(c,Promise.resolve());return}let{query:f,params:g,prerenderManifest:h,routerServerContext:i}=d;try{let c=a.method||"GET",d=(0,n.getTracer)(),e=d.getActiveScopeSpan(),j=r.instrumentationOnRequestError.bind(r),k=async e=>r.render(a,b,{query:{...f,...g},params:g,allowedRevalidateHeaderKeys:[],multiZoneDraftMode:!1,trustHostHeader:!1,previewProps:h.preview,propagateError:!1,dev:r.isDev,page:"/api/admin/email-profiles",internalRevalidate:null==i?void 0:i.revalidate,onError:(...b)=>j(a,...b)}).finally(()=>{if(!e)return;e.setAttributes({"http.status_code":b.statusCode,"next.rsc":!1});let f=d.getRootSpanAttributes();if(!f)return;if(f.get("next.span_type")!==o.BaseServerSpan.handleRequest)return void console.warn(`Unexpected root span type '${f.get("next.span_type")}'. Please report this Next.js issue https://github.com/vercel/next.js`);let g=f.get("next.route");if(g){let a=`${c} ${g}`;e.setAttributes({"next.route":g,"http.route":g,"next.span_name":a}),e.updateName(a)}else e.updateName(`${c} ${a.url}`)});e?await k(e):await d.withPropagatedContext(a.headers,()=>d.trace(o.BaseServerSpan.handleRequest,{spanName:`${c} ${a.url}`,kind:n.SpanKind.SERVER,attributes:{"http.method":c,"http.target":a.url}},k))}catch(a){if(r.isDev)throw a;(0,e.sendError)(b,500,"Internal Server Error")}finally{null==c.waitUntil||c.waitUntil.call(c,Promise.resolve())}}},75600:a=>{a.exports=require("next/dist/compiled/next-server/pages-api.runtime.prod.js")},88251:(a,b,c)=>{c.d(b,{A:()=>g,P:()=>f});var d=c(3498);let e=c.n(d)().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0});async function f(a,b){let[c]=b&&b.length>0?await e.query(a,b):await e.query(a);return c}let g=e}};var b=require("../../../webpack-api-runtime.js");b.C(a);var c=b.X(0,[7169],()=>b(b.s=71068));module.exports=c})();