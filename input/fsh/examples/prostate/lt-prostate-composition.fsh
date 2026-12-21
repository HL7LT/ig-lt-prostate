Instance: composition-prostate-mpmri-report-adp-example
InstanceOf: ImagingCompositionLt
Usage: #example
Title: "Composition: Prostate - mpMRI Report (ADP) Example"
Description: "ImComposition example summarizing prostate mpMRI findings for ADP diagnostic process."
* identifier.system = "https://hl7.lt/fhir/prostate/composition-id"
* identifier.value = "PROSTATE-ADP-MPMRI-2024-0001"
* status = #final
* date = "2024-05-27T10:30:00+02:00"
* title = "Prostate Cancer Prevention Program – mpMRI Report"
* subject = Reference(patient-male-example)
* author[+] = Reference(PractitionerRole/practitioner-role-radiologist-example)
* custodian = Reference(organization-lt-example)
* extension[diagnosticreport-reference].valueReference = Reference(diagnosticReport-prostate-mpmri-report-example)
* event[+].detail[+].concept = http://dicom.nema.org/resources/ontology/DCM#MR "Magnetic Resonance"
* event[=].detail[=].reference = Reference(imagingstudy-prostate-mpmri-example)
* event[+].detail[+].concept = $sct#103693007 "Diagnostic procedure (procedure)"
* event[=].detail[=].reference = Reference(procedure-prostate-mpmri-example)

// -----------------
// Sections

// Imaging Study
* section[imagingstudy].title = "Imaging Study"
* section[imagingstudy].code = $loinc#18726-0
* section[imagingstudy].text.status = #generated
* section[imagingstudy].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Multiparametric prostate MRI performed.</div>"
* section[imagingstudy].entry[imagingstudy][+] = Reference(imagingstudy-prostate-mpmri-example)
// Order
* section[order].title = "Order"
* section[order].code = $loinc#55115-0 "Requested imaging studies information Document"
* section[order].text.status = #generated
* section[order].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>mpMRI of prostate ordered as part of ADP diagnostic pathway.</div>"
// History
* section[history].title = "Clinical History"
* section[history].code = $loinc#11329-0 "History general Narrative - Reported"
* section[history].text.status = #generated
* section[history].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Elevated PSA. Patient under active surveillance for low-grade prostate cancer.</div>"
* section[history].entry[+] = Reference(observation-prostate-psa-example)
// Procedure
* section[procedure].title = "Procedure"
* section[procedure].code = $loinc#55111-9 "Current imaging procedure descriptions Document"
* section[procedure].text.status = #generated
* section[procedure].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Multiparametric prostate MRI with intravenous gadolinium contrast.</div>"
* section[procedure].entry[procedure][+] = Reference(procedure-prostate-mpmri-example)
// Comparison
* section[comparison].title = "Comparison"
* section[comparison].code = $loinc#18834-2 "Radiology Comparison study (narrative)"
* section[comparison].text.status = #generated
* section[comparison].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Compared with prior prostate MRI.</div>"
* section[comparison].entry[comparedstudy][+] = Reference(imagingstudy-prostate-mpmri-example)
// Findings
* section[findings].title = "Findings"
* section[findings].code = $loinc#59776-5 "Findings"
* section[findings].text.status = #generated
* section[findings].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Anterior transition zone lesion with PI-RADS 5. No seminal vesicle, neurovascular bundle, or nodal invasion. Possible anterior capsular contact. Diffuse enhancement in right peripheral zone without focal lesion.</div>"
// Lesion + imaging findings
* section[findings].entry[finding][+] = Reference(imfinding-prostate-lesion1-example)
// Impression
* section[impression].title = "Impression"
* section[impression].code = $loinc#19005-8 "Radiology Imaging study [Impression] (narrative)"
* section[impression].text.status = #generated
* section[impression].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>PI-RADS 5 lesion in anterior transition zone (~32 mm). PRECISE 3: stable disease. Imaging features consistent with high-suspicion lesion without definite extracapsular extension.</div>"
* section[impression].entry[finding][+] = Reference(imfinding-prostate-lesion1-example)
// Recommendation
* section[recommendation].title = "Recommendation"
* section[recommendation].code = $loinc#18783-1 "Radiology Study recommendation (narrative)"
* section[recommendation].text.status = #generated
* section[recommendation].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Continue active surveillance with mpMRI and PSA follow-up. Consider targeted biopsy if progression suspected.</div>"
// Later, when CarePlan exists:
// * section[recommendation].entry[careplan][+] = Reference(careplan-prostate-active-surveillance-example)
