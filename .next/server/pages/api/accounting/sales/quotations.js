"use strict";(()=>{var a={};a.id=6397,a.ids=[6397],a.modules={3498:a=>{a.exports=require("mysql2/promise")},45150:(a,b,c)=>{c.r(b),c.d(b,{config:()=>o,default:()=>n,handler:()=>q});var d={};c.r(d),c.d(d,{default:()=>k});var e=c(29046),f=c(8667),g=c(33480),h=c(86435),i=c(88251);async function j(a,b,c){try{let d=await (0,i.P)("SELECT prefix, padding FROM accounting_document_numbers WHERE module = ? AND type = ?",[a,b]);if(0===d.length)throw Error("Document number configuration not found");let e=d[0].prefix;if(d[0].padding,!c.startsWith(e))throw Error(`Invalid document number format. Expected prefix: ${e}`);let f=c.substring(e.length);if(!/^\d+$/.test(f))throw Error("Invalid document number format. Number part must contain only digits.");let g=parseInt(f,10),h=f.length,j=String(g+1),k=Math.max(h,j.length),l=e+j.padStart(k,"0");return await (0,i.P)("UPDATE accounting_document_numbers SET last_number_used = ?, next_number = ?, padding = ? WHERE module = ? AND type = ?",[c,l,k,a,b]),console.log(`Document number updated: ${c} (padding: ${h}) -> ${l} (padding: ${k})`),l}catch(a){throw console.error("Error updating document number:",a),a}}async function k(a,b){if("GET"===a.method)try{let{search:c,status:d,id:e}=a.query;if(e){let a=await (0,i.P)(`SELECT 
            q.*,
            c.code as customer_code,
            c.name as customer_name,
            pt.description as payment_term_description
          FROM sales_quotations q
          LEFT JOIN customers c ON q.customer_id = c.id
          LEFT JOIN accounting_payment_terms pt ON q.payment_term_id = pt.id
          WHERE q.id = ?`,[e]);if(0===a.length)return b.status(404).json({error:"Quotation not found"});let c=await (0,i.P)("SELECT * FROM sales_quotation_items WHERE quotation_id = ? ORDER BY line_no",[e]);return b.status(200).json({...a[0],items:c})}let f=`
        SELECT 
          q.*,
          c.code as customer_code,
          c.name as customer_name,
          pt.description as payment_term_description
        FROM sales_quotations q
        LEFT JOIN customers c ON q.customer_id = c.id
        LEFT JOIN accounting_payment_terms pt ON q.payment_term_id = pt.id
        WHERE 1=1
      `,g=[];c&&(f+=" AND (q.quotation_no LIKE ? OR c.name LIKE ?)",g.push(`%${c}%`,`%${c}%`)),d&&"all"!==d&&(f+=" AND q.status = ?",g.push(d)),f+=" ORDER BY q.quotation_date DESC, q.quotation_no DESC";let h=await (0,i.P)(f,g);return b.status(200).json(h)}catch(a){return console.error("Get Quotations Error:",a),b.status(500).json({error:a.message})}if("POST"===a.method)try{let{quotation_date:c,valid_until:d,customer_id:e,contact_person:f,contact_phone:g,currency:h,exchange_rate:k,payment_term_id:l,location:m,salesperson:n,tags:o,remark:p,subtotal:q,tax_amount:r,total_amount:s,tax_mode:t,status:u,source_pre_quotation_id:v,items:w,created_by:x}=a.body;if(!c||!e)return b.status(400).json({error:"Quotation date and customer are required"});let y="";try{await (0,i.P)("LOCK TABLES accounting_document_numbers WRITE, sales_quotations WRITE, sales_quotation_items WRITE, customers READ, customer_addresses READ, accounting_payment_terms READ");let a=await (0,i.P)("SELECT next_number, prefix, padding FROM accounting_document_numbers WHERE module = ? AND type = ? FOR UPDATE",["SALES","Sales Quotation"]);if(0===a.length)throw Error("Document number configuration not found for Sales Quotation");y=a[0].next_number;let z=await (0,i.P)("SELECT code, name FROM customers WHERE id = ?",[e]);if(0===z.length)throw Error("Customer not found");let A=z[0],B=await (0,i.P)(`SELECT
            CONCAT_WS(', ',
              NULLIF(address_line_1, ''),
              NULLIF(address_line_2, ''),
              NULLIF(city, ''),
              NULLIF(state, ''),
              NULLIF(postcode, ''),
              NULLIF(country, '')
            ) as full_address
          FROM customer_addresses
          WHERE customer_id = ? AND address_type = 'billing' AND is_default = 1
          LIMIT 1`,[e]),C=B.length>0?B[0].full_address:"",D="";if(l){let a=await (0,i.P)("SELECT description FROM accounting_payment_terms WHERE id = ?",[l]);a.length>0&&(D=a[0].description)}let E=(await (0,i.P)(`INSERT INTO sales_quotations (
            quotation_no, quotation_date, valid_until, customer_id, customer_code, customer_name, customer_address,
            contact_person, contact_phone, currency, exchange_rate, payment_term_id, payment_term_description,
            location, salesperson, tags, remark, subtotal, tax_amount, total_amount, tax_mode, status,
            source_pre_quotation_id, created_by
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,[y,c,d||null,e,A.code,A.name,C,f||"",g||"",h||"MYR",k||1,l||null,D,m||"",n||"",o||"",p||"",q||0,r||0,s||0,t||"exclusive",u||"draft",v||null,x||1])).insertId;if(w&&w.length>0)for(let a of w)await (0,i.P)(`INSERT INTO sales_quotation_items (
                quotation_id, line_no, product_id, item_code, description,
                quantity, uom, unit_price, discount_percent, discount_amount,
                tax_code_id, tax_code, tax_rate, tax_amount, line_total
              ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,[E,a.line_no,a.product_id||null,a.item_code||"",a.description||"",a.quantity||1,a.uom||"",a.unit_price||0,a.discount_percent||0,a.discount_amount||0,a.tax_code_id||null,a.tax_code||"",a.tax_rate||0,a.tax_amount||0,a.line_total||0]);return await j("SALES","Sales Quotation",y),await (0,i.P)("UNLOCK TABLES"),b.status(201).json({id:E,quotation_no:y,message:"Quotation created successfully"})}catch(a){throw await (0,i.P)("UNLOCK TABLES"),a}}catch(a){console.error("Create Quotation Error:",a);try{await (0,i.P)("UNLOCK TABLES")}catch(a){console.error("Error unlocking tables:",a)}if("ER_DUP_ENTRY"===a.code)return b.status(409).json({error:"Quotation number already exists"});return b.status(500).json({error:a.message})}if("PUT"===a.method)try{let{id:c,quotation_date:d,valid_until:e,customer_id:f,contact_person:g,contact_phone:h,currency:j,exchange_rate:k,payment_term_id:l,location:m,salesperson:n,tags:o,remark:p,subtotal:q,tax_amount:r,total_amount:s,tax_mode:t,status:u,items:v}=a.body;if(!c||!d||!f)return b.status(400).json({error:"ID, quotation date, and customer are required"});let w=await (0,i.P)("SELECT code, name FROM customers WHERE id = ?",[f]);if(0===w.length)return b.status(404).json({error:"Customer not found"});let x=w[0],y=await (0,i.P)(`SELECT
          CONCAT_WS(', ',
            NULLIF(address_line_1, ''),
            NULLIF(address_line_2, ''),
            NULLIF(city, ''),
            NULLIF(state, ''),
            NULLIF(postcode, ''),
            NULLIF(country, '')
          ) as full_address
        FROM customer_addresses
        WHERE customer_id = ? AND address_type = 'billing' AND is_default = 1
        LIMIT 1`,[f]),z=y.length>0?y[0].full_address:"",A="";if(l){let a=await (0,i.P)("SELECT description FROM accounting_payment_terms WHERE id = ?",[l]);a.length>0&&(A=a[0].description)}if(await (0,i.P)(`UPDATE sales_quotations SET
          quotation_date = ?, valid_until = ?, customer_id = ?, customer_code = ?, customer_name = ?, customer_address = ?,
          contact_person = ?, contact_phone = ?, currency = ?, exchange_rate = ?,
          payment_term_id = ?, payment_term_description = ?, location = ?, salesperson = ?,
          tags = ?, remark = ?, subtotal = ?, tax_amount = ?, total_amount = ?,
          tax_mode = ?, status = ?
        WHERE id = ?`,[d,e||null,f,x.code,x.name,z,g||"",h||"",j||"MYR",k||1,l||null,A,m||"",n||"",o||"",p||"",q||0,r||0,s||0,t||"exclusive",u||"draft",c]),await (0,i.P)("DELETE FROM sales_quotation_items WHERE quotation_id = ?",[c]),v&&v.length>0)for(let a of v)await (0,i.P)(`INSERT INTO sales_quotation_items (
              quotation_id, line_no, product_id, item_code, description,
              quantity, uom, unit_price, discount_percent, discount_amount,
              tax_code_id, tax_code, tax_rate, tax_amount, line_total
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,[c,a.line_no,a.product_id||null,a.item_code||"",a.description||"",a.quantity||1,a.uom||"",a.unit_price||0,a.discount_percent||0,a.discount_amount||0,a.tax_code_id||null,a.tax_code||"",a.tax_rate||0,a.tax_amount||0,a.line_total||0]);return b.status(200).json({message:"Quotation updated successfully"})}catch(a){return console.error("Update Quotation Error:",a),b.status(500).json({error:a.message})}if("DELETE"===a.method)try{let{id:c}=a.query;if(!c)return b.status(400).json({error:"Quotation ID is required"});let d=await (0,i.P)("SELECT id FROM sales_quotations WHERE id = ?",[c]);if(0===d.length)return b.status(404).json({error:"Quotation not found"});return await (0,i.P)("DELETE FROM sales_quotations WHERE id = ?",[c]),b.status(200).json({message:"Quotation deleted successfully"})}catch(a){return console.error("Delete Quotation Error:",a),b.status(500).json({error:a.message})}return b.status(405).json({error:"Method not allowed"})}var l=c(58112),m=c(18766);let n=(0,h.M)(d,"default"),o=(0,h.M)(d,"config"),p=new g.PagesAPIRouteModule({definition:{kind:f.A.PAGES_API,page:"/api/accounting/sales/quotations",pathname:"/api/accounting/sales/quotations",bundlePath:"",filename:""},userland:d,distDir:".next",relativeProjectDir:""});async function q(a,b,c){let d=await p.prepare(a,b,{srcPage:"/api/accounting/sales/quotations"});if(!d){b.statusCode=400,b.end("Bad Request"),null==c.waitUntil||c.waitUntil.call(c,Promise.resolve());return}let{query:f,params:g,prerenderManifest:h,routerServerContext:i}=d;try{let c=a.method||"GET",d=(0,l.getTracer)(),e=d.getActiveScopeSpan(),j=p.instrumentationOnRequestError.bind(p),k=async e=>p.render(a,b,{query:{...f,...g},params:g,allowedRevalidateHeaderKeys:[],multiZoneDraftMode:!1,trustHostHeader:!1,previewProps:h.preview,propagateError:!1,dev:p.isDev,page:"/api/accounting/sales/quotations",internalRevalidate:null==i?void 0:i.revalidate,onError:(...b)=>j(a,...b)}).finally(()=>{if(!e)return;e.setAttributes({"http.status_code":b.statusCode,"next.rsc":!1});let f=d.getRootSpanAttributes();if(!f)return;if(f.get("next.span_type")!==m.BaseServerSpan.handleRequest)return void console.warn(`Unexpected root span type '${f.get("next.span_type")}'. Please report this Next.js issue https://github.com/vercel/next.js`);let g=f.get("next.route");if(g){let a=`${c} ${g}`;e.setAttributes({"next.route":g,"http.route":g,"next.span_name":a}),e.updateName(a)}else e.updateName(`${c} ${a.url}`)});e?await k(e):await d.withPropagatedContext(a.headers,()=>d.trace(m.BaseServerSpan.handleRequest,{spanName:`${c} ${a.url}`,kind:l.SpanKind.SERVER,attributes:{"http.method":c,"http.target":a.url}},k))}catch(a){if(p.isDev)throw a;(0,e.sendError)(b,500,"Internal Server Error")}finally{null==c.waitUntil||c.waitUntil.call(c,Promise.resolve())}}},75600:a=>{a.exports=require("next/dist/compiled/next-server/pages-api.runtime.prod.js")},88251:(a,b,c)=>{c.d(b,{A:()=>g,P:()=>f});var d=c(3498);let e=c.n(d)().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0});async function f(a,b){let[c]=b&&b.length>0?await e.query(a,b):await e.query(a);return c}let g=e}};var b=require("../../../../webpack-api-runtime.js");b.C(a);var c=b.X(0,[7169],()=>b(b.s=45150));module.exports=c})();