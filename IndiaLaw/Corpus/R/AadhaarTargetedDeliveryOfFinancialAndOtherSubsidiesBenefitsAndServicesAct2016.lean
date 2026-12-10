import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AadhaarTargetedDeliveryOfFinancialAndOtherSubsidiesBenefitsAndServicesAct2016
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997

namespace IndiaLaw.Corpus.R.AadhaarTargetedDeliveryOfFinancialAndOtherSubsidiesBenefitsAndServicesAct2016
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AadhaarTargetedDeliveryOfFinancialAndOtherSubsidiesBenefitsAndServicesAct2016.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "54", "(2)(fb)"⟩, ⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "8", "(3)"⟩, "sub-section (3)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "2", "(c)"⟩, ⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "13", ""⟩, "Sections 11 to 20, 22 and 23, 48 to 59"⟩,
  ⟨⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "15", "(2)"⟩, ⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "15", "(1)(e)"⟩, "clause (b), clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "29", "(3)(a)"⟩, ⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "29", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "30", "(c)"⟩, ⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "43A", "/expl1"⟩, "the Explanation to section 43A"⟩,
  ⟨⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "30", "(c)"⟩, ⟨"information-technology-act-2000", "30", "(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "33", "(2)"⟩, ⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "33", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "38", "(h)"⟩, ⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "43", "/expl1"⟩, "the Explanation to section 43"⟩,
  ⟨⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "38", "(h)"⟩, ⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "65", "/expl1"⟩, "the Explanation to section 65"⟩,
  ⟨⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "53", "(2)(aa)"⟩, ⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "4", "(4)(b)(ii)"⟩, "sub-clause (ii) of clause (b) of sub-section (4) of section 4"⟩,
  ⟨⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "54", "(2)(a)"⟩, ⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "54", "(aa)"⟩, "clause (aa)"⟩,
  ⟨⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "54", "(2)(fa)"⟩, ⟨"aadhaar-targeted-delivery-of-financial-and-other-subsidies-benefits-and-services-act-2016", "8", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 8"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.AadhaarTargetedDeliveryOfFinancialAndOtherSubsidiesBenefitsAndServicesAct2016
