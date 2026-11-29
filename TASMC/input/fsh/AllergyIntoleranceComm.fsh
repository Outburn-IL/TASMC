Profile: TASMCCommAllergyIntolerance
Parent: ILHDPAllergyIntolerance
Id: comm-allergy-intolerance
Title: "TASMC COMM AllergyIntolerance Profile"
Description: "Sourasky (TASMC) local profile for COMM system allergy intolerances, derived from ILHDPAllergyIntolerance."
* insert ConformanceMetadata

// --- meta.profile local slot ---
* meta.profile ^slicing.discriminator.type = #value
* meta.profile ^slicing.discriminator.path = "$this"
* meta.profile ^slicing.rules = #open
* meta.profile contains tasmc-comm 0..1
* meta.profile[tasmc-comm] = "http://fhir.tasmc.org.il/StructureDefinition/comm-allergy-intolerance"

// --- identifier ---
* identifier 1..*
* identifier.system 1..1
* identifier.system = "http://fhir.tasmc.org.il/Identifier/comm-allergy-intolerance" (exactly)
* identifier.value 1..1

* code.coding.system 1..1
* code.coding.system = $sct (exactly)
* code.coding.code 1..1
* code.coding.code = #420134006 (exactly)
* code.coding.display = "Propensity to adverse reaction (finding)" (exactly)
