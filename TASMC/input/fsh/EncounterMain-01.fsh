Instance: tasmc-enc-main-01
InstanceOf: TasmcEncounterHospitalization
Usage: #example
Title: "TASMC Encounter Main 01"
Description: "Sourasky top-level hospitalization encounter — patient arrived by ambulance, payer Clalit, oncology service"

* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">אשפוז סוראסקי - הגיע באמבולנס, גורם משלם כללית</div>"

* meta.security[HDP].system = "http://fhir.health.gov.il/cs/il-hdp-information-buckets"
* meta.security[HDP].code = #encounterInformation
* meta.security[HDP].display = "ביקורים"

* extension[modeOfArrival].url = "http://hl7.org/fhir/StructureDefinition/encounter-modeOfArrival"
* extension[modeOfArrival].valueCoding.system = "http://fhir.health.gov.il/cs/patient-mode-of-arrival-moh"
* extension[modeOfArrival].valueCoding.code = #10
* extension[modeOfArrival].valueCoding.display = "אמבולנס רגיל"

* extension[paying-entity].url = "http://fhir.health.gov.il/StructureDefinition/ext-encounter-paying-entity"
* extension[paying-entity].valueCodeableConcept.coding.system = "http://fhir.tasmc.org.il/cs/paying-entity"
* extension[paying-entity].valueCodeableConcept.coding.code = #10
* extension[paying-entity].valueCodeableConcept.coding.display = "כללית"

* identifier.system = "http://fhir.tasmc.org.il/identifier/namer-admission-no"
* identifier.value = "ADM-2026-001234"
* identifier.type.coding.system = "http://fhir.health.gov.il/cs/il-core-identifier-type"
* identifier.type.coding.code = #strong-id
* identifier.type.coding.display = "Strong Identifier"

* status = #finished

* class.system = "http://terminology.hl7.org/CodeSystem/v3-ActCode"
* class.code = #IMP
* class.display = "inpatient encounter"

* type[hospitalization].coding.system = "http://fhir.health.gov.il/cs/il-core-encounter-type"
* type[hospitalization].coding.code = #hospitalization-hdp

* serviceType.coding.system = "http://snomed.info/sct"
* serviceType.coding.code = #224891009
* serviceType.coding.display = "Healthcare services (qualifier value)"

* subject.identifier.system = "http://fhir.tasmc.org.il/identifier/cml-pat-num"
* subject.identifier.value = "57074908"

* period.start = "2026-04-11T00:12:00+03:00"
* period.end = "2026-04-14T01:00:00+03:00"

* reasonCode[moh-reason-code].coding.system = "http://fhir.health.gov.il/cs/patient-visit-reason-moh"
* reasonCode[moh-reason-code].coding.code = #4
* reasonCode[moh-reason-code].coding.display = "פינוי מד\"א"

* reasonCode[tasmc].coding.system = "http://fhir.tasmc.org.il/cs/patient-visit-reason"
* reasonCode[tasmc].coding.code = #4
* reasonCode[tasmc].coding.display = "פינוי מד\"א"

* serviceProvider.reference = "Organization/HOSP.01201"
