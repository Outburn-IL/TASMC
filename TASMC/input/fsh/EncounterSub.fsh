Profile: TasmcEncounterInpatientCareSegment
Parent: ILHDPEncounterInpatientCareSegment
Id: tasmc-encounter-inpatient-care-segment
Title: "TASMC Encounter Sub Profile"
Description: "Sourasky (TASMC) inpatient care segment encounter profile with local constraints"

* identifier ^slicing.discriminator.type = #pattern
* identifier ^slicing.discriminator.path = "type"
* identifier ^slicing.rules = #open
* identifier contains
    adm 1..1 and
    adm-local 1..1 and
    followup 0..1 and
    release 0..1

* identifier[adm] ^alias = "מזהה ביקור בקבלה - חזק"
* identifier[adm].system 1..1
* identifier[adm].system = "http://fhir.tasmc.org.il/identifier/cml-medical-record" (exactly)
* identifier[adm].type 1..1
* identifier[adm].type.coding 1..1
* identifier[adm].type.coding ^alias = "סוג מזהה - חזק"
* identifier[adm].type.coding.system 1..1
* identifier[adm].type.coding.system = "http://fhir.health.gov.il/cs/il-core-identifier-type" (exactly)
* identifier[adm].type.coding.code 1..1
* identifier[adm].type.coding.code = #strong-id (exactly)
* identifier[adm].type.coding.display 1..1
* identifier[adm].type.coding.display = "Strong Identifier" (exactly)

* identifier[adm-local] ^alias = "מזהה ביקור בקבלה - קבלה"
* identifier[adm-local].system 1..1
* identifier[adm-local].system = "http://fhir.tasmc.org.il/identifier/cml-medical-record" (exactly)
* identifier[adm-local].type 1..1
* identifier[adm-local].type.coding 1..1
* identifier[adm-local].type.coding ^alias = "סוג מזהה - קבלה"
* identifier[adm-local].type.coding.system 1..1
* identifier[adm-local].type.coding.system = "http://fhir.tasmc.org.il/cs/local-identifier-type" (exactly)
* identifier[adm-local].type.coding.code 1..1
* identifier[adm-local].type.coding.code = #adm (exactly)
* identifier[adm-local].type.coding.display 1..1
* identifier[adm-local].type.coding.display = "admission" (exactly)

* identifier[followup] ^alias = "מזהה ביקור באשפוז"
* identifier[followup].system 1..1
* identifier[followup].system = "http://fhir.tasmc.org.il/identifier/cml-medical-record" (exactly)
* identifier[followup].type 1..1
* identifier[followup].type.coding 1..1
* identifier[followup].type.coding ^alias = "סוג מזהה - אשפוז"
* identifier[followup].type.coding.system 1..1
* identifier[followup].type.coding.system = "http://fhir.tasmc.org.il/cs/local-identifier-type" (exactly)
* identifier[followup].type.coding.code 1..1
* identifier[followup].type.coding.code = #followup (exactly)
* identifier[followup].type.coding.display 1..1
* identifier[followup].type.coding.display = "Followup" (exactly)

* identifier[release].system 1..1
* identifier[release].system = "http://fhir.tasmc.org.il/identifier/cml-medical-record" (exactly)
* identifier[release].type 1..1
* identifier[release].type.coding 1..1
* identifier[release].type.coding.system 1..1
* identifier[release].type.coding.system = "http://fhir.tasmc.org.il/cs/local-identifier-type" (exactly)
* identifier[release].type.coding.code 1..1
* identifier[release].type.coding.code = #release (exactly)
* identifier[release].type.coding.display 1..1
* identifier[release].type.coding.display = "Release" (exactly)

* class.system = "http://terminology.hl7.org/CodeSystem/v3-ActCode" (exactly)
// * type[inpatient-care-segment].coding.system = "http://fhir.health.gov.il/cs/il-core-encounter-type" (exactly)
// * type[inpatient-care-segment].coding.code = #inpatient-care-segment-hdp (exactly)
* serviceType.coding.system = "http://snomed.info/sct" (exactly)
* subject.identifier.system 1..1
* subject.identifier.system = "http://fhir.tasmc.org.il/identifier/cml-pat-num" (exactly)
* subject.identifier.value 1..1
* participant[primary-performer].type.coding.system = "http://terminology.hl7.org/CodeSystem/v3-ParticipationType" (exactly)
* participant[primary-performer].type.coding.code = #PPRF (exactly)
* participant[primary-performer].type.coding.display = "primary performer" (exactly)
* location[nursing-unit].physicalType.coding.system = "http://fhir.health.gov.il/cs/il-core-location-physical-type" (exactly)
* location[nursing-unit].physicalType.coding.code = #hospital-nursing-unit (exactly)
* location[nursing-unit].physicalType.coding.display = "Hospital nursing unit" (exactly)
* serviceProvider.identifier.system = "http://fhir.tasmc.org.il/identifier/unit_id" (exactly)
* serviceProvider.identifier.value 0..1
* insert ConformanceMetadata
