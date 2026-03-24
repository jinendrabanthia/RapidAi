# 🌱 RapidAI — Eco-Label Verification & Fraud Detector

## 🚀 Overview

RapidAI is a **two-agent automation system built using UiPath** that detects greenwashing by verifying eco-certifications and cross-checking them with marketing claims.

With the rise of sustainability awareness, many companies make **misleading or false environmental claims**. RapidAI helps identify such fraud and promotes transparency for consumers and businesses.

---

## 🎯 Problem Statement

Greenwashing — the practice of making false or exaggerated environmental claims — is becoming widespread.

Consumers currently lack tools to:

* Verify authenticity of eco-certifications
* Validate whether marketing claims are supported by actual documents

---

## 🧠 Solution Architecture

### 🤖 Agent 1 — Document Auditor

* Processes certification PDFs
* Detects:

  * Missing signatures
  * Expired certificates
  * Missing stamps/seals
  * Structural inconsistencies
* Uses a **standard certificate validation approach**

---

### 🌿 Agent 2 — Green-Claim Analyst

* Reads company marketing content (`claims.txt`)
* Cross-checks claims against verified certificate data
* Flags:

  * Unsupported claims
  * Misleading eco-label usage

---

## 🔄 Workflow Pipeline

1. Input provided:

   * Certification PDFs
   * Marketing claims text

2. **DocumentAuditor.xaml**
   → Validates authenticity of certificates

3. **GreenClaimAnalyst.xaml**
   → Detects greenwashing by comparing claims

4. **Trust Score Generation**
   → Assigns score (1–10) based on consistency

5. **UpdateDashboard.xaml**
   → Updates results in Google Sheets

6. **SendVerificationReport.xaml**
   → Sends automated email report

---

## 📊 Trust Score System

Each company is assigned a **Trust Score (1–10)** based on:

* Certificate authenticity
* Claim validity
* Consistency between documents and claims

---

## 📈 Transparency Dashboard

* Stores results in **Google Sheets**
* Enables a community-driven transparency system
* Helps consumers make informed decisions

---

## 📧 Automated Reporting

* Generates a verification report
* Automatically emails:

  * Business owner
  * Summary of findings
  * Fraud indicators (if detected)

---

## 🛠 Tech Stack

* UiPath (RPA Automation)
* PDF Processing
* Google Sheets Integration
* Email Automation

---

## 📁 Project Structure

```bash
RapidAi/
│
├── Main.xaml
├── RapidAI_VerificationPipeline.xaml
├── DocumentAuditor.xaml
├── GreenClaimAnalyst.xaml
├── SendVerificationReport.xaml
├── UpdateDashboard.xaml
│
├── Data/
│   ├── Certificates/
│   ├── Marketing_Claims/
│   └── claims.txt
│
├── Sample_Input/
├── Sample_Output/
├── Screenshots/
│
├── project.json
├── README.md
└── .gitignore
```

---




## 🧪 Sample Input & Output

* Sample certificates and claims provided in `Sample_Input/`
* Output reports and dashboard snapshots in `Sample_Output/`

---

## 🔥 Key Features

* Dual-agent verification system
* Automated fraud detection
* Trust score generation
* Real-time dashboard updates
* End-to-end workflow automation

---

## 💡 Future Improvements

* AI/ML model for deeper anomaly detection
* OCR support for scanned certificates
* Web-based public dashboard
* Integration with official certification APIs

---

## 👤 Author

**Jinendra Banthia**
GitHub: https://github.com/jinendrabanthia

---

## ⭐ Why This Project Matters

RapidAI promotes **trust, transparency, and sustainability** by:

* Helping consumers avoid fake eco-friendly products
* Encouraging businesses to maintain authentic claims
* Reducing the impact of greenwashing

---
