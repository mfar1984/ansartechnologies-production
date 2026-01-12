"use strict";(()=>{var a={};a.id=3684,a.ids=[3684],a.modules={3498:a=>{a.exports=require("mysql2/promise")},21572:a=>{a.exports=require("nodemailer")},66047:(a,b,c)=>{c.r(b),c.d(b,{config:()=>p,default:()=>o,handler:()=>r});var d={};c.r(d),c.d(d,{default:()=>l});var e=c(29046),f=c(8667),g=c(33480),h=c(86435),i=c(88251),j=c(91823);async function k(a){try{let b=await (0,i.P)("SELECT a.id as admin_id, s.expires_at FROM admin_sessions s JOIN admins a ON s.username = a.username WHERE s.hash = ? LIMIT 1",[a]);if(b&&b.length>0&&new Date(b[0].expires_at)>new Date)return{admin_id:b[0].admin_id};return null}catch(a){return console.error("Session verification error:",a),null}}async function l(a,b){let{hash:c,id:d}=a.query,e=await k(c);if(!e)return b.status(401).json({error:"Unauthorized"});let f="string"==typeof d?d:Array.isArray(d)?d[0]:"";if(!f)return b.status(400).json({error:"Invalid applicant ID"});if("GET"===a.method)try{let a=await (0,i.P)(`SELECT 
          a.*,
          c.title as job_title,
          c.department as job_department
         FROM career_applicants a
         LEFT JOIN career_postings c ON a.career_posting_id = c.id
         WHERE a.id = ?`,[f]);if(0===a.length)return b.status(404).json({error:"Applicant not found"});b.status(200).json(a[0])}catch(a){console.error("Applicant API error:",a),b.status(500).json({error:"Failed to fetch applicant"})}else if("PATCH"===a.method)try{let{status:c,interview_date:d,interview_notes:g,rejection_reason:h,admin_notes:k}=a.body,l=[],m=[];if(c&&(l.push("status = ?"),m.push(c),"archived"===c&&l.push("archived_at = NOW()")),void 0!==d&&(l.push("interview_date = ?"),m.push(d)),void 0!==g&&(l.push("interview_notes = ?"),m.push(g)),void 0!==h&&(l.push("rejection_reason = ?"),m.push(h)),void 0!==k&&(l.push("admin_notes = ?"),m.push(k)),l.push("reviewed_at = NOW()"),l.push("reviewed_by = ?"),m.push(e.admin_id),m.push(f),await (0,i.P)(`UPDATE career_applicants SET ${l.join(", ")} WHERE id = ?`,m),"interview-scheduled"===c&&d)try{let a=await (0,i.P)(`SELECT 
              a.full_name,
              a.email,
              a.application_no,
              a.interview_notes,
              c.title as job_title
             FROM career_applicants a
             LEFT JOIN career_postings c ON a.career_posting_id = c.id
             WHERE a.id = ?`,[f]);if(a.length>0){let b=a[0];await (0,j.Mn)({full_name:b.full_name,email:b.email,application_no:b.application_no,position:b.job_title||"Position",interview_date:d,interview_notes:g||b.interview_notes})}}catch(a){console.error("Interview email error:",a)}if("shortlisted"===c)try{let a=await (0,i.P)(`SELECT 
              a.full_name,
              a.email,
              a.application_no,
              a.expected_salary,
              a.interview_date,
              a.interview_notes,
              c.title as job_title
             FROM career_applicants a
             LEFT JOIN career_postings c ON a.career_posting_id = c.id
             WHERE a.id = ?`,[f]);if(a.length>0){let b=a[0];await (0,j.jo)({full_name:b.full_name,email:b.email,application_no:b.application_no,position:b.job_title||"Position",expected_salary:b.expected_salary,interview_date:b.interview_date,interview_notes:b.interview_notes})}}catch(a){console.error("Shortlisted email error:",a)}if("rejected"===c)try{let a=await (0,i.P)(`SELECT 
              a.full_name,
              a.email,
              a.application_no,
              a.rejection_reason,
              c.title as job_title
             FROM career_applicants a
             LEFT JOIN career_postings c ON a.career_posting_id = c.id
             WHERE a.id = ?`,[f]);if(a.length>0){let b=a[0];await (0,j.Hi)({full_name:b.full_name,email:b.email,application_no:b.application_no,position:b.job_title||"Position",rejection_reason:h||b.rejection_reason})}}catch(a){console.error("Rejection email error:",a)}if("hired"===c)try{let a=await (0,i.P)(`SELECT a.*, c.title as job_title, c.department 
             FROM career_applicants a
             LEFT JOIN career_postings c ON a.career_posting_id = c.id
             WHERE a.id = ?`,[f]);if(a.length>0){let b=a[0],c=await (0,i.P)("SELECT id FROM employees WHERE ic_number = ? OR email = ?",[b.ic_number,b.email]);if(0===c.length){let a=9,c=await (0,i.P)("SELECT id FROM departments WHERE LOWER(name) LIKE ? OR LOWER(code) LIKE ? LIMIT 1",[`%${(b.department||"").toLowerCase()}%`,`%${(b.department||"").toLowerCase()}%`]);c.length>0&&(a=c[0].id);let d=new Date().getFullYear(),f=await (0,i.P)("SELECT code FROM departments WHERE id = ?",[a]),g=f.length>0?f[0].code:"GEN",h=await (0,i.P)("SELECT employee_id FROM employees WHERE employee_id LIKE ? ORDER BY employee_id DESC LIMIT 1",[`ANSR-${d}-${g}-%`]),j=1;if(h.length>0){let a=h[0].employee_id.match(/-(\d+)$/);a&&(j=parseInt(a[1])+1)}let k=`ANSR-${d}-${g}-${String(j).padStart(3,"0")}`,l=`EMP-${Date.now()}-${Math.random().toString(36).substring(7)}`,m=(await (0,i.P)(`INSERT INTO employees (
                  employee_id, full_name, email, phone, ic_number, date_of_birth,
                  gender, nationality, marital_status,
                  address, postcode, city, state, country,
                  emergency_contact_name, emergency_contact_phone, emergency_contact_relationship,
                  position, department_id, employment_type, join_date, basic_salary, status,
                  resume_path, cover_letter_path, certificates_path,
                  highest_education, field_of_study, institution, graduation_year, years_of_experience,
                  created_by, qr_code, notes
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,[k,b.full_name,b.email,b.phone||b.phone_number||"",b.identity_card||b.ic_number,b.date_of_birth,b.gender||"Male",b.nationality||"Malaysian",(b.marital_status||"single").toLowerCase(),b.correspondence_address||b.ic_address||b.current_address||"",b.correspondence_postcode||b.ic_postcode||b.current_postcode||"",b.correspondence_city||b.ic_city||b.current_city||"",b.correspondence_state||b.ic_state||b.current_state||"",b.current_country||"Malaysia",b.emergency_contact_name||b.emergency_name||"",b.emergency_contact_phone||b.emergency_phone||"",b.emergency_contact_relationship||b.emergency_relationship||"",b.job_title||"Employee",a,"Permanent",b.available_start_date||new Date().toISOString().split("T")[0],b.expected_salary||0,"active",b.resume_path||null,b.cover_letter_path||null,b.certificates_path||null,b.highest_education||null,b.field_of_study||null,b.institution||null,b.graduation_year||null,b.years_of_experience||0,e.admin_id,l,`Auto-created from application ${b.application_no} - Includes resume, education, and all applicant details`])).insertId;console.log(`Employee created: ${k} from applicant ${b.application_no}`);try{let a=new Date().getFullYear(),b=await (0,i.P)("SELECT id, days_per_year FROM leave_types WHERE status = ? AND days_per_year > 0",["active"]);for(let c of b)await (0,i.P)(`INSERT INTO leave_balances (
                      employee_id, leave_type_id, year, 
                      total_days, used_days, carried_forward
                    ) VALUES (?, ?, ?, ?, 0, 0)
                    ON DUPLICATE KEY UPDATE total_days = VALUES(total_days)`,[m,c.id,a,c.days_per_year]);console.log(`Leave balances initialized for employee ${k}: ${b.length} leave types`)}catch(a){console.error("Leave balance initialization error:",a)}}else console.log(`Employee already exists for applicant ${b.application_no}`)}}catch(a){console.error("Employee creation error:",a)}b.status(200).json({success:!0,message:"Applicant updated successfully"})}catch(a){console.error("Update applicant error:",a),b.status(500).json({error:"Failed to update applicant"})}else if("DELETE"===a.method)try{await (0,i.P)("UPDATE career_applicants SET status = ?, archived_at = NOW() WHERE id = ?",["archived",f]),b.status(200).json({success:!0,message:"Applicant archived successfully"})}catch(a){console.error("Delete applicant error:",a),b.status(500).json({error:"Failed to delete applicant"})}else b.status(405).json({error:"Method not allowed"})}var m=c(58112),n=c(18766);let o=(0,h.M)(d,"default"),p=(0,h.M)(d,"config"),q=new g.PagesAPIRouteModule({definition:{kind:f.A.PAGES_API,page:"/api/admin/applicants/[id]",pathname:"/api/admin/applicants/[id]",bundlePath:"",filename:""},userland:d,distDir:".next",relativeProjectDir:""});async function r(a,b,c){let d=await q.prepare(a,b,{srcPage:"/api/admin/applicants/[id]"});if(!d){b.statusCode=400,b.end("Bad Request"),null==c.waitUntil||c.waitUntil.call(c,Promise.resolve());return}let{query:f,params:g,prerenderManifest:h,routerServerContext:i}=d;try{let c=a.method||"GET",d=(0,m.getTracer)(),e=d.getActiveScopeSpan(),j=q.instrumentationOnRequestError.bind(q),k=async e=>q.render(a,b,{query:{...f,...g},params:g,allowedRevalidateHeaderKeys:[],multiZoneDraftMode:!1,trustHostHeader:!1,previewProps:h.preview,propagateError:!1,dev:q.isDev,page:"/api/admin/applicants/[id]",internalRevalidate:null==i?void 0:i.revalidate,onError:(...b)=>j(a,...b)}).finally(()=>{if(!e)return;e.setAttributes({"http.status_code":b.statusCode,"next.rsc":!1});let f=d.getRootSpanAttributes();if(!f)return;if(f.get("next.span_type")!==n.BaseServerSpan.handleRequest)return void console.warn(`Unexpected root span type '${f.get("next.span_type")}'. Please report this Next.js issue https://github.com/vercel/next.js`);let g=f.get("next.route");if(g){let a=`${c} ${g}`;e.setAttributes({"next.route":g,"http.route":g,"next.span_name":a}),e.updateName(a)}else e.updateName(`${c} ${a.url}`)});e?await k(e):await d.withPropagatedContext(a.headers,()=>d.trace(n.BaseServerSpan.handleRequest,{spanName:`${c} ${a.url}`,kind:m.SpanKind.SERVER,attributes:{"http.method":c,"http.target":a.url}},k))}catch(a){if(q.isDev)throw a;(0,e.sendError)(b,500,"Internal Server Error")}finally{null==c.waitUntil||c.waitUntil.call(c,Promise.resolve())}}},75600:a=>{a.exports=require("next/dist/compiled/next-server/pages-api.runtime.prod.js")},88251:(a,b,c)=>{c.d(b,{A:()=>g,P:()=>f});var d=c(3498);let e=c.n(d)().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0});async function f(a,b){let[c]=b&&b.length>0?await e.query(a,b):await e.query(a);return c}let g=e},91823:(a,b,c)=>{c.d(b,{BR:()=>j,Dw:()=>f,Hi:()=>i,Mn:()=>g,jo:()=>h});var d=c(21572);let e=c.n(d)().createTransport({service:"gmail",auth:{user:"hr@ansartechnologies.my",pass:"toim jetm qyps youu"}});async function f(a){let b={from:"hr@ansartechnologies.my",to:"hr@ansartechnologies.my",subject:`New Job Application - ${a.application_no}`,html:`
      <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0;">
        <div style="background-color: #0056b3; color: white; padding: 20px; text-align: center;">
          <h2 style="margin: 0;">New Job Application Received</h2>
        </div>
        
        <div style="padding: 20px; background-color: #f9f9f9;">
          <h3 style="color: #0056b3; margin-top: 0;">Application Details</h3>
          
          <table style="width: 100%; border-collapse: collapse;">
            <tr>
              <td style="padding: 10px; border-bottom: 1px solid #ddd;"><strong>Application No:</strong></td>
              <td style="padding: 10px; border-bottom: 1px solid #ddd;">${a.application_no}</td>
            </tr>
            <tr>
              <td style="padding: 10px; border-bottom: 1px solid #ddd;"><strong>Position Applied:</strong></td>
              <td style="padding: 10px; border-bottom: 1px solid #ddd;">${a.position}</td>
            </tr>
            <tr>
              <td style="padding: 10px; border-bottom: 1px solid #ddd;"><strong>Applicant Name:</strong></td>
              <td style="padding: 10px; border-bottom: 1px solid #ddd;">${a.full_name}</td>
            </tr>
            <tr>
              <td style="padding: 10px; border-bottom: 1px solid #ddd;"><strong>Email:</strong></td>
              <td style="padding: 10px; border-bottom: 1px solid #ddd;">${a.email}</td>
            </tr>
            <tr>
              <td style="padding: 10px; border-bottom: 1px solid #ddd;"><strong>Phone:</strong></td>
              <td style="padding: 10px; border-bottom: 1px solid #ddd;">${a.phone_number}</td>
            </tr>
            <tr>
              <td style="padding: 10px; border-bottom: 1px solid #ddd;"><strong>Experience:</strong></td>
              <td style="padding: 10px; border-bottom: 1px solid #ddd;">${a.years_of_experience} years</td>
            </tr>
          </table>
          
          <div style="margin-top: 20px; padding: 15px; background-color: #e3f2fd; border-left: 4px solid #0056b3;">
            <p style="margin: 0;"><strong>Action Required:</strong> Please review this application in the admin panel.</p>
          </div>
        </div>
        
        <div style="padding: 20px; text-align: center; background-color: #f0f0f0;">
          <p style="margin: 0; color: #666; font-size: 12px;">
            ANSAR TECHNOLOGIES SDN BHD<br>
            This is an automated notification. Please do not reply to this email.
          </p>
        </div>
      </div>
    `};try{return await e.sendMail(b),{success:!0}}catch(a){return console.error("Error sending HR notification:",a),{success:!1,error:a}}}async function g(a){let b={from:"hr@ansartechnologies.my",to:a.email,subject:`Interview Invitation - ${a.position}`,html:`
      <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0;">
        <div style="background-color: #0056b3; color: white; padding: 20px; text-align: center;">
          <h2 style="margin: 0;">Interview Invitation</h2>
        </div>
        
        <div style="padding: 20px;">
          <p>Dear ${a.full_name},</p>
          
          <p>Thank you for applying for the <strong>${a.position}</strong> position at ANSAR TECHNOLOGIES SDN BHD.</p>
          
          <p>We are pleased to invite you for an interview.</p>
          
          <div style="background-color: #f9f9f9; padding: 20px; border-left: 4px solid #0056b3; margin: 20px 0;">
            <h3 style="color: #0056b3; margin-top: 0;">Interview Details</h3>
            
            <table style="width: 100%;">
              <tr>
                <td style="padding: 8px 0;"><strong>Application No:</strong></td>
                <td style="padding: 8px 0;">${a.application_no}</td>
              </tr>
              <tr>
                <td style="padding: 8px 0;"><strong>Position:</strong></td>
                <td style="padding: 8px 0;">${a.position}</td>
              </tr>
              <tr>
                <td style="padding: 8px 0;"><strong>Date:</strong></td>
                <td style="padding: 8px 0;">${new Date(a.interview_date).toLocaleDateString("en-MY",{weekday:"long",year:"numeric",month:"long",day:"numeric"})}</td>
              </tr>
              ${a.interview_time?`
              <tr>
                <td style="padding: 8px 0;"><strong>Time:</strong></td>
                <td style="padding: 8px 0;">${a.interview_time}</td>
              </tr>
              `:""}
              ${a.interview_location?`
              <tr>
                <td style="padding: 8px 0;"><strong>Location:</strong></td>
                <td style="padding: 8px 0;">${a.interview_location}</td>
              </tr>
              `:""}
            </table>
            
            ${a.interview_notes?`
              <div style="margin-top: 15px; padding-top: 15px; border-top: 1px solid #ddd;">
                <p style="margin: 0;"><strong>Additional Notes:</strong></p>
                <p style="margin: 5px 0 0 0;">${a.interview_notes}</p>
              </div>
            `:""}
          </div>
          
          <p><strong>What to bring:</strong></p>
          <ul style="line-height: 1.8;">
            <li>Original and photocopies of your IC/Passport</li>
            <li>Original and photocopies of your academic certificates and transcripts</li>
            <li>Certified true copies of all certificates (verified by relevant authorized personnel)</li>
            <li>Updated resume/CV</li>
            <li>Portfolio or work samples (if applicable)</li>
            <li>Any other relevant supporting documents</li>
          </ul>
          
          <div style="background-color: #fff3cd; padding: 15px; border-left: 4px solid #ffc107; margin: 20px 0;">
            <p style="margin: 0; font-size: 13px; color: #856404;">
              <strong>Important:</strong> Please ensure all certificate copies are certified/authenticated by the relevant authorized officer from your institution or a commissioner of oaths.
            </p>
          </div>
          
          <p>If you need to reschedule or have any questions, please contact us immediately at hr@ansartechnologies.my or call +60 11-6344 0530.</p>
          
          <p>We look forward to meeting you!</p>
          
          <p>Best regards,<br>
          <strong>Human Resources Department</strong><br>
          ANSAR TECHNOLOGIES SDN BHD</p>
        </div>
        
        <div style="padding: 20px; text-align: center; background-color: #f0f0f0; border-top: 1px solid #ddd;">
          <p style="margin: 0; color: #666; font-size: 12px;">
            ANSAR TECHNOLOGIES SDN BHD (940482-W)<br>
            Email: hr@ansartechnologies.my | Phone: +60 11-6344 0530
          </p>
        </div>
      </div>
    `};try{return await e.sendMail(b),{success:!0}}catch(a){return console.error("Error sending interview schedule:",a),{success:!1,error:a}}}async function h(a){let b={from:"hr@ansartechnologies.my",to:a.email,subject:"Good News - Application Shortlisted",html:`
      <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0;">
        <div style="background-color: #0284c7; color: white; padding: 20px; text-align: center;">
          <h2 style="margin: 0;">🎉 Congratulations!</h2>
        </div>
        
        <div style="padding: 20px;">
          <p>Dear ${a.full_name},</p>
          
          <p>We are pleased to inform you that your application for the <strong>${a.position}</strong> position has been <strong>shortlisted</strong> for further consideration.</p>
          
          <p>Your qualifications and experience have impressed our hiring team, and we would like to proceed to the next stage of our selection process.</p>
          
          <div style="background-color: #dbeafe; padding: 20px; border-left: 4px solid #0284c7; margin: 20px 0; border-radius: 4px;">
            <h3 style="color: #0284c7; margin-top: 0; font-size: 16px;">Application Summary</h3>
            
            <table style="width: 100%;">
              <tr>
                <td style="padding: 8px 0; width: 40%;"><strong>Application No:</strong></td>
                <td style="padding: 8px 0;">${a.application_no}</td>
              </tr>
              <tr>
                <td style="padding: 8px 0;"><strong>Position:</strong></td>
                <td style="padding: 8px 0;">${a.position}</td>
              </tr>
              ${a.expected_salary?`
              <tr>
                <td style="padding: 8px 0;"><strong>Expected Salary:</strong></td>
                <td style="padding: 8px 0;">RM ${a.expected_salary.toLocaleString()}</td>
              </tr>
              `:""}
              ${a.interview_date?`
              <tr>
                <td style="padding: 8px 0;"><strong>Interview Date:</strong></td>
                <td style="padding: 8px 0;">${new Date(a.interview_date).toLocaleDateString("en-MY",{weekday:"long",year:"numeric",month:"long",day:"numeric"})}</td>
              </tr>
              `:""}
            </table>
          </div>
          
          <p><strong>What happens next?</strong></p>
          <ul style="line-height: 1.8;">
            <li>Our HR team will review your application in detail</li>
            <li>We will conduct further assessments as needed</li>
            <li>You may be contacted for additional interviews or discussions</li>
            <li>Final candidates will be notified of the outcome</li>
          </ul>
          
          <div style="background-color: #fff3cd; padding: 15px; border-left: 4px solid #ffc107; margin: 20px 0;">
            <p style="margin: 0; font-size: 13px; color: #856404;">
              <strong>Please Note:</strong> Being shortlisted does not guarantee a job offer. This is part of our selection process, and we will keep you informed of further developments.
            </p>
          </div>
          
          <p>If you have any questions or need to update any information, please feel free to contact us at hr@ansartechnologies.my or call +60 11-6344 0530.</p>
          
          <p>Thank you for your patience and continued interest in joining ANSAR TECHNOLOGIES SDN BHD. We appreciate your understanding as we work through this process.</p>
          
          <p>Best regards,<br>
          <strong>Human Resources Department</strong><br>
          ANSAR TECHNOLOGIES SDN BHD</p>
        </div>
        
        <div style="padding: 20px; text-align: center; background-color: #f0f0f0; border-top: 1px solid #ddd;">
          <p style="margin: 0; color: #666; font-size: 12px;">
            ANSAR TECHNOLOGIES SDN BHD (940482-W)<br>
            Email: hr@ansartechnologies.my | Phone: +60 11-6344 0530
          </p>
        </div>
      </div>
    `};try{return await e.sendMail(b),{success:!0}}catch(a){return console.error("Error sending shortlisted email:",a),{success:!1,error:a}}}async function i(a){let b={from:"hr@ansartechnologies.my",to:a.email,subject:`Application Update - ${a.application_no}`,html:`
      <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0;">
        <div style="background-color: #0056b3; color: white; padding: 20px; text-align: center;">
          <h2 style="margin: 0;">Application Update</h2>
        </div>
        
        <div style="padding: 20px;">
          <p>Dear ${a.full_name},</p>
          
          <p>Thank you for your interest in the <strong>${a.position}</strong> position and for taking the time to apply with ANSAR TECHNOLOGIES SDN BHD.</p>
          
          <p>We appreciate the effort you put into your application and the opportunity to learn more about your qualifications and experience.</p>
          
          <p>After careful consideration of all applications, we regret to inform you that we will not be moving forward with your application at this time. This decision was not easy, as we received many strong applications from talented candidates.</p>
          
          ${a.rejection_reason?`
          <div style="background-color: #f8f9fa; padding: 15px; border-left: 4px solid #6c757d; margin: 20px 0;">
            <p style="margin: 0; font-size: 13px;">
              <strong>Feedback:</strong><br>
              ${a.rejection_reason}
            </p>
          </div>
          `:""}
          
          <p>We encourage you to apply for future openings that match your skills and experience. Your resume will remain in our database for consideration for other suitable positions that may become available.</p>
          
          <p>We wish you all the best in your job search and future career endeavors. Thank you once again for your interest in joining our team.</p>
          
          <p>Best regards,<br>
          <strong>Human Resources Department</strong><br>
          ANSAR TECHNOLOGIES SDN BHD</p>
          
          <div style="background-color: #e3f2fd; padding: 15px; border-left: 4px solid #0056b3; margin: 20px 0;">
            <p style="margin: 0; font-size: 12px;">
              <strong>Stay Connected:</strong> Follow us on our social media channels to stay updated on new job opportunities and company news.
            </p>
          </div>
        </div>
        
        <div style="padding: 20px; text-align: center; background-color: #f0f0f0; border-top: 1px solid #ddd;">
          <p style="margin: 0; color: #666; font-size: 12px;">
            ANSAR TECHNOLOGIES SDN BHD (940482-W)<br>
            Email: hr@ansartechnologies.my | Phone: +60 11-6344 0530
          </p>
        </div>
      </div>
    `};try{return await e.sendMail(b),{success:!0}}catch(a){return console.error("Error sending rejection email:",a),{success:!1,error:a}}}async function j(a){let b={from:"hr@ansartechnologies.my",to:a.email,subject:`Application Received - ${a.application_no}`,html:`
      <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0;">
        <div style="background-color: #0056b3; color: white; padding: 20px; text-align: center;">
          <h2 style="margin: 0;">Application Received</h2>
        </div>
        
        <div style="padding: 20px;">
          <p>Dear ${a.full_name},</p>
          
          <p>Thank you for your interest in joining ANSAR TECHNOLOGIES SDN BHD.</p>
          
          <p>We have successfully received your application for the <strong>${a.position}</strong> position.</p>
          
          <div style="background-color: #e3f2fd; padding: 15px; border-left: 4px solid #0056b3; margin: 20px 0;">
            <p style="margin: 0;"><strong>Application Number:</strong> ${a.application_no}</p>
          </div>
          
          <p>Our HR team will review your application and contact you if your qualifications match our requirements.</p>
          
          <p>Please keep your application number for future reference.</p>
          
          <p>Best regards,<br>
          <strong>Human Resources Department</strong><br>
          ANSAR TECHNOLOGIES SDN BHD</p>
        </div>
        
        <div style="padding: 20px; text-align: center; background-color: #f0f0f0; border-top: 1px solid #ddd;">
          <p style="margin: 0; color: #666; font-size: 12px;">
            ANSAR TECHNOLOGIES SDN BHD (940482-W)<br>
            Email: hr@ansartechnologies.my | Phone: +60 11-6344 0530
          </p>
        </div>
      </div>
    `};try{return await e.sendMail(b),{success:!0}}catch(a){return console.error("Error sending application confirmation:",a),{success:!1,error:a}}}}};var b=require("../../../../webpack-api-runtime.js");b.C(a);var c=b.X(0,[7169],()=>b(b.s=66047));module.exports=c})();