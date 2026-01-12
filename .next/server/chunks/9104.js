"use strict";exports.id=9104,exports.ids=[9104],exports.modules={56658:(a,b,c)=>{c.d(b,{$U:()=>s,EW:()=>j,R$:()=>t,RQ:()=>k,Ze:()=>v,dx:()=>r,eD:()=>h,vW:()=>i,wp:()=>u});var d=c(55511),e=c.n(d);let f={JOHOR:"01",KEDAH:"02",KELANTAN:"03",MELAKA:"04","NEGERI SEMBILAN":"05",PAHANG:"06",PERAK:"07",PERLIS:"08","PULAU PINANG":"09",SELANGOR:"10",TERENGGANU:"11",SABAH:"12",SARAWAK:"13","WILAYAH PERSEKUTUAN KUALA LUMPUR":"14","KUALA LUMPUR":"14",LABUAN:"15",PUTRAJAYA:"16"};async function g(a){try{let b=[a.client_secret_1,a.client_secret_2];for(let c of["https://preprod-api.myinvois.hasil.gov.my/connect/token","https://api.myinvois.hasil.gov.my/connect/token"])for(let d of b)try{let b=await fetch(c,{method:"POST",headers:{"Content-Type":"application/x-www-form-urlencoded"},body:new URLSearchParams({client_id:a.client_id,client_secret:d,grant_type:"client_credentials",scope:"InvoicingAPI"})});if(b.ok){let a=await b.json();return console.log(`✓ Successfully authenticated with ${c.includes("preprod")?"SANDBOX":"PRODUCTION"}`),a.access_token}let e=await b.text();console.log(`✗ Failed with ${c.includes("preprod")?"SANDBOX":"PRODUCTION"}: ${b.status} ${e}`)}catch(a){console.log(`✗ Network error with ${c}:`,a)}return console.error("Failed to authenticate with all endpoints and secrets"),null}catch(a){return console.error("Error getting MyInvois access token:",a),null}}async function h(a,b,c,d){try{let e=await g(d);if(!e)return{valid:!1,tin:a,message:"Failed to authenticate with LHDN MyInvois API"};let f="production"===process.env.MYINVOIS_ENV?"https://api.myinvois.hasil.gov.my/api/v1.0/taxpayer/validate":"https://preprod-api.myinvois.hasil.gov.my/api/v1.0/taxpayer/validate",h=`${f}/${a}?idType=${b}&idValue=${c}`,i=await fetch(h,{method:"GET",headers:{Authorization:`Bearer ${e}`,"Content-Type":"application/json"}});if(!i.ok){if(404===i.status)return{valid:!1,tin:a,message:`TIN and ID combination not found or invalid (TIN: ${a}, ${b}: ${c})`};if(400===i.status)return{valid:!1,tin:a,message:`Invalid TIN or ID format (TIN: ${a}, ${b}: ${c})`};return{valid:!1,tin:a,message:`Validation failed: ${i.statusText} (TIN: ${a}, ${b}: ${c})`}}return{valid:!0,tin:a,status:"Valid",message:"TIN and ID combination is valid"}}catch(b){return console.error("Error validating TIN:",b),{valid:!1,tin:a,message:"Error validating TIN"}}}function i(a){if(!a)return!1;let b=a.replace(/[^A-Z0-9]/gi,"").toUpperCase();return/^[A-Z]{2}[0-9]{11}$/.test(b)||/^[A-Z]{1}[0-9]{11}$/.test(b)}function j(a){if(!a)return!1;let b=a.replace(/[^0-9]/g,"");return/^[0-9]{12}$/.test(b)}function k(a){if(!a)return!1;let b=a.replace(/[^0-9]/g,"");return/^[0-9]{12}$/.test(b)}function l(a){if(null==a)return"";let b=String(a);return b?b.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;").replace(/"/g,"&quot;").replace(/'/g,"&apos;"):""}function m(a,b=2){return(Number.isFinite(a)?a:0).toFixed(b)}function n(a){if(!a)return null;if(a instanceof Date)return Number.isNaN(a.getTime())?null:a;let b=new Date(a);return Number.isNaN(b.getTime())?null:b}function o(a){let b=n(a);if(!b)return"";let c=b.getUTCFullYear(),d=String(b.getUTCMonth()+1).padStart(2,"0"),e=String(b.getUTCDate()).padStart(2,"0");return`${c}-${d}-${e}`}function p(a){if("string"==typeof a){let b=a.trim();if(/^\d{2}:\d{2}:\d{2}$/.test(b))return`${b}Z`;if(/^\d{2}:\d{2}$/.test(b))return`${b}:00Z`;if(/^\d{2}:\d{2}:\d{2}Z$/.test(b))return b}let b=n(a);if(!b)return"";let c=String(b.getUTCHours()).padStart(2,"0"),d=String(b.getUTCMinutes()).padStart(2,"0"),e=String(b.getUTCSeconds()).padStart(2,"0");return`${c}:${d}:${e}Z`}function q(a){var b,c;let d=a.addressLines?.filter(a=>!!a)??[],e=a.city?.toString().trim()||"",g=a.postcode?.toString().trim()||"",h=(b=a.state||"",(c=a.countrySubentityCode)&&c.trim()?c.trim():b&&f[b.trim().toUpperCase()]||"14"),i=d.length>0?d.map(a=>`<cac:AddressLine><cbc:Line>${l(a)}</cbc:Line></cac:AddressLine>`).join(""):"";return`
    <cac:PostalAddress>
      ${e?`<cbc:CityName>${l(e)}</cbc:CityName>`:""}
      ${g?`<cbc:PostalZone>${l(g)}</cbc:PostalZone>`:""}
      <cbc:CountrySubentityCode>${l(h)}</cbc:CountrySubentityCode>
      ${i}
      <cac:Country>
        <cbc:IdentificationCode listID="ISO3166-1" listAgencyID="6">MYS</cbc:IdentificationCode>
      </cac:Country>
    </cac:PostalAddress>
  `}function r(a){var b,c;let d=new Date,f=o(a.invoiceDate)||o(d),g=a.invoiceTime?p(a.invoiceTime):p(d),h=a.currency||"MYR",n=a.documentType||"01",r=a.supplier,s=a.customer.addressLines&&a.customer.addressLines.length>0?a.customer.addressLines:(b=a.customer.address)?b.split(/\r?\n|,/).map(a=>a.trim()).filter(a=>a.length>0):[],t=a.customer.address&&a.customer.address.trim().length>0?[a.customer.address.trim()]:[],u={addressLines:(s.length>0?s:t).filter(a=>a&&a.trim().length>0),city:a.customer.city,state:a.customer.state,postcode:a.customer.postcode,country:a.customer.country,countrySubentityCode:a.customer.countrySubentityCode};0===u.addressLines.length&&a.customer.name&&(u.addressLines=[a.customer.name]);let v=a.customer.phone||a.customer.email?`
      <cac:Contact>
        ${a.customer.phone?`<cbc:Telephone>${l(a.customer.phone)}</cbc:Telephone>`:""}
        ${a.customer.email?`<cbc:ElectronicMail>${l(a.customer.email)}</cbc:ElectronicMail>`:""}
      </cac:Contact>
    `:"",w=a.lineItems.length>0&&a.lineItems[0].taxCode||"01",x=a.lineItems.map((a,b)=>{let c=Number(a.quantity)||0,d=Number(a.taxAmount)||0,e=a.lineTotal-d,f=0!==c?d/c:d,g=d?`
        <cac:TaxTotal>
          <cbc:TaxAmount currencyID="${l(h)}">${m(d)}</cbc:TaxAmount>
          <cac:TaxSubtotal>
            <cbc:TaxableAmount currencyID="${l(h)}">${m(e)}</cbc:TaxableAmount>
            <cbc:TaxAmount currencyID="${l(h)}">${m(d)}</cbc:TaxAmount>
            <cbc:BaseUnitMeasure unitCode="XLT">${m(c,3)}</cbc:BaseUnitMeasure>
            <cbc:PerUnitAmount currencyID="${l(h)}">${m(f)}</cbc:PerUnitAmount>
            <cac:TaxCategory>
              <cbc:ID>${l(a.taxCode||"01")}</cbc:ID>
              <cac:TaxScheme>
                <cbc:ID schemeAgencyID="6" schemeID="UN/ECE 5153">OTH</cbc:ID>
              </cac:TaxScheme>
            </cac:TaxCategory>
          </cac:TaxSubtotal>
        </cac:TaxTotal>
      `:"";return`
      <cac:InvoiceLine>
        <cbc:ID>${b+1}</cbc:ID>
        <cbc:InvoicedQuantity unitCode="XLT">${m(c,3)}</cbc:InvoicedQuantity>
        <cbc:LineExtensionAmount currencyID="${l(h)}">${m(e)}</cbc:LineExtensionAmount>
        ${g}
        <cac:Item>
          <cbc:Description>${l(a.description)}</cbc:Description>
          <cac:CommodityClassification>
            <cbc:ItemClassificationCode listID="CLASS">003</cbc:ItemClassificationCode>
          </cac:CommodityClassification>
        </cac:Item>
        <cac:Price>
          <cbc:PriceAmount currencyID="${l(h)}">${m(a.unitPrice)}</cbc:PriceAmount>
        </cac:Price>
        <cac:ItemPriceExtension>
          <cbc:Amount currencyID="${l(h)}">${m(e)}</cbc:Amount>
        </cac:ItemPriceExtension>
      </cac:InvoiceLine>
    `}).join(""),y=[];if(y.push(`
    <cac:PartyIdentification>
      <cbc:ID schemeID="TIN">${l(r.tin)}</cbc:ID>
    </cac:PartyIdentification>
  `),r.authIdValue){let a=(r.authIdType||"NRIC").toUpperCase(),b=r.authIdValue;("NRIC"===a&&k(b)||"PASSPORT"===a&&b.trim().length>0||"ARMY"===a&&b.trim().length>0)&&y.push(`
        <cac:PartyIdentification>
          <cbc:ID schemeID="${l(a)}">${l(b)}</cbc:ID>
        </cac:PartyIdentification>
      `)}let z=r.brn&&j(r.brn)?r.brn:r.ssmNo&&j(r.ssmNo)?r.ssmNo:null;z&&y.push(`
      <cac:PartyIdentification>
        <cbc:ID schemeID="BRN">${l(z)}</cbc:ID>
      </cac:PartyIdentification>
    `),r.sstRegistrationNo&&y.push(`
      <cac:PartyIdentification>
        <cbc:ID schemeID="SST">${l(r.sstRegistrationNo)}</cbc:ID>
      </cac:PartyIdentification>
    `),r.ttxNumber&&y.push(`
      <cac:PartyIdentification>
        <cbc:ID schemeID="TTX">${l(r.ttxNumber)}</cbc:ID>
      </cac:PartyIdentification>
    `);let A=`
    <cbc:IndustryClassificationCode name="Software development">${l(r.msic||"62010")}</cbc:IndustryClassificationCode>
    ${y.join("\n")}
  `,B=`
    <cac:PartyLegalEntity>
      <cbc:RegistrationName>${l(r.name)}</cbc:RegistrationName>
    </cac:PartyLegalEntity>
  `,C=r.email||r.phone||r.phoneAlt?`
      <cac:Contact>
        ${r.phone?`<cbc:Telephone>${l(r.phone)}</cbc:Telephone>`:""}
        ${r.phoneAlt?`<cbc:Telefax>${l(r.phoneAlt)}</cbc:Telefax>`:""}
        ${r.email?`<cbc:ElectronicMail>${l(r.email)}</cbc:ElectronicMail>`:""}
      </cac:Contact>
    `:"",D=[];i(a.customer.tin)&&D.push(`
      <cac:PartyIdentification>
        <cbc:ID schemeID="TIN">${l(a.customer.tin)}</cbc:ID>
      </cac:PartyIdentification>
    `);let E=(a.customer.idType||"NRIC").toUpperCase(),F=a.customer.idValue||"";F&&("NRIC"===E&&k(F)||"BRN"===E&&j(F)||"PASSPORT"===E&&F.trim().length>0||"ARMY"===E&&F.trim().length>0)&&D.push(`
        <cac:PartyIdentification>
          <cbc:ID schemeID="${l(E)}">${l(F)}</cbc:ID>
        </cac:PartyIdentification>
      `),a.customer.sstNumber&&D.push(`
      <cac:PartyIdentification>
        <cbc:ID schemeID="SST">${l(a.customer.sstNumber)}</cbc:ID>
      </cac:PartyIdentification>
    `);let G=`
    ${D.join("\n")}
  `,H="";a.billingReference&&("02"===n||"03"===n)&&(H=`
  <cac:BillingReference>
    <cac:InvoiceDocumentReference>
      <cbc:ID>${l(a.billingReference.invoiceId)}</cbc:ID>${a.billingReference.invoiceUuid?`
      <cbc:UUID>${l(a.billingReference.invoiceUuid)}</cbc:UUID>`:""}
    </cac:InvoiceDocumentReference>
  </cac:BillingReference>`);let I=`<?xml version="1.0" encoding="UTF-8"?>
<Invoice xmlns="urn:oasis:names:specification:ubl:schema:xsd:Invoice-2"
         xmlns:cac="urn:oasis:names:specification:ubl:schema:xsd:CommonAggregateComponents-2"
         xmlns:cbc="urn:oasis:names:specification:ubl:schema:xsd:CommonBasicComponents-2">
  <cbc:ID>${l(a.invoiceNo)}</cbc:ID>
  <cbc:IssueDate>${l(f)}</cbc:IssueDate>
  <cbc:IssueTime>${l(g)}</cbc:IssueTime>
  <cbc:InvoiceTypeCode listID="UNCL1001" listAgencyID="6" listVersionID="1.0">${l(n)}</cbc:InvoiceTypeCode>
  <cbc:DocumentCurrencyCode>${l(h)}</cbc:DocumentCurrencyCode>
  <cbc:TaxCurrencyCode>${l(h)}</cbc:TaxCurrencyCode>${H}
  <cac:AccountingSupplierParty>
    ${!(c=r.additionalAccountId)||!c.trim()?"":`<cbc:AdditionalAccountID schemeAgencyName="CertEX">${l(c)}</cbc:AdditionalAccountID>`}
    <cac:Party>
      ${A}
      ${q({addressLines:[r.addressLine1,r.addressLine2,r.addressLine3].filter(a=>!!a&&a.trim().length>0),city:r.city,state:r.state,postcode:r.postcode,country:r.country,countrySubentityCode:r.countrySubentityCode})}
      ${B}
      ${C}
    </cac:Party>
  </cac:AccountingSupplierParty>
  <cac:AccountingCustomerParty>
    <cac:Party>
      ${G}
      ${q(u)}
      <cac:PartyLegalEntity>
        <cbc:RegistrationName>${l(a.customer.name)}</cbc:RegistrationName>
      </cac:PartyLegalEntity>
      ${v}
    </cac:Party>
  </cac:AccountingCustomerParty>
  ${function(a,b,c,d="01"){return`
    <cac:TaxTotal>
      <cbc:TaxAmount currencyID="${l(c)}">${m(a)}</cbc:TaxAmount>
      <cac:TaxSubtotal>
        <cbc:TaxableAmount currencyID="${l(c)}">${m(b)}</cbc:TaxableAmount>
        <cbc:TaxAmount currencyID="${l(c)}">${m(a)}</cbc:TaxAmount>
        <cac:TaxCategory>
          <cbc:ID>${l(d)}</cbc:ID>
          <cac:TaxScheme>
            <cbc:ID schemeAgencyID="6" schemeID="UN/ECE 5153">OTH</cbc:ID>
          </cac:TaxScheme>
        </cac:TaxCategory>
      </cac:TaxSubtotal>
    </cac:TaxTotal>
  `}(a.taxAmount,a.subtotal,h,w)}
  <cac:LegalMonetaryTotal>
    <cbc:LineExtensionAmount currencyID="${l(h)}">${m(a.subtotal)}</cbc:LineExtensionAmount>
    <cbc:TaxExclusiveAmount currencyID="${l(h)}">${m(a.subtotal)}</cbc:TaxExclusiveAmount>
    <cbc:TaxInclusiveAmount currencyID="${l(h)}">${m(a.totalAmount)}</cbc:TaxInclusiveAmount>
    <cbc:PayableAmount currencyID="${l(h)}">${m(a.totalAmount)}</cbc:PayableAmount>
  </cac:LegalMonetaryTotal>
  ${x}
</Invoice>`,J=Buffer.from(I,"utf-8"),K=e().createHash("sha256").update(J).digest("hex"),L=J.toString("base64");return{documents:[{format:"XML",documentHash:K,codeNumber:a.invoiceNo||"invoice",document:L}]}}async function s(a,b){try{let c=await g(b);if(!c)return{success:!1,error:"Failed to authenticate with LHDN MyInvois API"};let d="production"===process.env.MYINVOIS_ENV?"https://api.myinvois.hasil.gov.my/api/v1.0/documentsubmissions":"https://preprod-api.myinvois.hasil.gov.my/api/v1.0/documentsubmissions",e=await fetch(d,{method:"POST",headers:{Authorization:`Bearer ${c}`,"Content-Type":"application/json"},body:JSON.stringify(a)});if(!e.ok){let a,b=await e.text();try{a=JSON.parse(b)}catch{a={message:e.statusText,raw:b}}return console.error("LHDN submission error:",a),{success:!1,error:a?.message||JSON.stringify(a)||`HTTP ${e.status}: ${e.statusText}`,errorCode:String(e.status),errorDetails:a}}let f=await e.json();if(f.acceptedDocuments&&f.acceptedDocuments.length>0){let a=f.acceptedDocuments[0];return{success:!0,submissionUid:f.submissionUid,documentId:a.uuid,invoiceCodeNumber:a.invoiceCodeNumber,qrCode:f.qrCode,validationLink:f.validationLink}}if(f.rejectedDocuments&&f.rejectedDocuments.length>0){let a=f.rejectedDocuments[0];return{success:!1,error:a.error?.message||"Document rejected by LHDN",errorCode:a.error?.code||"REJECTED",errorDetails:a.error}}return{success:!0,submissionUid:f.submissionUid,documentId:f.documentId,qrCode:f.qrCode,validationLink:f.validationLink}}catch(a){return console.error("Error submitting e-Invoice:",a),{success:!1,error:a.message||"Error submitting e-Invoice to LHDN"}}}async function t(a,b){try{let c=await g(b);if(!c)return{success:!1,error:"Failed to authenticate with LHDN MyInvois API"};let d="production"===process.env.MYINVOIS_ENV?`https://api.myinvois.hasil.gov.my/api/v1.0/documentsubmission/${a}`:`https://preprod-api.myinvois.hasil.gov.my/api/v1.0/documentsubmission/${a}`,e=await fetch(d,{method:"GET",headers:{Authorization:`Bearer ${c}`,"Content-Type":"application/json"}});if(!e.ok)return{success:!1,error:`HTTP ${e.status}: ${e.statusText}`};let f=await e.json();return{success:!0,status:f.status,qrCode:f.qrCode,validationLink:f.validationLink}}catch(a){return console.error("Error getting e-Invoice status:",a),{success:!1,error:a.message||"Error getting e-Invoice status from LHDN"}}}async function u(a,b){try{let c=await g(b);if(!c)return{success:!1,error:"Failed to authenticate with LHDN MyInvois API"};let d="production"===process.env.MYINVOIS_ENV?`https://api.myinvois.hasil.gov.my/api/v1.0/documents/${a}/details`:`https://preprod-api.myinvois.hasil.gov.my/api/v1.0/documents/${a}/details`,e=await fetch(d,{method:"GET",headers:{Authorization:`Bearer ${c}`,"Content-Type":"application/json"}});if(!e.ok){let a=await e.text();return{success:!1,error:`HTTP ${e.status}: ${e.statusText} - ${a}`}}let f=await e.json();console.log("\uD83D\uDD0D LHDN API Response:",JSON.stringify(f,null,2));let h="production"===process.env.MYINVOIS_ENV?"https://myinvois.hasil.gov.my":"https://preprod.myinvois.hasil.gov.my",i=f.uuid||a,j=f.longId,k="";return j?k=`${h}/${i}/share/${j}`:(k=`${h}/${i}`,console.warn("⚠️ longId not found in LHDN API response, using fallback URL")),{success:!0,document:{uuid:i,submissionUid:f.submissionUid,longId:j,documentType:f.typeName||f.documentType,documentNumber:f.internalId||f.documentNumber||f.invoiceNumber,issueDate:f.dateTimeIssued||f.issueDate,supplierTin:f.issuerTin||f.supplierTin||f.sellerTin,supplierName:f.issuerName||f.supplierName||f.sellerName,buyerTin:f.receiverId||f.buyerTin,buyerName:f.receiverName||f.buyerName,totalAmount:f.totalPayableAmount||f.totalAmount||f.grandTotal,status:f.status,qrCode:f.qrCode,validationLink:k}}}catch(a){return console.error("Error getting document details:",a),{success:!1,error:a.message||"Error getting document details from LHDN"}}}async function v(a,b,c){try{let d=await g(c);if(!d)return{success:!1,error:"Failed to authenticate with LHDN MyInvois API"};let e="production"===process.env.MYINVOIS_ENV?`https://api.myinvois.hasil.gov.my/api/v1.0/documents/state/${a}/state`:`https://preprod-api.myinvois.hasil.gov.my/api/v1.0/documents/state/${a}/state`,f=await fetch(e,{method:"PUT",headers:{Authorization:`Bearer ${d}`,"Content-Type":"application/json"},body:JSON.stringify({status:"cancelled",reason:b})});if(!f.ok){let a=`HTTP ${f.status}: ${f.statusText}`;try{let b=await f.json();console.error("LHDN Cancel Error Response:",JSON.stringify(b,null,2)),a=b.error?"string"==typeof b.error?b.error:JSON.stringify(b.error):b.message?b.message:b.errors&&Array.isArray(b.errors)?b.errors.map(a=>a.message||a).join(", "):JSON.stringify(b)}catch(a){console.error("Failed to parse LHDN error response:",a)}return{success:!1,error:a}}return{success:!0}}catch(a){return console.error("Error cancelling e-Invoice:",a),{success:!1,error:a.message||"Error cancelling e-Invoice"}}}},88251:(a,b,c)=>{c.d(b,{A:()=>g,P:()=>f});var d=c(3498);let e=c.n(d)().createPool({host:process.env.DB_HOST||"localhost",user:process.env.DB_USER||"root",password:process.env.DB_PASSWORD||"root",database:process.env.DB_NAME||"ansar",waitForConnections:!0,connectionLimit:10,queueLimit:0});async function f(a,b){let[c]=b&&b.length>0?await e.query(a,b):await e.query(a);return c}let g=e}};