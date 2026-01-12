"use strict";(()=>{var a={};a.id=2271,a.ids=[2271],a.modules={3498:a=>{a.exports=require("mysql2/promise")},5965:(a,b,c)=>{c.r(b),c.d(b,{config:()=>n,default:()=>m,handler:()=>p});var d={};c.r(d),c.d(d,{default:()=>j});var e=c(29046),f=c(8667),g=c(33480),h=c(86435),i=c(88251);async function j(a,b){if("GET"===a.method)try{let{customer_id:c}=a.query;if(!c)return b.status(400).json({error:"Customer ID is required"});let d=await (0,i.P)(`SELECT 
          pq.id,
          pq.quotation_no,
          pq.quotation_date,
          pq.customer_id,
          pq.customer_code,
          pq.customer_name,
          pq.customer_address,
          pq.contact_person,
          pq.contact_phone,
          pq.currency,
          pq.exchange_rate,
          pq.payment_term_id,
          pq.payment_term_description,
          pq.location,
          pq.salesperson,
          pq.tags,
          pq.remark,
          pq.subtotal,
          pq.tax_amount,
          pq.total_amount,
          pq.tax_mode,
          pt.code as payment_term_code
        FROM sales_pre_quotations pq
        LEFT JOIN accounting_payment_terms pt ON pq.payment_term_id = pt.id
        WHERE pq.customer_id = ? 
        AND pq.status = 'sent'
        AND pq.id NOT IN (
          SELECT source_pre_quotation_id 
          FROM sales_quotations 
          WHERE source_pre_quotation_id IS NOT NULL
        )
        ORDER BY pq.quotation_date DESC`,[c]);return b.status(200).json(d)}catch(a){return console.error("Get Pre-Quotations for Transfer Error:",a),b.status(500).json({error:a.message})}if("POST"===a.method)try{let{pre_quotation_id:c}=a.body;if(!c)return b.status(400).json({error:"Pre-quotation ID is required"});let d=await (0,i.P)("SELECT * FROM sales_pre_quotations WHERE id = ? AND status = ?",[c,"sent"]);if(0===d.length)return b.status(404).json({error:"Approved pre-quotation not found"});let e=d[0];if((await (0,i.P)("SELECT id FROM sales_quotations WHERE source_pre_quotation_id = ?",[c])).length>0)return b.status(400).json({error:"This pre-quotation has already been converted to quotation"});let f=await (0,i.P)("SELECT * FROM sales_pre_quotation_items WHERE pre_quotation_id = ? ORDER BY line_no",[c]);return b.status(200).json({header:e,items:f})}catch(a){return console.error("Get Pre-Quotation Details Error:",a),b.status(500).json({error:a.message})}return b.status(405).json({error:"Method not allowed"})}var k=c(58112),l=c(18766);let m=(0,h.M)(d,"default"),n=(0,h.M)(d,"config"),o=new g.PagesAPIRouteModule({definition:{kind:f.A.PAGES_API,page:"/api/accounting/sales/quotations/transfer-from-pre-quotation",pathname:"/api/accounting/sales/quotations/transfer-from-pre-quotation",bundlePath:"",filename:""},userland:d,distDir:".next",relativeProjectDir:""});async function p(a,b,c){let d=await o.prepare(a,b,{srcPage:"/api/accounting/sales/quotations/transfer-from-pre-quotation"});if(!d){b.statusCode=400,b.end("Bad Request"),null==c.waitUntil||c.waitUntil.call(c,Promise.resolve());return}let{query:f,params:g,prerenderManifest:h,routerServerContext:i}=d;try{let c=a.method||"GET",d=(0,k.getTracer)(),e=d.getActiveScopeSpan(),j=o.instrumentationOnRequestError.bind(o),m=async e=>o.render(a,b,{query:{...f,...g},params:g,allowedRevalidateHeaderKeys:[],multiZoneDraftMode:!1,trustHostHeader:!1,previewProps:h.preview,propagateError:!1,dev:o.isDev,page:"/api/accounting/sales/quotations/transfer-from-pre-quotation",internalRevalidate:null==i?void 0:i.revalidate,onError:(...b)=>j(a,...b)}).finally(()=>{if(!e)return;e.setAttributes({"http.status_code":b.statusCode,"next.rsc":!1});let f=d.getRootSpanAttributes();if(!f)return;if(f.get("next.span_type")!==l.BaseServerSpan.handleRequest)return void console.warn(`Unexpected root span type '${f.get("next.span_type")}'. Please report this Next.js issue https://github.com/vercel/next.js`);let g=f.get("next.route");if(g){let a=`${c} ${g}`;e.setAttributes({"next.route":g,"http.route":g,"next.span_name":a}),e.updateName(a)}else e.updateName(`${c} ${a.url}`)});e?await m(e):await d.withPropagatedContext(a.headers,()=>d.trace(l.BaseServerSpan.handleRequest,{spanName:`${c} ${a.url}`,kind:k.SpanKind.SERVER,attributes:{"http.method":c,"http.target":a.url}},m))}catch(a){if(o.isDev)throw a;(0,e.sendError)(b,500,"Internal Server Error")}finally{null==c.waitUntil||c.waitUntil.call(c,Promise.resolve())}}},75600:a=>{a.exports=require("next/dist/compiled/next-server/pages-api.runtime.prod.js")},88251:(a,b,c)=>{c.d(b,{A:()=>g,P:()=>f});var d=c(3498);let e=c.n(d)().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0});async function f(a,b){let[c]=b&&b.length>0?await e.query(a,b):await e.query(a);return c}let g=e}};var b=require("../../../../../webpack-api-runtime.js");b.C(a);var c=b.X(0,[7169],()=>b(b.s=5965));module.exports=c})();