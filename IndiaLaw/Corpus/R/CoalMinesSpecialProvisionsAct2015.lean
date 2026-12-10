import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CoalMinesSpecialProvisionsAct2015
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002

namespace IndiaLaw.Corpus.R.CoalMinesSpecialProvisionsAct2015
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CoalMinesSpecialProvisionsAct2015.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"coal-mines-special-provisions-act-2015", "3", "(1)(t)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "2", "(ze)"⟩, "clause (ze) of section 2 of the Securitisation and Reconstruction of Financial Assets and Enforcement of Security Interest Act, 2002"⟩,
  ⟨⟨"coal-mines-special-provisions-act-2015", "4", "(2)"⟩, ⟨"coal-mines-special-provisions-act-2015", "4", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"coal-mines-special-provisions-act-2015", "31", "(2)(c)"⟩, ⟨"coal-mines-special-provisions-act-2015", "4", "(3)"⟩, "sub-section (3) of section 4"⟩,
  ⟨⟨"coal-mines-special-provisions-act-2015", "31", "(2)(e)"⟩, ⟨"coal-mines-special-provisions-act-2015", "5", "(1)"⟩, "sub-section (1) of section 5"⟩,
  ⟨⟨"coal-mines-special-provisions-act-2015", "31", "(2)(g)"⟩, ⟨"coal-mines-special-provisions-act-2015", "6", "(4)"⟩, "sub-section (4) of section 6"⟩,
  ⟨⟨"coal-mines-special-provisions-act-2015", "31", "(2)(h)"⟩, ⟨"coal-mines-special-provisions-act-2015", "6", "(6)"⟩, "sub-section (6) of section 6"⟩,
  ⟨⟨"coal-mines-special-provisions-act-2015", "31", "(2)(j)"⟩, ⟨"coal-mines-special-provisions-act-2015", "8", "(3)"⟩, "sub-section (3) of section 8"⟩,
  ⟨⟨"coal-mines-special-provisions-act-2015", "31", "(2)(k)"⟩, ⟨"coal-mines-special-provisions-act-2015", "8", "(5)"⟩, "sub-section (5) of section 8"⟩,
  ⟨⟨"coal-mines-special-provisions-act-2015", "31", "(2)(l)"⟩, ⟨"coal-mines-special-provisions-act-2015", "8", "(6)"⟩, "sub-section (6) of section 8"⟩,
  ⟨⟨"coal-mines-special-provisions-act-2015", "31", "(2)(la)"⟩, ⟨"coal-mines-special-provisions-act-2015", "8", "(13)"⟩, "sub-section (13) of section 8"⟩,
  ⟨⟨"coal-mines-special-provisions-act-2015", "31", "(2)(xa)"⟩, ⟨"coal-mines-special-provisions-act-2015", "24A", "(1)"⟩, "sub-section (1) of section 24A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CoalMinesSpecialProvisionsAct2015
