Profile: MedicationAdministration
Parent: il-hdp-medication-administration
Id: medication-administration
Title: "DGMC Medication Administration"
Description: "DGMC profile For Medication Administration From Chameleon"
* insert ConformanceMetadata

// contained - representing cocktail's ingredients
* contained only Medication
* contained.id 1..1
* contained.id = "Cocktail" (exactly)
* contained.identifier 1..1
* contained.identifier.system 1..1
* contained.identifier.system from $vsCmlCocktailDrugCodeUri (required)
* contained.identifier.value 1..1
* contained.code 1..1

* contained.ingredient.itemCodeableConcept.coding ^slicing.discriminator.type = #value
* contained.ingredient.itemCodeableConcept.coding ^slicing.discriminator.path = "system"
* contained.ingredient.itemCodeableConcept.coding ^slicing.rules = #open
* contained.ingredient.itemCodeableConcept.coding ^slicing.ordered = false
* contained.ingredient.itemCodeableConcept.coding contains internal 0..* and atc 0..1 and external 0..1 and snomed 0..1

* contained.ingredient.itemCodeableConcept.coding[internal].system 0..1
* contained.ingredient.itemCodeableConcept.coding[internal].system from $vsCmlInternalDrugCodeUri (required)
* contained.ingredient.itemCodeableConcept.coding[internal].code 0..1
* contained.ingredient.itemCodeableConcept.coding[internal].display 0..1
* contained.ingredient.itemCodeableConcept.coding[internal].userSelected 0..1
* contained.ingredient.itemCodeableConcept.coding[internal].userSelected = true

* contained.ingredient.itemCodeableConcept.coding[atc].system 0..1
* contained.ingredient.itemCodeableConcept.coding[atc].system = "http://www.whocc.no/atc" (exactly)
* contained.ingredient.itemCodeableConcept.coding[atc].code 0..1
* contained.ingredient.itemCodeableConcept.coding[atc].userSelected 0..1
* contained.ingredient.itemCodeableConcept.coding[atc].userSelected = false

* contained.ingredient.itemCodeableConcept.coding[external].system 1..1
* contained.ingredient.itemCodeableConcept.coding[external].system from $vsCmlExternalDrugCodeUri (required)
* contained.ingredient.itemCodeableConcept.coding[external].code 1..1
* contained.ingredient.itemCodeableConcept.coding[external].userSelected 0..1
* contained.ingredient.itemCodeableConcept.coding[external].userSelected = false

* contained.ingredient.itemCodeableConcept.coding[snomed].system 1..1
* contained.ingredient.itemCodeableConcept.coding[snomed].system = $sct (exactly)
* contained.ingredient.itemCodeableConcept.coding[snomed].code 1..1
* contained.ingredient.itemCodeableConcept.coding[snomed].display 0..1

// extensions
* extension[recorded].url 1..1
* extension[recorded].valueDateTime 1..1

* identifier.system 1..1
* identifier.system from $vsCmlMedExecutionUri (required)

* statusReason ^slicing.discriminator.type = #exists
* statusReason ^slicing.discriminator.path = "coding"
* statusReason ^slicing.rules = #open
* statusReason contains code 0..* and text 0..*
* statusReason[code].coding 1..*
* statusReason[code].coding.system 0..1
* statusReason[code].coding.system from $vsCmlNotAdministeredReasonUri (required)
* statusReason[code].coding.code 0..1
* statusReason[code].coding.display 0..1
* statusReason[text].coding 0..0
* statusReason[text].text 0..1

* medicationCodeableConcept.coding ^slicing.discriminator.type = #value
* medicationCodeableConcept.coding ^slicing.discriminator.path = "system"
* medicationCodeableConcept.coding ^slicing.rules = #open
* medicationCodeableConcept.coding ^slicing.ordered = false
* medicationCodeableConcept.coding contains internal 1..1 and atc 0..1 and external 0..1

* medicationCodeableConcept.coding[internal].system 1..1
* medicationCodeableConcept.coding[internal].system from $vsCmlInternalDrugCodeUri (required)
* medicationCodeableConcept.coding[internal].code 1..1
* medicationCodeableConcept.coding[internal].display 1..1
* medicationCodeableConcept.coding[internal].userSelected 1..1
* medicationCodeableConcept.coding[internal].userSelected = true

* medicationCodeableConcept.coding[atc].system 0..1
* medicationCodeableConcept.coding[atc].system = "http://www.whocc.no/atc" (exactly)
* medicationCodeableConcept.coding[atc].code 0..1
* medicationCodeableConcept.coding[atc].userSelected 0..1
* medicationCodeableConcept.coding[atc].userSelected = false

* medicationCodeableConcept.coding[external].system 1..1
* medicationCodeableConcept.coding[external].system from $vsCmlExternalDrugCodeUri (required)
* medicationCodeableConcept.coding[external].code 1..1
* medicationCodeableConcept.coding[external].userSelected 0..1
* medicationCodeableConcept.coding[external].userSelected = false

* performer.function.coding.system = "http://terminology.hl7.org/CodeSystem/med-admin-perform-function" (exactly)
* performer.function.coding.code = #performer (exactly)
* performer.function.coding.display = "Performer" (exactly)

* dosage.route.coding ^slicing.discriminator.type = #value
* dosage.route.coding ^slicing.discriminator.path = "system"
* dosage.route.coding ^slicing.rules = #open
* dosage.route.coding ^slicing.ordered = false
* dosage.route.coding contains internal 0..* and snomed 0..*

* dosage.route.coding[internal].system 0..1
* dosage.route.coding[internal].system from $vsCmlMedRouteUri (required)
* dosage.route.coding[internal].code 0..1
* dosage.route.coding[internal].display 0..1

* dosage.route.coding[snomed].system 0..1
* dosage.route.coding[snomed].system = $sct (exactly)
* dosage.route.coding[snomed].code 0..1
* dosage.route.coding[snomed].display 0..1
