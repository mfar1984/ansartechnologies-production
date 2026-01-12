"use strict";(()=>{var a={};a.id=9837,a.ids=[9837],a.modules={3498:a=>{a.exports=require("mysql2/promise")},36800:(a,b,c)=>{c.r(b),c.d(b,{config:()=>o,default:()=>n,handler:()=>q});var d={};c.r(d),c.d(d,{default:()=>k});var e=c(29046),f=c(8667),g=c(33480),h=c(86435),i=c(88251);async function j(a){try{let b=await (0,i.P)("SELECT username, expires_at FROM admin_sessions WHERE hash = ? LIMIT 1",[a]);if(b&&b.length>0)return new Date(b[0].expires_at)>new Date;return!1}catch(a){return console.error("Session verification error:",a),!1}}async function k(a,b){try{if("GET"!==a.method)return b.status(405).json({success:!1,message:"Method not allowed"});let c=a.query.hash;if(!c||"string"!=typeof c)return b.status(401).json({success:!1,message:"Unauthorized"});if(!await j(c))return b.status(401).json({success:!1,message:"Invalid or expired session"});for(let a of(await (0,i.P)(`
      INSERT INTO permissions (module, action, name, description)
      SELECT 'helpdesk_clients', 'view', 'helpdesk_clients_view', 'View helpdesk clients'
      FROM DUAL
      WHERE NOT EXISTS (
        SELECT 1 FROM permissions WHERE module = 'helpdesk_clients' AND action = 'view' LIMIT 1
      )
    `),await (0,i.P)(`
      INSERT INTO permissions (module, action, name, description)
      SELECT 'helpdesk_clients', 'edit', 'helpdesk_clients_edit', 'Edit helpdesk clients'
      FROM DUAL
      WHERE NOT EXISTS (
        SELECT 1 FROM permissions WHERE module = 'helpdesk_clients' AND action = 'edit' LIMIT 1
      )
    `),await (0,i.P)(`
      INSERT INTO permissions (module, action, name, description)
      SELECT 'helpdesk_clients', 'delete', 'helpdesk_clients_delete', 'Delete helpdesk clients'
      FROM DUAL
      WHERE NOT EXISTS (
        SELECT 1 FROM permissions WHERE module = 'helpdesk_clients' AND action = 'delete' LIMIT 1
      )
    `),[{action:"view",name:"procurement_view",description:"View procurement requests"},{action:"create",name:"procurement_create",description:"Create procurement requests"},{action:"edit",name:"procurement_edit",description:"Edit procurement requests"},{action:"delete",name:"procurement_delete",description:"Delete procurement requests"},{action:"approve",name:"procurement_approve",description:"Approve procurement requests"}]))await (0,i.P)(`
        INSERT INTO permissions (module, action, name, description, category)
        SELECT 'procurement', ?, ?, ?, 'web_tools'
        FROM DUAL
        WHERE NOT EXISTS (
          SELECT 1 FROM permissions WHERE module = 'procurement' AND action = ? LIMIT 1
        )
      `,[a.action,a.name,a.description,a.action]);let d=await (0,i.P)(`
      SELECT id, module, action, name, description, category
      FROM permissions
      ORDER BY module, action
    `),e={};return["dashboard","career","applicants","career_archive","employees","leave","claims","overtime","expenses","kpi_templates","kpi_periods","kpi_assignments","kpi_reviews","kpi_competencies","kpi_grades","payroll","achievement","certificates","downloads","news","procurement","projects","helpdesk","helpdesk_clients","global-config","integration","role-groups","users","activity-logs"].forEach(a=>{e[a]=[]}),d.forEach(a=>{e[a.module]||e[a.module]||(e[a.module]=[]),e[a.module].push(a)}),b.status(200).json({success:!0,permissions:d,grouped:e})}catch(a){return console.error("Permissions API error:",a),b.status(500).json({success:!1,message:"Internal server error"})}}var l=c(58112),m=c(18766);let n=(0,h.M)(d,"default"),o=(0,h.M)(d,"config"),p=new g.PagesAPIRouteModule({definition:{kind:f.A.PAGES_API,page:"/api/admin/permissions",pathname:"/api/admin/permissions",bundlePath:"",filename:""},userland:d,distDir:".next",relativeProjectDir:""});async function q(a,b,c){let d=await p.prepare(a,b,{srcPage:"/api/admin/permissions"});if(!d){b.statusCode=400,b.end("Bad Request"),null==c.waitUntil||c.waitUntil.call(c,Promise.resolve());return}let{query:f,params:g,prerenderManifest:h,routerServerContext:i}=d;try{let c=a.method||"GET",d=(0,l.getTracer)(),e=d.getActiveScopeSpan(),j=p.instrumentationOnRequestError.bind(p),k=async e=>p.render(a,b,{query:{...f,...g},params:g,allowedRevalidateHeaderKeys:[],multiZoneDraftMode:!1,trustHostHeader:!1,previewProps:h.preview,propagateError:!1,dev:p.isDev,page:"/api/admin/permissions",internalRevalidate:null==i?void 0:i.revalidate,onError:(...b)=>j(a,...b)}).finally(()=>{if(!e)return;e.setAttributes({"http.status_code":b.statusCode,"next.rsc":!1});let f=d.getRootSpanAttributes();if(!f)return;if(f.get("next.span_type")!==m.BaseServerSpan.handleRequest)return void console.warn(`Unexpected root span type '${f.get("next.span_type")}'. Please report this Next.js issue https://github.com/vercel/next.js`);let g=f.get("next.route");if(g){let a=`${c} ${g}`;e.setAttributes({"next.route":g,"http.route":g,"next.span_name":a}),e.updateName(a)}else e.updateName(`${c} ${a.url}`)});e?await k(e):await d.withPropagatedContext(a.headers,()=>d.trace(m.BaseServerSpan.handleRequest,{spanName:`${c} ${a.url}`,kind:l.SpanKind.SERVER,attributes:{"http.method":c,"http.target":a.url}},k))}catch(a){if(p.isDev)throw a;(0,e.sendError)(b,500,"Internal Server Error")}finally{null==c.waitUntil||c.waitUntil.call(c,Promise.resolve())}}},75600:a=>{a.exports=require("next/dist/compiled/next-server/pages-api.runtime.prod.js")},88251:(a,b,c)=>{c.d(b,{A:()=>g,P:()=>f});var d=c(3498);let e=c.n(d)().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0});async function f(a,b){let[c]=b&&b.length>0?await e.query(a,b):await e.query(a);return c}let g=e}};var b=require("../../../webpack-api-runtime.js");b.C(a);var c=b.X(0,[7169],()=>b(b.s=36800));module.exports=c})();