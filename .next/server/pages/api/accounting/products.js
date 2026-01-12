"use strict";(()=>{var a={};a.id=6811,a.ids=[6811],a.modules={3498:a=>{a.exports=require("mysql2/promise")},75600:a=>{a.exports=require("next/dist/compiled/next-server/pages-api.runtime.prod.js")},88251:(a,b,c)=>{c.d(b,{A:()=>g,P:()=>f});var d=c(3498);let e=c.n(d)().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0});async function f(a,b){let[c]=b&&b.length>0?await e.query(a,b):await e.query(a);return c}let g=e},91323:(a,b,c)=>{c.r(b),c.d(b,{config:()=>n,default:()=>m,handler:()=>p});var d={};c.r(d),c.d(d,{default:()=>j});var e=c(29046),f=c(8667),g=c(33480),h=c(86435),i=c(88251);async function j(a,b){if("GET"===a.method)try{let{search:c,category:d,active:e}=a.query,f=`
        SELECT
          p.*,
          u.name as uom_name,
          bu.name as base_uom_name,
          sg.code as stock_group_code,
          sg.name as stock_group_name,
          c.code as classification_code_name,
          c.name as classification_name,
          st.tax_code as supply_tax_code,
          st.description as supply_tax_name,
          st.rate as supply_tax_rate,
          pt.tax_code as purchase_tax_code,
          pt.description as purchase_tax_name,
          pt.rate as purchase_tax_rate,
          t.tax_code,
          t.description as tax_name,
          t.rate as tax_rate,
          ra.code as revenue_account_code,
          ra.name as revenue_account_name
        FROM products p
        LEFT JOIN accounting_uom u ON p.uom_id = u.id
        LEFT JOIN accounting_uom bu ON p.base_uom_id = bu.id
        LEFT JOIN stock_groups sg ON p.stock_group_id = sg.id
        LEFT JOIN classifications c ON p.classification_id = c.id
        LEFT JOIN accounting_tax st ON p.supply_tax_id = st.id
        LEFT JOIN accounting_tax pt ON p.purchase_tax_id = pt.id
        LEFT JOIN accounting_tax t ON p.tax_code_id = t.id
        LEFT JOIN chart_of_accounts ra ON p.revenue_account_id = ra.id
        WHERE 1=1
      `,g=[];if(c&&"string"==typeof c){f+=" AND (p.code LIKE ? OR p.name LIKE ?)";let a=`%${c}%`;g.push(a,a)}d&&"string"==typeof d&&(f+=" AND p.category = ?",g.push(d)),e&&"string"==typeof e&&"all"!==e&&(f+=" AND p.is_active = ?",g.push(+("true"===e))),f+=" ORDER BY p.code ASC";let h=await (0,i.P)(f,g);return b.status(200).json(h)}catch(a){return console.error("Get Products Error:",a),b.status(500).json({error:a.message})}if("POST"===a.method)try{let{code:c,name:d,description:e,category:f,subcategory:g,classification_code:h,stock_group_id:j,classification_id:k,uom_id:l,uom_name:m,base_uom_id:n,unit_price:o,selling_price:p,purchase_price:q,standard_cost:r,cost_price:s,supply_tax_id:t,purchase_tax_id:u,tax_code_id:v,is_taxable:w,stock_control:x,costing_method:y,contain_serial_no:z,revenue_account_id:A,expense_account_id:B,track_inventory:C,current_stock:D,reorder_level:E,is_active:F,created_by:G}=a.body;if(!c||!d)return b.status(400).json({error:"Code and Name are required"});if((await (0,i.P)("SELECT id FROM products WHERE code = ?",[c])).length>0)return b.status(400).json({error:"Product code already exists"});let H=await (0,i.P)(`INSERT INTO products (
          code, name, description, category, subcategory, classification_code,
          stock_group_id, classification_id, uom_id, uom_name, base_uom_id,
          unit_price, selling_price, purchase_price, standard_cost, cost_price,
          supply_tax_id, purchase_tax_id, tax_code_id, is_taxable,
          stock_control, costing_method, contain_serial_no,
          revenue_account_id, expense_account_id, track_inventory, current_stock,
          reorder_level, is_active, created_by
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,[c,d,e,f,g,h,j,k,l,m,n,o||0,p||0,q||0,r||0,s||0,t,u,v,+(!1!==w),+!!x,y||"Fixed Cost",+!!z,A,B,+!!C,D||0,E||0,+(!1!==F),G]),I=await (0,i.P)("SELECT * FROM products WHERE id = ?",[H.insertId]);return b.status(201).json(I[0])}catch(a){return console.error("Create Product Error:",a),b.status(500).json({error:a.message})}if("PUT"===a.method)try{let{id:c}=a.query,{code:d,name:e,description:f,category:g,subcategory:h,classification_code:j,stock_group_id:k,classification_id:l,uom_id:m,uom_name:n,base_uom_id:o,unit_price:p,selling_price:q,purchase_price:r,standard_cost:s,cost_price:t,supply_tax_id:u,purchase_tax_id:v,tax_code_id:w,is_taxable:x,stock_control:y,costing_method:z,contain_serial_no:A,revenue_account_id:B,expense_account_id:C,track_inventory:D,current_stock:E,reorder_level:F,is_active:G}=a.body;if(!c)return b.status(400).json({error:"Product ID is required"});let H=await (0,i.P)("SELECT id FROM products WHERE id = ?",[c]);if(0===H.length)return b.status(404).json({error:"Product not found"});if(d&&(await (0,i.P)("SELECT id FROM products WHERE code = ? AND id != ?",[d,c])).length>0)return b.status(400).json({error:"Product code already exists"});await (0,i.P)(`UPDATE products SET
          code = COALESCE(?, code), name = COALESCE(?, name), description = ?,
          category = ?, subcategory = ?, classification_code = ?,
          stock_group_id = ?, classification_id = ?,
          uom_id = ?, uom_name = ?, base_uom_id = ?,
          unit_price = COALESCE(?, unit_price), selling_price = COALESCE(?, selling_price),
          purchase_price = COALESCE(?, purchase_price), standard_cost = COALESCE(?, standard_cost),
          cost_price = COALESCE(?, cost_price),
          supply_tax_id = ?, purchase_tax_id = ?, tax_code_id = ?, is_taxable = COALESCE(?, is_taxable),
          stock_control = COALESCE(?, stock_control), costing_method = COALESCE(?, costing_method),
          contain_serial_no = COALESCE(?, contain_serial_no),
          revenue_account_id = ?, expense_account_id = ?,
          track_inventory = COALESCE(?, track_inventory), current_stock = COALESCE(?, current_stock),
          reorder_level = COALESCE(?, reorder_level), is_active = COALESCE(?, is_active)
        WHERE id = ?`,[d,e,f,g,h,j,k,l,m,n,o,p,q,r,s,t,u,v,w,+!!x,+!!y,z,+!!A,B,C,+!!D,E,F,+!!G,c]);let I=await (0,i.P)("SELECT * FROM products WHERE id = ?",[c]);return b.status(200).json(I[0])}catch(a){return console.error("Update Product Error:",a),b.status(500).json({error:a.message})}if("DELETE"===a.method)try{let{id:c}=a.query;if(!c)return b.status(400).json({error:"Product ID is required"});let d=await (0,i.P)("SELECT id FROM products WHERE id = ?",[c]);if(0===d.length)return b.status(404).json({error:"Product not found"});return await (0,i.P)("DELETE FROM products WHERE id = ?",[c]),b.status(200).json({message:"Product deleted successfully"})}catch(a){return console.error("Delete Product Error:",a),b.status(500).json({error:a.message})}return b.setHeader("Allow",["GET","POST","PUT","DELETE"]),b.status(405).json({error:`Method ${a.method} Not Allowed`})}var k=c(58112),l=c(18766);let m=(0,h.M)(d,"default"),n=(0,h.M)(d,"config"),o=new g.PagesAPIRouteModule({definition:{kind:f.A.PAGES_API,page:"/api/accounting/products",pathname:"/api/accounting/products",bundlePath:"",filename:""},userland:d,distDir:".next",relativeProjectDir:""});async function p(a,b,c){let d=await o.prepare(a,b,{srcPage:"/api/accounting/products"});if(!d){b.statusCode=400,b.end("Bad Request"),null==c.waitUntil||c.waitUntil.call(c,Promise.resolve());return}let{query:f,params:g,prerenderManifest:h,routerServerContext:i}=d;try{let c=a.method||"GET",d=(0,k.getTracer)(),e=d.getActiveScopeSpan(),j=o.instrumentationOnRequestError.bind(o),m=async e=>o.render(a,b,{query:{...f,...g},params:g,allowedRevalidateHeaderKeys:[],multiZoneDraftMode:!1,trustHostHeader:!1,previewProps:h.preview,propagateError:!1,dev:o.isDev,page:"/api/accounting/products",internalRevalidate:null==i?void 0:i.revalidate,onError:(...b)=>j(a,...b)}).finally(()=>{if(!e)return;e.setAttributes({"http.status_code":b.statusCode,"next.rsc":!1});let f=d.getRootSpanAttributes();if(!f)return;if(f.get("next.span_type")!==l.BaseServerSpan.handleRequest)return void console.warn(`Unexpected root span type '${f.get("next.span_type")}'. Please report this Next.js issue https://github.com/vercel/next.js`);let g=f.get("next.route");if(g){let a=`${c} ${g}`;e.setAttributes({"next.route":g,"http.route":g,"next.span_name":a}),e.updateName(a)}else e.updateName(`${c} ${a.url}`)});e?await m(e):await d.withPropagatedContext(a.headers,()=>d.trace(l.BaseServerSpan.handleRequest,{spanName:`${c} ${a.url}`,kind:k.SpanKind.SERVER,attributes:{"http.method":c,"http.target":a.url}},m))}catch(a){if(o.isDev)throw a;(0,e.sendError)(b,500,"Internal Server Error")}finally{null==c.waitUntil||c.waitUntil.call(c,Promise.resolve())}}}};var b=require("../../../webpack-api-runtime.js");b.C(a);var c=b.X(0,[7169],()=>b(b.s=91323));module.exports=c})();