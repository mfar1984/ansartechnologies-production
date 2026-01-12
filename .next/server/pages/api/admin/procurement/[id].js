"use strict";(()=>{var a={};a.id=931,a.ids=[931],a.modules={3498:a=>{a.exports=require("mysql2/promise")},21572:a=>{a.exports=require("nodemailer")},56745:(a,b,c)=>{c.r(b),c.d(b,{config:()=>q,default:()=>p,handler:()=>s});var d={};c.r(d),c.d(d,{default:()=>m});var e=c(29046),f=c(8667),g=c(33480),h=c(86435),i=c(88251),j=c(21572),k=c.n(j);async function l(a){try{let b=await (0,i.P)("SELECT username, expires_at FROM admin_sessions WHERE hash = ? LIMIT 1",[a]);if(b&&b.length>0)return new Date(b[0].expires_at)>new Date;return!1}catch(a){return console.error("Session verification error:",a),!1}}async function m(a,b){let{id:c,hash:d}=a.query;if(!await l(d))return b.status(401).json({error:"Unauthorized"});if("GET"===a.method)try{let a=await (0,i.P)("SELECT * FROM procurement_applications WHERE id = ?",[c]);if(0===a.length)return b.status(404).json({error:"Application not found"});return b.status(200).json(a[0])}catch(a){return console.error("Error fetching application:",a),b.status(500).json({error:"Failed to fetch application"})}if("PATCH"===a.method)try{let{status:d,lo_value:e,approval_notes:f,rejection_reason:g}=a.body,h=await (0,i.P)("SELECT * FROM procurement_applications WHERE id = ?",[c]);if(0===h.length)return b.status(404).json({error:"Application not found"});let j=h[0];if("approved"===d){await (0,i.P)(`UPDATE procurement_applications 
           SET status = 'approved', lo_value = ?, approval_notes = ?, approval_date = NOW(), updated_at = NOW()
           WHERE id = ?`,[e,f,c]);try{let a=k().createTransport({service:"gmail",auth:{user:"hr@ansartechnologies.my",pass:"toim jetm qyps youu"}}),b=`
<!DOCTYPE html>
<html>
<head>
  <style>
    body { font-family: Arial, sans-serif; line-height: 1.6; color: #333; }
    .container { max-width: 600px; margin: 0 auto; }
    .header { background: linear-gradient(135deg, #28a745 0%, #20c997 100%); color: white; padding: 40px 20px; text-align: center; }
    .content { padding: 30px 20px; background-color: #ffffff; }
    .success-box { background-color: #d4edda; border-left: 4px solid #28a745; padding: 15px; margin: 20px 0; }
    .lo-value { font-size: 24px; font-weight: bold; color: #28a745; text-align: center; margin: 20px 0; }
    table { width: 100%; border-collapse: collapse; margin: 20px 0; }
    td { padding: 12px; border-bottom: 1px solid #ddd; }
    td:first-child { font-weight: bold; width: 40%; background-color: #f8f9fa; }
    .footer { background-color: #343a40; color: #ffffff; padding: 20px; text-align: center; font-size: 12px; }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <h1>🎉 Supplier Application Approved!</h1>
      <p>ANSAR TECHNOLOGIES SDN. BHD.</p>
    </div>

    <div class="content">
      <p>Dear <strong>${j.company_name}</strong>,</p>
      
      <div class="success-box">
        <p style="margin: 0;"><strong>✓ Congratulations!</strong> Your supplier registration has been approved.</p>
      </div>

      <table>
        <tr><td>Application No</td><td>${j.application_no}</td></tr>
        <tr><td>Company Name</td><td>${j.company_name}</td></tr>
        <tr><td>Status</td><td><span style="color: #28a745; font-weight: bold;">APPROVED</span></td></tr>
        <tr><td>Approval Date</td><td>${new Date().toLocaleString("en-MY",{timeZone:"Asia/Kuala_Lumpur"})}</td></tr>
      </table>

      <h3 style="color: #007bff; margin-top: 30px;">Local Order (LO) Authorization</h3>
      <div class="lo-value">
        RM ${parseFloat(e).toLocaleString("en-MY",{minimumFractionDigits:2,maximumFractionDigits:2})}
      </div>
      <p style="text-align: center; color: #666; font-size: 13px;">Maximum value per Local Order</p>

      ${f?`
      <div style="background-color: #fff3cd; border-left: 4px solid #ffc107; padding: 15px; margin: 20px 0;">
        <p style="margin: 0;"><strong>📝 Notes from Procurement Team:</strong></p>
        <p style="margin: 10px 0 0 0;">${f}</p>
      </div>
      `:""}

      <h3 style="color: #007bff; margin-top: 30px;">What's Next?</h3>
      <ul>
        <li>You are now an approved supplier for ANSAR TECHNOLOGIES SDN. BHD.</li>
        <li>You can participate in Local Order (LO) procurement processes up to the authorized value.</li>
        <li>Our procurement team will contact you for upcoming projects and opportunities.</li>
        <li>Please ensure all company information and certifications are kept up to date.</li>
      </ul>

      <div style="background-color: #e7f3ff; border: 1px solid #007bff; border-radius: 5px; padding: 20px; margin: 20px 0;">
        <h4 style="margin-top: 0; color: #007bff;">📞 Contact Information</h4>
        <p><strong>Email:</strong> hr@ansartechnologies.my</p>
        <p><strong>Phone:</strong> 03-8959 0530</p>
        <p><strong>Office Hours:</strong> Monday - Friday, 9:00 AM - 6:00 PM</p>
      </div>

      <p style="color: #666; font-size: 13px; margin-top: 30px;">
        We look forward to a successful business partnership with your company.
      </p>
    </div>

    <div class="footer">
      <p><strong>ANSAR TECHNOLOGIES SDN. BHD.</strong></p>
      <p style="font-size: 11px;">( 940482-W / 201101012342 )</p>
      <p>B2-1-34, TINGKAT 1, JALAN PINGGIRAN 1/3<br>
      TAMAN PINGGIRAN PUTRA, 43300 SERI KEMBANGAN<br>
      SELANGOR, MALAYSIA</p>
      <p>\xa9 ${new Date().getFullYear()} ANSAR TECHNOLOGIES. All rights reserved.</p>
    </div>
  </div>
</body>
</html>
          `;await a.sendMail({from:'"ANSAR TECHNOLOGIES Procurement Team" <hr@ansartechnologies.my>',to:j.email,subject:`Supplier Application Approved - LO Authorization RM ${parseFloat(e).toLocaleString("en-MY")}`,html:b})}catch(a){console.error("Approval email error:",a)}}else if("rejected"===d){await (0,i.P)(`UPDATE procurement_applications 
           SET status = 'rejected', rejection_reason = ?, rejected_date = NOW(), updated_at = NOW()
           WHERE id = ?`,[g,c]);try{let a=k().createTransport({service:"gmail",auth:{user:"hr@ansartechnologies.my",pass:"toim jetm qyps youu"}}),b=`
<!DOCTYPE html>
<html>
<head>
  <style>
    body { font-family: Arial, sans-serif; line-height: 1.6; color: #333; }
    .container { max-width: 600px; margin: 0 auto; }
    .header { background-color: #6c757d; color: white; padding: 40px 20px; text-align: center; }
    .content { padding: 30px 20px; background-color: #ffffff; }
    table { width: 100%; border-collapse: collapse; margin: 20px 0; }
    td { padding: 12px; border-bottom: 1px solid #ddd; }
    td:first-child { font-weight: bold; width: 40%; background-color: #f8f9fa; }
    .footer { background-color: #343a40; color: #ffffff; padding: 20px; text-align: center; font-size: 12px; }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <h1>Supplier Application Status Update</h1>
      <p>ANSAR TECHNOLOGIES SDN. BHD.</p>
    </div>

    <div class="content">
      <p>Dear <strong>${j.company_name}</strong>,</p>
      
      <p>Thank you for your interest in becoming a registered supplier with ANSAR TECHNOLOGIES SDN. BHD.</p>

      <p>After careful review of your application, we regret to inform you that we are unable to proceed with your registration at this time.</p>

      <table>
        <tr><td>Application No</td><td>${j.application_no}</td></tr>
        <tr><td>Company Name</td><td>${j.company_name}</td></tr>
        <tr><td>Review Date</td><td>${new Date().toLocaleString("en-MY",{timeZone:"Asia/Kuala_Lumpur"})}</td></tr>
      </table>

      ${g?`
      <div style="background-color: #fff3cd; border-left: 4px solid #ffc107; padding: 15px; margin: 20px 0;">
        <p style="margin: 0;"><strong>📝 Feedback:</strong></p>
        <p style="margin: 10px 0 0 0;">${g}</p>
      </div>
      `:""}

      <p>We encourage you to reapply in the future if your business circumstances change or if you can address the concerns mentioned.</p>

      <div style="background-color: #f8f9fa; border: 1px solid #dee2e6; border-radius: 5px; padding: 20px; margin: 20px 0;">
        <h4 style="margin-top: 0;">📞 Questions?</h4>
        <p>For more information, please contact our procurement team:</p>
        <p><strong>Email:</strong> hr@ansartechnologies.my</p>
        <p><strong>Phone:</strong> 03-8959 0530</p>
      </div>

      <p style="color: #666; font-size: 13px; margin-top: 30px;">
        We appreciate your interest in ANSAR TECHNOLOGIES and wish you success in your business endeavors.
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
          `;await a.sendMail({from:'"ANSAR TECHNOLOGIES Procurement Team" <hr@ansartechnologies.my>',to:j.email,subject:"Supplier Application Status Update",html:b})}catch(a){console.error("Rejection email error:",a)}}return b.status(200).json({success:!0,message:"Application updated successfully"})}catch(a){return console.error("Error updating application:",a),b.status(500).json({error:"Failed to update application"})}if("DELETE"===a.method)try{return await (0,i.P)("DELETE FROM procurement_applications WHERE id = ?",[c]),b.status(200).json({success:!0,message:"Application deleted successfully"})}catch(a){return console.error("Error deleting application:",a),b.status(500).json({error:"Failed to delete application"})}return b.status(405).json({error:"Method not allowed"})}var n=c(58112),o=c(18766);let p=(0,h.M)(d,"default"),q=(0,h.M)(d,"config"),r=new g.PagesAPIRouteModule({definition:{kind:f.A.PAGES_API,page:"/api/admin/procurement/[id]",pathname:"/api/admin/procurement/[id]",bundlePath:"",filename:""},userland:d,distDir:".next",relativeProjectDir:""});async function s(a,b,c){let d=await r.prepare(a,b,{srcPage:"/api/admin/procurement/[id]"});if(!d){b.statusCode=400,b.end("Bad Request"),null==c.waitUntil||c.waitUntil.call(c,Promise.resolve());return}let{query:f,params:g,prerenderManifest:h,routerServerContext:i}=d;try{let c=a.method||"GET",d=(0,n.getTracer)(),e=d.getActiveScopeSpan(),j=r.instrumentationOnRequestError.bind(r),k=async e=>r.render(a,b,{query:{...f,...g},params:g,allowedRevalidateHeaderKeys:[],multiZoneDraftMode:!1,trustHostHeader:!1,previewProps:h.preview,propagateError:!1,dev:r.isDev,page:"/api/admin/procurement/[id]",internalRevalidate:null==i?void 0:i.revalidate,onError:(...b)=>j(a,...b)}).finally(()=>{if(!e)return;e.setAttributes({"http.status_code":b.statusCode,"next.rsc":!1});let f=d.getRootSpanAttributes();if(!f)return;if(f.get("next.span_type")!==o.BaseServerSpan.handleRequest)return void console.warn(`Unexpected root span type '${f.get("next.span_type")}'. Please report this Next.js issue https://github.com/vercel/next.js`);let g=f.get("next.route");if(g){let a=`${c} ${g}`;e.setAttributes({"next.route":g,"http.route":g,"next.span_name":a}),e.updateName(a)}else e.updateName(`${c} ${a.url}`)});e?await k(e):await d.withPropagatedContext(a.headers,()=>d.trace(o.BaseServerSpan.handleRequest,{spanName:`${c} ${a.url}`,kind:n.SpanKind.SERVER,attributes:{"http.method":c,"http.target":a.url}},k))}catch(a){if(r.isDev)throw a;(0,e.sendError)(b,500,"Internal Server Error")}finally{null==c.waitUntil||c.waitUntil.call(c,Promise.resolve())}}},75600:a=>{a.exports=require("next/dist/compiled/next-server/pages-api.runtime.prod.js")},88251:(a,b,c)=>{c.d(b,{A:()=>g,P:()=>f});var d=c(3498);let e=c.n(d)().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0});async function f(a,b){let[c]=b&&b.length>0?await e.query(a,b):await e.query(a);return c}let g=e}};var b=require("../../../../webpack-api-runtime.js");b.C(a);var c=b.X(0,[7169],()=>b(b.s=56745));module.exports=c})();