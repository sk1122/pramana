import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ArbitrationAndConciliationAct1996
import IndiaLaw.Corpus.A.KhadiAndVillageIndustriesCommissionAct1956
import IndiaLaw.Corpus.A.MicroSmallAndMediumEnterprisesDevelopmentAct2006
import IndiaLaw.Corpus.A.NationalBankForAgricultureAndRuralDevelopmentAct1981
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989

namespace IndiaLaw.Corpus.R.MicroSmallAndMediumEnterprisesDevelopmentAct2006
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ArbitrationAndConciliationAct1996.index, IndiaLaw.Corpus.A.KhadiAndVillageIndustriesCommissionAct1956.index, IndiaLaw.Corpus.A.MicroSmallAndMediumEnterprisesDevelopmentAct2006.index, IndiaLaw.Corpus.A.NationalBankForAgricultureAndRuralDevelopmentAct1981.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"micro-small-and-medium-enterprises-development-act-2006", "4", "(2)"⟩, ⟨"micro-small-and-medium-enterprises-development-act-2006", "4", "(1)(c)"⟩, "clauses (c) to (e) of that sub-section"⟩,
  ⟨⟨"micro-small-and-medium-enterprises-development-act-2006", "4", "(2)"⟩, ⟨"micro-small-and-medium-enterprises-development-act-2006", "4", "(1)(d)"⟩, "clauses (c) to (e) of that sub-section"⟩,
  ⟨⟨"micro-small-and-medium-enterprises-development-act-2006", "4", "(2)"⟩, ⟨"micro-small-and-medium-enterprises-development-act-2006", "4", "(1)(e)"⟩, "clauses (c) to (e) of that sub-section"⟩,
  ⟨⟨"micro-small-and-medium-enterprises-development-act-2006", "29", "(2)(db)"⟩, ⟨"micro-small-and-medium-enterprises-development-act-2006", "18", "(7)"⟩, "sub-section (7) of section 18"⟩,
  ⟨⟨"micro-small-and-medium-enterprises-development-act-2006", "32", "(2)(a)"⟩, ⟨"micro-small-and-medium-enterprises-development-act-2006", "32", "(9)"⟩, "clause 9"⟩,
  ⟨⟨"micro-small-and-medium-enterprises-development-act-2006", "32", "(2)(f)"⟩, ⟨"micro-small-and-medium-enterprises-development-act-2006", "32", "(15)"⟩, "clause 15"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MicroSmallAndMediumEnterprisesDevelopmentAct2006
