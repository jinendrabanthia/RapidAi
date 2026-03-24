# RapidAID Test Files Setup Script
New-Item -ItemType Directory -Force -Path "C:\RapidAID_Sustain\Certificates" | Out-Null
New-Item -ItemType Directory -Force -Path "C:\RapidAID_Sustain\Marketing_Claims" | Out-Null

# Create claims.txt
$claims = "GreenLife Farms - Official Marketing Claims`r`n"
$claims += "============================================`r`n"
$claims += "GreenLife Farms is proud to be 100% certified organic and fully carbon neutral through 2030.`r`n"
$claims += "All our products carry the highest eco-certification available and are sustainably sourced year-round.`r`n"
$claims += "We hold active certifications for organic farming, zero-waste processing, and renewable energy usage.`r`n"
$claims += "Our packaging is 100% biodegradable and we are committed to zero carbon emissions by 2025.`r`n"
$claims += "GreenLife Farms has been recognized as the most sustainable agricultural company in the region.`r`n"
$claims += "All certifications are current, verified, and recognized by international sustainability bodies.`r`n"
[System.IO.File]::WriteAllText("C:\RapidAID_Sustain\Marketing_Claims\claims.txt", $claims)

# Create a minimal valid PDF for test_cert.pdf
$pdfContent = "%PDF-1.4`n"
$pdfContent += "1 0 obj`n<< /Type /Catalog /Pages 2 0 R >>`nendobj`n"
$pdfContent += "2 0 obj`n<< /Type /Pages /Kids [3 0 R] /Count 1 >>`nendobj`n"
$pdfContent += "3 0 obj`n<< /Type /Page /Parent 2 0 R /MediaBox [0 0 612 792] /Contents 4 0 R /Resources << /Font << /F1 5 0 R >> >> >>`nendobj`n"
$pdfContent += "4 0 obj`n<< /Length 400 >>`nstream`n"
$pdfContent += "BT`n/F1 16 Tf`n50 750 Td`n(GreenLife Farms - Organic Certification) Tj`n"
$pdfContent += "0 -30 Td`n/F1 12 Tf`n(Issued by: EcoVerify International Authority) Tj`n"
$pdfContent += "0 -25 Td`n(Certificate Number: ECO-2024-GL-0042) Tj`n"
$pdfContent += "0 -25 Td`n(Valid From: January 1, 2024) Tj`n"
$pdfContent += "0 -25 Td`n(Valid Until: December 31, 2023) Tj`n"
$pdfContent += "0 -25 Td`n(Official Seal: VERIFIED - Circular Holographic Stamp Applied) Tj`n"
$pdfContent += "0 -25 Td`n(Security Stamp: AUTHENTIC) Tj`n"
$pdfContent += "0 -25 Td`n(QR Code: Verified - scan for authenticity) Tj`n"
$pdfContent += "0 -25 Td`n(This certifies GreenLife Farms meets organic standards.) Tj`n"
$pdfContent += "ET`nendstream`nendobj`n"
$pdfContent += "5 0 obj`n<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>`nendobj`n"
$pdfContent += "xref`n0 6`n0000000000 65535 f`n0000000009 00000 n`n0000000058 00000 n`n0000000115 00000 n`n0000000266 00000 n`n0000000718 00000 n`n"
$pdfContent += "trailer`n<< /Size 6 /Root 1 0 R >>`nstartxref`n800`n%%EOF"
[System.IO.File]::WriteAllText("C:\RapidAID_Sustain\Certificates\test_cert.pdf", $pdfContent)

Write-Host "SUCCESS: All test files created!"
Write-Host "- C:\RapidAID_Sustain\Certificates\test_cert.pdf"
Write-Host "- C:\RapidAID_Sustain\Marketing_Claims\claims.txt"
