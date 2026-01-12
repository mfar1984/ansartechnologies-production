"use strict";(()=>{var a={};a.id=6077,a.ids=[6077],a.modules={3498:a=>{a.exports=require("mysql2/promise")},60379:(a,b,c)=>{c.d(b,{_m:()=>d});function d(a,b){return a.includes(b)}},75600:a=>{a.exports=require("next/dist/compiled/next-server/pages-api.runtime.prod.js")},76700:(a,b,c)=>{c.r(b),c.d(b,{config:()=>q,default:()=>p,handler:()=>s});var d={};c.r(d),c.d(d,{default:()=>m});var e=c(29046),f=c(8667),g=c(33480),h=c(86435),i=c(88251),j=c(60379);async function k(a){if(!a)return null;let[b]=await i.A.query("SELECT username, expires_at FROM admin_sessions WHERE hash = ?",[a]);if(!b||0===b.length)return null;let c=b[0];return new Date(c.expires_at)<new Date?null:c}async function l(a){let b=await i.A.getConnection();try{let[c]=await b.query("SELECT id FROM admins WHERE username = ? LIMIT 1",[a]);if(!c||0===c.length)return[];let d=c[0].id,[e]=await b.query(`
      SELECT DISTINCT p.module, p.action FROM permissions p
      INNER JOIN role_permissions rp ON p.id = rp.permission_id
      INNER JOIN admin_roles ar ON rp.role_id = ar.role_id
      WHERE ar.admin_id = ?
    `,[d]);return e.map(a=>`${a.module}_${a.action}`)}finally{b.release()}}async function m(a,b){if("GET"!==a.method)return b.status(405).json({error:"Method not allowed"});let{hash:c,employee_id:d,month:e}=a.query,f=await k(c);if(!f)return b.status(401).json({error:"Unauthorized"});let g=await l(f.username);if(!(0,j._m)(g,"overtime_view"))return b.status(403).json({error:"Forbidden"});if(!d||!e)return b.status(400).json({error:"employee_id and month are required"});try{let[a]=await i.A.query(`SELECT e.id, e.full_name, e.employee_id as employee_number, e.basic_salary, 
              COALESCE(d.name, 'N/A') as department, e.position
       FROM employees e
       LEFT JOIN departments d ON e.department_id = d.id
       WHERE e.id = ? LIMIT 1`,[d]);if(!a||0===a.length)return b.status(404).json({error:"Employee not found"});let c=a[0],[f]=await i.A.query(`SELECT 
        oa.id,
        oa.overtime_number,
        oa.project_name,
        oa.overtime_date,
        oa.start_time,
        oa.end_time,
        oa.total_hours,
        oa.hourly_rate,
        oa.overtime_rate_id,
        oa.total_amount,
        oa.reason,
        oa.remarks,
        oa.status,
        oa.applied_date,
        oa.reviewed_by,
        oa.reviewed_date,
        oa.review_remarks,
        oa.payment_date,
        otr.name as rate_name,
        otr.rate_multiplier,
        reviewer.username as reviewer_name
      FROM overtime_applications oa
      LEFT JOIN overtime_rates otr ON oa.overtime_rate_id = otr.id
      LEFT JOIN admins reviewer ON oa.reviewed_by = reviewer.id
      WHERE oa.employee_id = ?
        AND DATE_FORMAT(oa.overtime_date, '%Y-%m') = ?
      ORDER BY oa.overtime_date DESC, oa.overtime_number DESC`,[d,e]),g={total_applications:f.length,total_hours:f.reduce((a,b)=>a+parseFloat(b.total_hours||0),0),total_amount:f.reduce((a,b)=>a+parseFloat(b.total_amount||0),0),status_counts:{pending:f.filter(a=>"pending"===a.status).length,approved:f.filter(a=>"approved"===a.status).length,rejected:f.filter(a=>"rejected"===a.status).length,paid:f.filter(a=>"paid"===a.status).length,cancelled:f.filter(a=>"cancelled"===a.status).length}};return b.status(200).json({employee:{id:c.id,full_name:c.full_name,employee_number:c.employee_number,basic_salary:parseFloat(c.basic_salary),department:c.department,position:c.position},month:e,summary:g,applications:f.map(a=>({id:a.id,overtime_number:a.overtime_number,project_name:a.project_name,overtime_date:a.overtime_date,start_time:a.start_time,end_time:a.end_time,total_hours:parseFloat(a.total_hours),hourly_rate:parseFloat(a.hourly_rate),overtime_rate_id:a.overtime_rate_id,rate_name:a.rate_name,rate_multiplier:a.rate_multiplier?parseFloat(a.rate_multiplier):null,total_amount:parseFloat(a.total_amount),reason:a.reason,remarks:a.remarks,status:a.status,applied_date:a.applied_date,reviewed_by:a.reviewed_by,reviewer_name:a.reviewer_name,reviewed_date:a.reviewed_date,review_remarks:a.review_remarks,payment_date:a.payment_date}))})}catch(a){return console.error("Overtime details error:",a),b.status(500).json({error:"Failed to fetch overtime details"})}}var n=c(58112),o=c(18766);let p=(0,h.M)(d,"default"),q=(0,h.M)(d,"config"),r=new g.PagesAPIRouteModule({definition:{kind:f.A.PAGES_API,page:"/api/admin/overtime/details",pathname:"/api/admin/overtime/details",bundlePath:"",filename:""},userland:d,distDir:".next",relativeProjectDir:""});async function s(a,b,c){let d=await r.prepare(a,b,{srcPage:"/api/admin/overtime/details"});if(!d){b.statusCode=400,b.end("Bad Request"),null==c.waitUntil||c.waitUntil.call(c,Promise.resolve());return}let{query:f,params:g,prerenderManifest:h,routerServerContext:i}=d;try{let c=a.method||"GET",d=(0,n.getTracer)(),e=d.getActiveScopeSpan(),j=r.instrumentationOnRequestError.bind(r),k=async e=>r.render(a,b,{query:{...f,...g},params:g,allowedRevalidateHeaderKeys:[],multiZoneDraftMode:!1,trustHostHeader:!1,previewProps:h.preview,propagateError:!1,dev:r.isDev,page:"/api/admin/overtime/details",internalRevalidate:null==i?void 0:i.revalidate,onError:(...b)=>j(a,...b)}).finally(()=>{if(!e)return;e.setAttributes({"http.status_code":b.statusCode,"next.rsc":!1});let f=d.getRootSpanAttributes();if(!f)return;if(f.get("next.span_type")!==o.BaseServerSpan.handleRequest)return void console.warn(`Unexpected root span type '${f.get("next.span_type")}'. Please report this Next.js issue https://github.com/vercel/next.js`);let g=f.get("next.route");if(g){let a=`${c} ${g}`;e.setAttributes({"next.route":g,"http.route":g,"next.span_name":a}),e.updateName(a)}else e.updateName(`${c} ${a.url}`)});e?await k(e):await d.withPropagatedContext(a.headers,()=>d.trace(o.BaseServerSpan.handleRequest,{spanName:`${c} ${a.url}`,kind:n.SpanKind.SERVER,attributes:{"http.method":c,"http.target":a.url}},k))}catch(a){if(r.isDev)throw a;(0,e.sendError)(b,500,"Internal Server Error")}finally{null==c.waitUntil||c.waitUntil.call(c,Promise.resolve())}}},88251:(a,b,c)=>{c.d(b,{A:()=>g,P:()=>f});var d=c(3498);let e=c.n(d)().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0});async function f(a,b){let[c]=b&&b.length>0?await e.query(a,b):await e.query(a);return c}let g=e}};var b=require("../../../../webpack-api-runtime.js");b.C(a);var c=b.X(0,[7169],()=>b(b.s=76700));module.exports=c})();