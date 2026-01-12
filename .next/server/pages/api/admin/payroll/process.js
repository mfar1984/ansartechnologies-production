"use strict";(()=>{var a={};a.id=1832,a.ids=[1832],a.modules={3498:a=>{a.exports=require("mysql2/promise")},25354:(a,b,c)=>{c.r(b),c.d(b,{config:()=>r,default:()=>q,handler:()=>t});var d={};c.r(d),c.d(d,{default:()=>n});var e=c(29046),f=c(8667),g=c(33480),h=c(86435),i=c(88251),j=c(60379);async function k(a){if(!a)return null;let[b]=await i.A.query("SELECT username, expires_at FROM admin_sessions WHERE hash = ?",[a]);if(!b||0===b.length)return null;let c=b[0];return new Date(c.expires_at)<new Date?null:c}async function l(a){let b=await i.A.getConnection();try{let[c]=await b.query("SELECT id FROM admins WHERE username = ? LIMIT 1",[a]);if(!c||0===c.length)return[];let d=c[0].id,[e]=await b.query(`
      SELECT DISTINCT p.module, p.action
      FROM permissions p
      INNER JOIN role_permissions rp ON p.id = rp.permission_id
      INNER JOIN admin_roles ar ON rp.role_id = ar.role_id
      WHERE ar.admin_id = ?
      ORDER BY p.module, p.action
    `,[d]);return e.map(a=>`${a.module}_${a.action}`)}finally{b.release()}}async function m(a){let[b]=await i.A.query("SELECT id FROM admins WHERE username = ? LIMIT 1",[a]);return b[0]?.id||0}async function n(a,b){let{hash:c}=a.query,d=await k(c);if(!d)return b.status(401).json({error:"Unauthorized"});let e=await l(d.username);if("POST"===a.method){if(!(0,j._m)(e,"payroll_process"))return b.status(403).json({error:"Forbidden"});let c=await i.A.getConnection();try{await c.beginTransaction();let{period_id:e}=a.body;if(!e)return b.status(400).json({error:"Period ID is required"});let[f]=await c.query('SELECT * FROM payroll_periods WHERE id = ? AND status = "draft"',[e]);if(!f||0===f.length)return b.status(400).json({error:"Period not found or already processed"});let g=f[0],[h]=await c.query(`SELECT 
          id, employee_id, full_name, basic_salary, allowances,
          epf_number, socso_number, tax_number,
          bank_name, bank_account_number
        FROM employees 
        WHERE status = 'active'`);if(!h||0===h.length)return b.status(400).json({error:"No active employees found"});let i=0,j=0,k=0;for(let a of h){let b=`${g.period_year}${String(g.period_month).padStart(2,"0")}`,d=`PS-${b}-`,[f]=await c.query(`SELECT payslip_number FROM payroll_records 
           WHERE payslip_number LIKE ? 
           ORDER BY payslip_number DESC LIMIT 1`,[`${d}%`]),h=1;if(f&&f.length>0){let a=f[0].payslip_number;h=parseInt(a.split("-").pop()||"0")+1}let l=`${d}${String(h).padStart(3,"0")}`,m=parseFloat(a.basic_salary)||0;parseFloat(a.allowances);let[n]=await c.query(`SELECT SUM(total_hours * hourly_rate * otr.rate_multiplier) as total_overtime
           FROM overtime_applications oa
           LEFT JOIN overtime_rates otr ON oa.overtime_rate_id = otr.id
           WHERE oa.employee_id = ? 
             AND oa.status = 'approved'
             AND oa.overtime_date BETWEEN ? AND ?`,[a.id,g.start_date,g.end_date]),o=parseFloat(n[0]?.total_overtime)||0,[p]=await c.query(`SELECT housing_allowance, transport_allowance, meal_allowance, other_allowances
           FROM employee_allowances
           WHERE employee_id = ? AND status = 'active'
           LIMIT 1`,[a.id]),q=parseFloat(p[0]?.housing_allowance)||0,r=parseFloat(p[0]?.transport_allowance)||0,s=parseFloat(p[0]?.meal_allowance)||0,t=parseFloat(p[0]?.other_allowances)||0,[u]=await c.query(`SELECT SUM(amount) as total
           FROM employee_bonuses
           WHERE employee_id = ? AND payroll_period_id = ? AND status = 'approved'`,[a.id,e]),v=parseFloat(u[0]?.total)||0,[w]=await c.query("SELECT bonus_amount FROM kpi_employee_results WHERE period_id = ? AND employee_id = ? LIMIT 1",[e,a.id]),x=parseFloat(w[0]?.bonus_amount)||0;v+=x;let[y]=await c.query(`SELECT SUM(amount) as total
           FROM employee_commissions
           WHERE employee_id = ? AND payroll_period_id = ? AND status = 'approved'`,[a.id,e]),z=parseFloat(y[0]?.total)||0,[A]=await c.query(`SELECT id, monthly_installment, remaining_balance, paid_installments
           FROM employee_loans
           WHERE employee_id = ? AND status = 'active'
           LIMIT 1`,[a.id]),B=A[0]||null,C=B?parseFloat(B.monthly_installment):0,[D]=await c.query(`SELECT id, monthly_deduction, remaining_balance, paid_months
           FROM employee_advances
           WHERE employee_id = ? AND status = 'active'
           LIMIT 1`,[a.id]),E=D[0]||null,F=E?parseFloat(E.monthly_deduction):0,G=m+q+r+s+t+v+z,H=m+q+r+s+t,I=.11*G,J=.13*G,K=.005*H,L=.0175*H,M=.002*H,N=.002*H;if(await c.query(`INSERT INTO payroll_records (
            payroll_period_id, employee_id, payslip_number,
            basic_salary, housing_allowance, transport_allowance, 
            meal_allowance, other_allowances, overtime_amount,
            bonus_amount, commission_amount,
            epf_employee, socso_employee, eis_employee,
            tax_deduction, loan_deduction, advance_deduction, other_deductions,
            epf_employer, socso_employer, eis_employer,
            payment_method, status
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'draft')`,[e,a.id,l,m,q,r,s,t,o,v,z,I,K,M,0,C,F,0,J,L,N,"bank_transfer"]),B&&C>0){let a=parseFloat(B.remaining_balance)-C,b=parseInt(B.paid_installments)+1,d=a<=.01?"completed":"active";await c.query(`UPDATE employee_loans 
             SET remaining_balance = ?, paid_installments = ?, status = ?
             WHERE id = ?`,[Math.max(0,a),b,d,B.id])}if(E&&F>0){let a=parseFloat(E.remaining_balance)-F,b=parseInt(E.paid_months)+1,d=a<=.01?"completed":"active";await c.query(`UPDATE employee_advances 
             SET remaining_balance = ?, paid_months = ?, status = ?
             WHERE id = ?`,[Math.max(0,a),b,d,E.id])}let O=m+q+r+s+t+o+v+z,P=I+K+M+0+C+F,Q=O-P;i+=O,j+=P,k+=Q}let l=await m(d.username);return await c.query(`UPDATE payroll_periods SET
          status = 'processing',
          total_employees = ?,
          total_gross_salary = ?,
          total_deductions = ?,
          total_net_salary = ?,
          processed_by = ?,
          processed_date = NOW()
        WHERE id = ?`,[h.length,i,j,k,l,e]),await c.commit(),b.status(200).json({message:"Payroll processed successfully",total_employees:h.length,total_payslips:h.length})}catch(a){return await c.rollback(),console.error("Payroll processing error:",a),b.status(500).json({error:"Failed to process payroll"})}finally{c.release()}}return b.status(405).json({error:"Method not allowed"})}var o=c(58112),p=c(18766);let q=(0,h.M)(d,"default"),r=(0,h.M)(d,"config"),s=new g.PagesAPIRouteModule({definition:{kind:f.A.PAGES_API,page:"/api/admin/payroll/process",pathname:"/api/admin/payroll/process",bundlePath:"",filename:""},userland:d,distDir:".next",relativeProjectDir:""});async function t(a,b,c){let d=await s.prepare(a,b,{srcPage:"/api/admin/payroll/process"});if(!d){b.statusCode=400,b.end("Bad Request"),null==c.waitUntil||c.waitUntil.call(c,Promise.resolve());return}let{query:f,params:g,prerenderManifest:h,routerServerContext:i}=d;try{let c=a.method||"GET",d=(0,o.getTracer)(),e=d.getActiveScopeSpan(),j=s.instrumentationOnRequestError.bind(s),k=async e=>s.render(a,b,{query:{...f,...g},params:g,allowedRevalidateHeaderKeys:[],multiZoneDraftMode:!1,trustHostHeader:!1,previewProps:h.preview,propagateError:!1,dev:s.isDev,page:"/api/admin/payroll/process",internalRevalidate:null==i?void 0:i.revalidate,onError:(...b)=>j(a,...b)}).finally(()=>{if(!e)return;e.setAttributes({"http.status_code":b.statusCode,"next.rsc":!1});let f=d.getRootSpanAttributes();if(!f)return;if(f.get("next.span_type")!==p.BaseServerSpan.handleRequest)return void console.warn(`Unexpected root span type '${f.get("next.span_type")}'. Please report this Next.js issue https://github.com/vercel/next.js`);let g=f.get("next.route");if(g){let a=`${c} ${g}`;e.setAttributes({"next.route":g,"http.route":g,"next.span_name":a}),e.updateName(a)}else e.updateName(`${c} ${a.url}`)});e?await k(e):await d.withPropagatedContext(a.headers,()=>d.trace(p.BaseServerSpan.handleRequest,{spanName:`${c} ${a.url}`,kind:o.SpanKind.SERVER,attributes:{"http.method":c,"http.target":a.url}},k))}catch(a){if(s.isDev)throw a;(0,e.sendError)(b,500,"Internal Server Error")}finally{null==c.waitUntil||c.waitUntil.call(c,Promise.resolve())}}},60379:(a,b,c)=>{c.d(b,{_m:()=>d});function d(a,b){return a.includes(b)}},75600:a=>{a.exports=require("next/dist/compiled/next-server/pages-api.runtime.prod.js")},88251:(a,b,c)=>{c.d(b,{A:()=>g,P:()=>f});var d=c(3498);let e=c.n(d)().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0});async function f(a,b){let[c]=b&&b.length>0?await e.query(a,b):await e.query(a);return c}let g=e}};var b=require("../../../../webpack-api-runtime.js");b.C(a);var c=b.X(0,[7169],()=>b(b.s=25354));module.exports=c})();