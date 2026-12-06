Profile: TasmcCondition
Parent: ILHDPCondition
Id: tasmc-condition
Title: "TASMC Condition Profile"
Description: "Sourasky (TASMC) local profile for conditions and diagnoses, derived from ILHDPCondition."
* insert ConformanceMetadata

// --- meta.profile local slot ---
* meta.profile ^slicing.discriminator.type = #value
* meta.profile ^slicing.discriminator.path = "$this"
* meta.profile ^slicing.rules = #open
* meta.profile contains tasmc-condition 0..1
* meta.profile[tasmc-condition] = "http://fhir.tasmc.org.il/StructureDefinition/tasmc-condition"

// --- identifier slicing ---
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.ordered = false
* identifier contains
    diagnosis 1..1 and
    row 1..1

* identifier[diagnosis].system 1..1
* identifier[diagnosis].system = "http://fhir.tasmc.org.il/identifier/diagnosis-id-cml" (exactly)
* identifier[diagnosis].value 1..1
* identifier[diagnosis].type.coding.system 1..1
* identifier[diagnosis].type.coding.system = "http://fhir.health.gov.il/cs/il-core-identifier-type" (exactly)
* identifier[diagnosis].type.coding.code 1..1
* identifier[diagnosis].type.coding.code = #strong-id (exactly)
* identifier[diagnosis].type.coding.display 1..1
* identifier[diagnosis].type.coding.display = "Strong Identifier" (exactly)

* identifier[row].system 1..1
* identifier[row].system = "http://fhir.tasmc.org.il/identifier/diagnosis-row-id-cml" (exactly)

// --- clinicalStatus ---
* clinicalStatus.coding.code 1..1

// // --- category slicing: death marker ---
// * category contains death 0..1
// * category[death] = $sct#16100001
// * category[death].coding 1..*
// * category[death].coding.display 1..1
// * category[death].coding.display = "Death diagnosis (contextual qualifier) (qualifier value)"

// --- code.coding slicing ---
* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "system"
* code.coding ^slicing.rules = #open
* code.coding ^slicing.ordered = false
* code.coding contains
    sct 0..1 and
    icd9 0..1 and
    icd10 0..1

* code.coding[sct].system 1..1
* code.coding[sct].system = $sct (exactly)
* code.coding[sct].code 1..1

* code.coding[icd9].system 1..1
* code.coding[icd9].system = "http://fhir.tasmc.org.il/codeSystem/icd9" (exactly)
* code.coding[icd9].code 1..1
* code.coding[icd9].display 1..1

* code.coding[icd10].system 1..1
* code.coding[icd10].system = "http://fhir.tasmc.org.il/codeSystem/icd10" (exactly)
* code.coding[icd10].code 1..1
* code.coding[icd10].display 1..1
