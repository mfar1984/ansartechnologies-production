"use strict";(()=>{var a={};a.id=4501,a.ids=[4501],a.modules={3498:a=>{a.exports=require("mysql2/promise")},21572:a=>{a.exports=require("nodemailer")},29021:a=>{a.exports=require("fs")},33873:a=>{a.exports=require("path")},40880:(a,b,c)=>{c.a(a,async(a,d)=>{try{c.r(b),c.d(b,{config:()=>o,default:()=>n,handler:()=>m});var e=c(29046),f=c(8667),g=c(33480),h=c(86435),i=c(68771),j=c(58112),k=c(18766),l=a([i]);i=(l.then?(await l)():l)[0];let n=(0,h.M)(i,"default"),o=(0,h.M)(i,"config"),p=new g.PagesAPIRouteModule({definition:{kind:f.A.PAGES_API,page:"/api/public/procurement/register",pathname:"/api/public/procurement/register",bundlePath:"",filename:""},userland:i,distDir:".next",relativeProjectDir:""});async function m(a,b,c){let d=await p.prepare(a,b,{srcPage:"/api/public/procurement/register"});if(!d){b.statusCode=400,b.end("Bad Request"),null==c.waitUntil||c.waitUntil.call(c,Promise.resolve());return}let{query:f,params:g,prerenderManifest:h,routerServerContext:i}=d;try{let c=a.method||"GET",d=(0,j.getTracer)(),e=d.getActiveScopeSpan(),l=p.instrumentationOnRequestError.bind(p),m=async e=>p.render(a,b,{query:{...f,...g},params:g,allowedRevalidateHeaderKeys:[],multiZoneDraftMode:!1,trustHostHeader:!1,previewProps:h.preview,propagateError:!1,dev:p.isDev,page:"/api/public/procurement/register",internalRevalidate:null==i?void 0:i.revalidate,onError:(...b)=>l(a,...b)}).finally(()=>{if(!e)return;e.setAttributes({"http.status_code":b.statusCode,"next.rsc":!1});let f=d.getRootSpanAttributes();if(!f)return;if(f.get("next.span_type")!==k.BaseServerSpan.handleRequest)return void console.warn(`Unexpected root span type '${f.get("next.span_type")}'. Please report this Next.js issue https://github.com/vercel/next.js`);let g=f.get("next.route");if(g){let a=`${c} ${g}`;e.setAttributes({"next.route":g,"http.route":g,"next.span_name":a}),e.updateName(a)}else e.updateName(`${c} ${a.url}`)});e?await m(e):await d.withPropagatedContext(a.headers,()=>d.trace(k.BaseServerSpan.handleRequest,{spanName:`${c} ${a.url}`,kind:j.SpanKind.SERVER,attributes:{"http.method":c,"http.target":a.url}},m))}catch(a){if(p.isDev)throw a;(0,e.sendError)(b,500,"Internal Server Error")}finally{null==c.waitUntil||c.waitUntil.call(c,Promise.resolve())}}d()}catch(a){d(a)}})},67313:a=>{a.exports=import("formidable")},68771:(a,b,c)=>{c.a(a,async(a,d)=>{try{c.r(b),c.d(b,{config:()=>n,default:()=>m});var e=c(67313),f=c(88251),g=c(79748),h=c(33873),i=c(29021),j=c(21572),k=c.n(j),l=a([e]);e=(l.then?(await l)():l)[0];let n={api:{bodyParser:!1}};async function m(a,b){if("POST"!==a.method)return b.status(405).json({success:!1,message:"Method not allowed"});try{let d=(0,h.join)(process.cwd(),"public","uploads","procurement");(0,i.existsSync)(d)||await (0,g.mkdir)(d,{recursive:!0});let j=(0,e.default)({uploadDir:d,keepExtensions:!0,maxFileSize:0xa00000,multiples:!0}),[l,m]=await new Promise((b,c)=>{j.parse(a,(a,d,e)=>{a?c(a):b([d,e])})}),n=a=>{let b=l[a];return Array.isArray(b)?b[0]||null:b||null},o=function(){let a=Date.now().toString().slice(-8),b=Math.floor(1e3*Math.random()).toString().padStart(3,"0");return`PROC-${a}-${b}`}(),p=a=>{let b=m[a];if(!b)return null;let d=Array.isArray(b)?b[0]:b;return d&&d.size>0?c(33873).basename(d.filepath):null},q={doc_ssm:p("doc_ssm"),doc_profile:p("doc_profile"),doc_mof:p("doc_mof"),doc_cidb:p("doc_cidb"),doc_financial:p("doc_financial"),doc_bank:p("doc_bank")},r=m.doc_others;r&&(q.doc_others=(Array.isArray(r)?r:[r]).filter(a=>a&&a.size>0).map(a=>c(33873).basename(a.filepath))),await (0,f.P)(`INSERT INTO procurement_applications (
        application_no, company_name, ssm_number, company_type, incorporation_date,
        business_address, city, state, postcode, office_phone, mobile_phone, email, website,
        mof_number, cidb_number, cidb_grade, bumiputera_status, paid_up_capital,
        num_employees, annual_turnover, years_in_business,
        bank_name, bank_account_number, bank_account_name,
        service_civil, service_mne, service_ict, service_pmc, service_trading, service_others,
        nature_of_business, products_services,
        director_name, director_ic, director_position, director_contact,
        attachments, status, submitted_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())`,[o,n("company_name"),n("ssm_number"),n("company_type"),n("incorporation_date"),n("business_address"),n("city"),n("state"),n("postcode"),n("office_phone"),n("mobile_phone"),n("email"),n("website"),n("mof_number"),n("cidb_number"),n("cidb_grade"),n("bumiputera_status"),n("paid_up_capital"),n("num_employees"),n("annual_turnover"),n("years_in_business"),n("bank_name"),n("bank_account_number"),n("bank_account_name"),"on"===n("service_civil")?"Yes":"No","on"===n("service_mne")?"Yes":"No","on"===n("service_ict")?"Yes":"No","on"===n("service_pmc")?"Yes":"No","on"===n("service_trading")?"Yes":"No","on"===n("service_others")?"Yes":"No",n("nature_of_business"),n("products_services"),n("director_name"),n("director_ic"),n("director_position"),n("director_contact"),JSON.stringify(q),"pending"]);let s=k().createTransport({service:"gmail",auth:{user:"hr@ansartechnologies.my",pass:"toim jetm qyps youu"}}),t=`
<!DOCTYPE html>
<html>
<head>
  <style>
    body { font-family: Arial, sans-serif; line-height: 1.6; color: #333; }
    .container { max-width: 800px; margin: 0 auto; padding: 20px; }
    .header { background-color: #007bff; color: white; padding: 20px; text-align: center; }
    .section { margin: 20px 0; padding: 15px; background-color: #f8f9fa; border-left: 4px solid #007bff; }
    .section h2 { margin-top: 0; color: #007bff; font-size: 18px; }
    table { width: 100%; border-collapse: collapse; }
    td { padding: 8px; border-bottom: 1px solid #ddd; }
    td:first-child { font-weight: bold; width: 40%; }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <h1>New Supplier Registration</h1>
      <p>Application No: ${o}</p>
    </div>

    <div class="section">
      <h2>📋 Company Information</h2>
      <table>
        <tr><td>Company Name</td><td>${n("company_name")}</td></tr>
        <tr><td>SSM Number</td><td>${n("ssm_number")}</td></tr>
        <tr><td>Email</td><td>${n("email")}</td></tr>
        <tr><td>Phone</td><td>${n("office_phone")}</td></tr>
        <tr><td>City, State</td><td>${n("city")}, ${n("state")}</td></tr>
      </table>
    </div>

    <div class="section">
      <h2>🔧 Services Interested</h2>
      <ul>
        ${"on"===n("service_civil")?"<li>Civil Engineering</li>":""}
        ${"on"===n("service_mne")?"<li>Mechanical & Electrical Engineering</li>":""}
        ${"on"===n("service_ict")?"<li>ICT Engineering</li>":""}
        ${"on"===n("service_pmc")?"<li>Project Management & Consultancy</li>":""}
        ${"on"===n("service_trading")?"<li>General Trading</li>":""}
        ${"on"===n("service_others")?"<li>Others</li>":""}
      </ul>
    </div>

    <div style="margin-top: 30px; padding: 15px; background-color: #d1ecf1; border-left: 4px solid #0dcaf0;">
      <p><strong>📝 Action Required:</strong> Please review this application in the Procurement Management system.</p>
      <p>Documents have been uploaded and stored in the system.</p>
    </div>

    <div style="margin-top: 20px; text-align: center; color: #666; font-size: 12px;">
      <p>Submitted on: ${new Date().toLocaleString("en-MY",{timeZone:"Asia/Kuala_Lumpur"})}</p>
    </div>
  </div>
</body>
</html>
    `;try{await s.sendMail({from:'"ANSAR TECHNOLOGIES Procurement Portal" <hr@ansartechnologies.my>',to:"hr@ansartechnologies.my",subject:`New Supplier Registration: ${n("company_name")} (${o})`,html:t})}catch(a){console.error("Email notification error:",a)}let u=`
<!DOCTYPE html>
<html>
<head>
  <style>
    body { font-family: Arial, sans-serif; line-height: 1.6; color: #333; margin: 0; padding: 0; }
    .container { max-width: 600px; margin: 0 auto; }
    .header { background: linear-gradient(135deg, #007bff 0%, #0056b3 100%); color: white; padding: 40px 20px; text-align: center; }
    .content { padding: 30px 20px; background-color: #ffffff; }
    .success-icon { text-align: center; margin: 20px 0; }
    h2 { color: #007bff; text-align: center; }
    .info-box { background-color: #f8f9fa; border-left: 4px solid #007bff; padding: 15px; margin: 20px 0; }
    .footer { background-color: #343a40; color: #ffffff; padding: 20px; text-align: center; font-size: 12px; }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <h1>ANSAR TECHNOLOGIES SDN. BHD.</h1>
      <p>Procurement Portal</p>
    </div>

    <div class="content">
      <h2>✓ Registration Received Successfully!</h2>
      
      <p>Dear <strong>${n("company_name")}</strong>,</p>
      
      <p>Thank you for your interest in becoming a registered supplier with ANSAR TECHNOLOGIES SDN. BHD.</p>
      
      <div class="info-box">
        <p><strong>Application No:</strong> ${o}</p>
        <p><strong>Submitted:</strong> ${new Date().toLocaleString("en-MY",{timeZone:"Asia/Kuala_Lumpur"})}</p>
      </div>

      <p>Our procurement team will review your application within 5-7 working days. You will be notified via email once the review is complete.</p>

      <p style="color: #666; font-size: 13px; margin-top: 30px;">
        <strong>Need assistance?</strong> Contact us at hr@ansartechnologies.my or call 03-8959 0530.
      </p>
    </div>

    <div class="footer">
      <p><strong>ANSAR TECHNOLOGIES SDN. BHD.</strong></p>
      <p style="font-size: 11px;">( 940482-W / 201101012342 )</p>
      <p>\xa9 ${new Date().getFullYear()} ANSAR TECHNOLOGIES. All rights reserved.</p>
    </div>
  </div>
</body>
</html>
    `;try{await s.sendMail({from:'"ANSAR TECHNOLOGIES Procurement Team" <hr@ansartechnologies.my>',to:n("email"),subject:"Registration Confirmed - ANSAR TECHNOLOGIES Supplier Portal",html:u})}catch(a){console.error("Client email error:",a)}return b.status(200).json({success:!0,message:"Registration submitted successfully",application_no:o})}catch(a){return console.error("Procurement registration error:",a),b.status(500).json({success:!1,message:a instanceof Error?a.message:"Failed to process registration"})}}d()}catch(a){d(a)}})},75600:a=>{a.exports=require("next/dist/compiled/next-server/pages-api.runtime.prod.js")},79748:a=>{a.exports=require("fs/promises")},88251:(a,b,c)=>{c.d(b,{A:()=>g,P:()=>f});var d=c(3498);let e=c.n(d)().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0});async function f(a,b){let[c]=b&&b.length>0?await e.query(a,b):await e.query(a);return c}let g=e}};var b=require("../../../../webpack-api-runtime.js");b.C(a);var c=b.X(0,[7169],()=>b(b.s=40880));module.exports=c})();