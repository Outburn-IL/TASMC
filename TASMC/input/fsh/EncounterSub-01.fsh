Instance: tasmc-enc-sub-01
InstanceOf: TasmcEncounterInpatientCareSegment
Usage: #example
Title: "TASMC Encounter Sub 01"
Description: "Sourasky inpatient care segment encounter — cardiology ward stay within hospitalization tasmc-enc-main-01"

* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">קטע אשפוז סוראסקי - שהות במחלקה קרדיולוגית</div>"

* meta.security[HDP].system = "http://fhir.health.gov.il/cs/il-hdp-information-buckets"
* meta.security[HDP].code = #encounterInformation
* meta.security[HDP].display = "ביקורים"

* identifier[adm].system = "http://fhir.tasmc.org.il/identifier/cml-medical-record"
* identifier[adm].value = "MR-ADM-98765"
* identifier[adm].type.coding.system = "http://fhir.health.gov.il/cs/il-core-identifier-type"
* identifier[adm].type.coding.code = #strong-id
* identifier[adm].type.coding.display = "Strong Identifier"

* identifier[adm-local].system = "http://fhir.tasmc.org.il/identifier/cml-medical-record"
* identifier[adm-local].value = "MR-ADM-98765"
* identifier[adm-local].type.coding.system = "http://fhir.tasmc.org.il/cs/local-identifier-type"
* identifier[adm-local].type.coding.code = #adm
* identifier[adm-local].type.coding.display = "admission"

* identifier[followup].system = "http://fhir.tasmc.org.il/identifier/cml-medical-record"
* identifier[followup].value = "MR-FU-98765"
* identifier[followup].type.coding.system = "http://fhir.tasmc.org.il/cs/local-identifier-type"
* identifier[followup].type.coding.code = #followup
* identifier[followup].type.coding.display = "Followup"

* identifier[release].system = "http://fhir.tasmc.org.il/identifier/cml-medical-record"
* identifier[release].value = "MR-REL-98765"
* identifier[release].type.coding.system = "http://fhir.tasmc.org.il/cs/local-identifier-type"
* identifier[release].type.coding.code = #release
* identifier[release].type.coding.display = "Release"

* status = #finished

* class.system = "http://terminology.hl7.org/CodeSystem/v3-ActCode"
* class.code = #IMP
* class.display = "inpatient encounter"

* type[inpatient-care-segment].coding.system = "http://fhir.health.gov.il/cs/il-core-encounter-type"
* type[inpatient-care-segment].coding.code = #inpatient-care-segment-hdp

* serviceType.coding.system = "http://snomed.info/sct"
* serviceType.coding.code = #394579002
* serviceType.coding.display = "Cardiology"

* subject.identifier.system = "http://fhir.tasmc.org.il/identifier/cml-pat-num"
* subject.identifier.value = "57074908"

* period.start = "2026-04-11T02:00:00+03:00"
* period.end = "2026-04-14T00:30:00+03:00"

* reasonCode.coding.system = "http://snomed.info/sct"
* reasonCode.coding.code = #22298006
* reasonCode.coding.display = "Myocardial infarction (disorder)"

* location[nursing-unit].location.reference = "Location/LOC.20"
* location[nursing-unit].status = #completed
* location[nursing-unit].physicalType.coding.system = "http://fhir.health.gov.il/cs/il-core-location-physical-type"
* location[nursing-unit].physicalType.coding.code = #hospital-nursing-unit
* location[nursing-unit].physicalType.coding.display = "Hospital nursing unit"
* location[nursing-unit].period.start = "2026-04-11T02:00:00+03:00"
* location[nursing-unit].period.end = "2026-04-14T00:30:00+03:00"

* serviceProvider.reference = "Organization/UNIT.20"
* serviceProvider.identifier.system = "http://fhir.tasmc.org.il/identifier/unit_id"
* serviceProvider.identifier.value = "20"

* partOf = Reference(Encounter/tasmc-enc-main-01)
