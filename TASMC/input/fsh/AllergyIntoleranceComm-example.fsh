Instance: tasmc-comm-allergy-01
InstanceOf: TASMCCommAllergyIntolerance
Usage: #example
Title: "TASMC COMM AllergyIntolerance - Main Comment"
Description: "TASMC COMM allergy intolerance demonstrating cml-remark-allergy-intolerance profile constraints"

* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">רגישות - הערה ראשית</div>"

// meta — ILHDPAllergyIntolerance: meta 1..1, meta only ILHDPMeta, fixed security
* meta.profile[tasmc-comm] = "http://fhir.tasmc.org.il/StructureDefinition/cml-remark-allergy-intolerance"
* meta.security[HDP].system = "http://fhir.health.gov.il/cs/il-hdp-information-buckets"
* meta.security[HDP].code = #allergiesAndIntolerances
* meta.security[HDP].display = "רגישויות"

// identifier — COMM: system fixed, value 1..1 | HDP invariant: one-strong-identifier
* identifier.system = "http://fhir.tasmc.org.il/identifier/cml-remark-allergy-intolerance"
* identifier.value = "COMM-AI-001"
* identifier.type = http://fhir.health.gov.il/cs/il-core-identifier-type#strong-id "Strong Identifier"

// clinicalStatus + verificationStatus — HDP invariant: statuses-exist
* clinicalStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical#active
* verificationStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-verification#confirmed

// code — COMM: fixed SNOMED system/code/display per profile
* code.coding.system = $sct
* code.coding.code = #420134006
* code.coding.display = "Propensity to adverse reaction (finding)"
* code.text = "רגישות לפניצילין - הערה ראשית"

// category — required by HDP invariant ilhdp-allergy-category-required
* category = #medication

// patient — required by FHIR base AllergyIntolerance
* patient.reference = "Patient/tasmc-patient-example"

// recorder — required per ILHDPAllergyIntolerance (CSV)
* recorder.reference = "Practitioner/TasmcPractitionerExample"

// recordedDate — required per ILHDPAllergyIntolerance (1..1)
* recordedDate = "2025-06-01"
