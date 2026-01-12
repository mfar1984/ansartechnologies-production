"use strict";(()=>{var a={};a.id=7544,a.ids=[7544],a.modules={3498:a=>{a.exports=require("mysql2/promise")},66882:(a,b,c)=>{c.r(b),c.d(b,{config:()=>n,default:()=>m,handler:()=>p});var d={};c.r(d),c.d(d,{default:()=>j});var e=c(29046),f=c(8667),g=c(33480),h=c(86435),i=c(88251);async function j(a,b){if("GET"===a.method)try{let{customer_id:c,quotation_id:d}=a.query;if(c&&!d){let a=await (0,i.P)(`SELECT
            q.id,
            q.quotation_no,
            q.quotation_date,
            q.total_amount,
            q.status,
            q.converted_to_cash_sale_id,
            q.conversion_status
          FROM sales_quotations q
          WHERE q.customer_id = ?
            AND q.status = 'approved'
          ORDER BY q.quotation_date DESC`,[c]);return b.status(200).json(a)}if(d){let a=await (0,i.P)(`SELECT
            q.*,
            c.code as customer_code,
            c.name as customer_name,
            ca.address_line_1,
            ca.address_line_2,
            ca.city,
            ca.state,
            ca.postcode,
            ca.country
          FROM sales_quotations q
          LEFT JOIN customers c ON q.customer_id = c.id
          LEFT JOIN customer_addresses ca ON c.id = ca.customer_id AND ca.address_type = 'billing'
          WHERE q.id = ?`,[d]);if(0===a.length)return b.status(404).json({error:"Quotation not found"});let c=a[0];return c.items=await (0,i.P)("SELECT * FROM sales_quotation_items WHERE quotation_id = ? ORDER BY line_no",[d]),b.status(200).json(c)}return b.status(400).json({error:"customer_id or quotation_id is required"})}catch(a){return console.error("Transfer from Quotation Error:",a),b.status(500).json({error:a.message})}return b.status(405).json({error:"Method not allowed"})}var k=c(58112),l=c(18766);let m=(0,h.M)(d,"default"),n=(0,h.M)(d,"config"),o=new g.PagesAPIRouteModule({definition:{kind:f.A.PAGES_API,page:"/api/accounting/sales/cash-sales/transfer-from-quotation",pathname:"/api/accounting/sales/cash-sales/transfer-from-quotation",bundlePath:"",filename:""},userland:d,distDir:".next",relativeProjectDir:""});async function p(a,b,c){let d=await o.prepare(a,b,{srcPage:"/api/accounting/sales/cash-sales/transfer-from-quotation"});if(!d){b.statusCode=400,b.end("Bad Request"),null==c.waitUntil||c.waitUntil.call(c,Promise.resolve());return}let{query:f,params:g,prerenderManifest:h,routerServerContext:i}=d;try{let c=a.method||"GET",d=(0,k.getTracer)(),e=d.getActiveScopeSpan(),j=o.instrumentationOnRequestError.bind(o),m=async e=>o.render(a,b,{query:{...f,...g},params:g,allowedRevalidateHeaderKeys:[],multiZoneDraftMode:!1,trustHostHeader:!1,previewProps:h.preview,propagateError:!1,dev:o.isDev,page:"/api/accounting/sales/cash-sales/transfer-from-quotation",internalRevalidate:null==i?void 0:i.revalidate,onError:(...b)=>j(a,...b)}).finally(()=>{if(!e)return;e.setAttributes({"http.status_code":b.statusCode,"next.rsc":!1});let f=d.getRootSpanAttributes();if(!f)return;if(f.get("next.span_type")!==l.BaseServerSpan.handleRequest)return void console.warn(`Unexpected root span type '${f.get("next.span_type")}'. Please report this Next.js issue https://github.com/vercel/next.js`);let g=f.get("next.route");if(g){let a=`${c} ${g}`;e.setAttributes({"next.route":g,"http.route":g,"next.span_name":a}),e.updateName(a)}else e.updateName(`${c} ${a.url}`)});e?await m(e):await d.withPropagatedContext(a.headers,()=>d.trace(l.BaseServerSpan.handleRequest,{spanName:`${c} ${a.url}`,kind:k.SpanKind.SERVER,attributes:{"http.method":c,"http.target":a.url}},m))}catch(a){if(o.isDev)throw a;(0,e.sendError)(b,500,"Internal Server Error")}finally{null==c.waitUntil||c.waitUntil.call(c,Promise.resolve())}}},75600:a=>{a.exports=require("next/dist/compiled/next-server/pages-api.runtime.prod.js")},88251:(a,b,c)=>{c.d(b,{A:()=>g,P:()=>f});var d=c(3498);let e=c.n(d)().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0});async function f(a,b){let[c]=b&&b.length>0?await e.query(a,b):await e.query(a);return c}let g=e}};var b=require("../../../../../webpack-api-runtime.js");b.C(a);var c=b.X(0,[7169],()=>b(b.s=66882));module.exports=c})();