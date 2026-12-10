import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.CompanySecretariesAct1980
import IndiaLaw.Corpus.A.RealEstateRegulationAndDevelopmentAct2016

namespace IndiaLaw.Corpus.R.RealEstateRegulationAndDevelopmentAct2016
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.CompanySecretariesAct1980.index, IndiaLaw.Corpus.A.RealEstateRegulationAndDevelopmentAct2016.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"real-estate-regulation-and-development-act-2016", "5", "(3)"⟩, ⟨"real-estate-regulation-and-development-act-2016", "4", "(2)(l)(C)"⟩, "sub-clause (C) of clause (l) of sub-section (2) of section 4"⟩,
  ⟨⟨"real-estate-regulation-and-development-act-2016", "7", "(4)(c)"⟩, ⟨"real-estate-regulation-and-development-act-2016", "4", "(2)(l)(D)"⟩, "sub-clause(D) of clause (l) of sub-section (2) of section 4"⟩,
  ⟨⟨"real-estate-regulation-and-development-act-2016", "19", "(3)"⟩, ⟨"real-estate-regulation-and-development-act-2016", "4", "(2)(l)(C)"⟩, "sub-clause (C) of clause (l) of sub-section (2) of section 4"⟩,
  ⟨⟨"real-estate-regulation-and-development-act-2016", "26", "(2)"⟩, ⟨"real-estate-regulation-and-development-act-2016", "26", "(1)(d)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"real-estate-regulation-and-development-act-2016", "26", "(2)"⟩, ⟨"real-estate-regulation-and-development-act-2016", "26", "(1)(e)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"real-estate-regulation-and-development-act-2016", "45", "(i)"⟩, ⟨"real-estate-regulation-and-development-act-2016", "46", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 46"⟩,
  ⟨⟨"real-estate-regulation-and-development-act-2016", "45", "(ii)"⟩, ⟨"real-estate-regulation-and-development-act-2016", "46", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 46"⟩,
  ⟨⟨"real-estate-regulation-and-development-act-2016", "84", "(2)(ab)"⟩, ⟨"real-estate-regulation-and-development-act-2016", "4", "(2)(m)"⟩, "clause (m) of sub-section (2) of section 4"⟩,
  ⟨⟨"real-estate-regulation-and-development-act-2016", "84", "(2)(i)"⟩, ⟨"real-estate-regulation-and-development-act-2016", "18", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 18"⟩,
  ⟨⟨"real-estate-regulation-and-development-act-2016", "84", "(2)(z)"⟩, ⟨"real-estate-regulation-and-development-act-2016", "53", "(4)(g)"⟩, "clause (g) of sub-section (4) of section 53"⟩,
  ⟨⟨"real-estate-regulation-and-development-act-2016", "85", "(2)(c)"⟩, ⟨"real-estate-regulation-and-development-act-2016", "11", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 11"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.RealEstateRegulationAndDevelopmentAct2016
