Instance: composition-prostate-mpmri-example
//InstanceOf: $CompositionEuImagingUrl
InstanceOf: ImagingCompositionLt
Usage: #example
Title: "Composition: Prostate mpMRI (example)"
Description: "Base imaging composition for prostate mpMRI report."
* status = #final
* subject = Reference(patient-male-example)
* date = "2025-09-22T10:30:00Z"
* author[+] = Reference(practitioner-role-radiologist-example)
* title = "Multiparametric prostate MRI report"
* identifier.system = "https://hl7.lt/fhir/prostate/composition-id"
* identifier.value = "mpmri-report-2025-0001"
* custodian = Reference(organization-lt-example)
* extension[diagnosticreport-reference].url = $CompositionDiagnosticReportReferenceUrl
* extension[diagnosticreport-reference].valueReference = Reference(diagnosticreport-prostate-mpmri-example)
* event[+].detail[+].concept = http://dicom.nema.org/resources/ontology/DCM#MR "Magnetic Resonance"
* event[=].detail[=].reference = Reference(imagingstudy-prostate-mpmri-example)
* event[+].detail[+].concept = $sct#113011001 "Palpation (procedure)"
* event[=].detail[=].reference = Reference(procedure-prostate-mri-example)
* section[imagingstudy].title = "Imaging Study"
* section[imagingstudy].code = $loinc#18726-0
* section[imagingstudy].entry[+] = Reference(imagingstudy-prostate-mpmri-example)
* section[imagingstudy].text.status = #generated
* section[imagingstudy].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>Multiparametric prostate MRI performed.</p></div>"
* section[order].title = "Order"
* section[order].code = $loinc#55115-0 "Requested imaging studies information Document"
* section[order].text.status = #generated
* section[order].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>Order information not available.</p></div>"
* section[order].emptyReason = $list-empty-reason#notasked "Not Asked"
* section[history].title = "History"
* section[history].code = $loinc#11329-0 "History general Narrative - Reported"
* section[history].text.status = #generated
* section[history].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>Clinical history not documented.</p></div>"
* section[history].emptyReason = $list-empty-reason#notasked "Not Asked"
* section[procedure].title = "Procedure"
* section[procedure].code = $loinc#55111-9 "Current imaging procedure descriptions Document"
* section[procedure].text.status = #generated
* section[procedure].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>Procedure details not specified.</p></div>"
* section[procedure].emptyReason = $list-empty-reason#notasked "Not Asked"
* section[comparison].title = "Comparison"
* section[comparison].code = $loinc#18834-2 "Radiology Comparison study (narrative)"
* section[comparison].text.status = #generated
* section[comparison].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>No prior imaging available for comparison.</p></div>"
* section[comparison].emptyReason = $list-empty-reason#notasked "Not Asked"
* section[findings].title = "Findings"
* section[findings].code = $loinc#59776-5 "Findings"
* section[findings].text.status = #generated
* section[findings].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>PI-RADS 3 lesion noted.</p></div>"
* section[impression].title = "Impression"
* section[impression].code = $loinc#19005-8 "Radiology Imaging study [Impression] (narrative)"
* section[impression].text.status = #generated
* section[impression].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>Findings consistent with prostate cancer screening.</p></div>"
* section[recommendation].title = "Recommendation"
* section[recommendation].code = $loinc#18783-1 "Radiology Study recommendation (narrative)"
* section[recommendation].text.status = #generated
* section[recommendation].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>Clinical recommendations pending.</p></div>"
* section[recommendation].emptyReason = $list-empty-reason#notasked "Not Asked"
