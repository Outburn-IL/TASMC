Profile: TasmcEncounterHospitalization
Parent: ILHDPEncounterHospitalization
Id: tasmc-encounter-hospitalization
Title: "TASMC Encounter Main Profile"
Description: "Sourasky (TASMC) top-level hospitalization encounter profile with local constraints"

* extension[modeOfArrival].valueCoding.system = "http://fhir.health.gov.il/cs/patient-mode-of-arrival-moh" (exactly)
* extension[paying-entity].valueCodeableConcept.coding.system = "http://fhir.tasmc.org.il/cs/paying-entity" (exactly)
* identifier.system = "http://fhir.tasmc.org.il/identifier/namer-admission-no" (exactly)
* identifier.type ^alias = "חשוב למזהה החזק"
* identifier.type.coding 1..1
* identifier.type.coding.system = "http://fhir.health.gov.il/cs/il-core-identifier-type" (exactly)
* identifier.type.coding.code = #strong-id (exactly)
* identifier.type.coding.display = "Strong Identifier" (exactly)
* class.system = "http://terminology.hl7.org/CodeSystem/v3-ActCode" (exactly)
* type[hospitalization].coding.system = "http://fhir.health.gov.il/cs/il-core-encounter-type" (exactly)
* type[hospitalization].coding.code = #hospitalization-hdp (exactly)
* serviceType.coding 1..*
* serviceType.coding.system = "http://snomed.info/sct" (exactly)
* serviceType.coding.code = #224891009 (exactly)
* serviceType.coding.display = "Healthcare services (qualifier value)" (exactly)
* subject.identifier.system 1..1
* subject.identifier.system = "http://fhir.tasmc.org.il/identifier/cml-pat-num" (exactly)
* reasonCode[moh-reason-code] ^patternCodeableConcept.coding.system = "http://fhir.health.gov.il/cs/patient-visit-reason-moh"
* reasonCode contains tasmc 0..*
* reasonCode[tasmc] ^patternCodeableConcept.coding.system = "http://fhir.tasmc.org.il/cs/patient-visit-reason"
* reasonCode[tasmc].coding.display 0..1
* serviceProvider.reference = "Organization/HOSP.01201" (exactly)
* insert ConformanceMetadata
