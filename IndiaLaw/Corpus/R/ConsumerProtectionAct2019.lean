import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ConsumerProtectionAct2019
import IndiaLaw.Corpus.A.FoodSafetyAndStandardsAct2006
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.ConsumerProtectionAct2019
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ConsumerProtectionAct2019.index, IndiaLaw.Corpus.A.FoodSafetyAndStandardsAct2006.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"consumer-protection-act-2019", "22", "(3)"⟩, ⟨"consumer-protection-act-2019", "22", "(1)(c)"⟩, "clause (c) of that sub-section"⟩,
  ⟨⟨"consumer-protection-act-2019", "90", "(2)"⟩, ⟨"consumer-protection-act-2019", "90", "(1)(d)"⟩, "clauses (c) and (d) of sub-section (1)"⟩,
  ⟨⟨"consumer-protection-act-2019", "101", "(2)(d)"⟩, ⟨"consumer-protection-act-2019", "3", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 3"⟩,
  ⟨⟨"consumer-protection-act-2019", "101", "(2)(t)"⟩, ⟨"consumer-protection-act-2019", "38", "(9)(f)"⟩, "clause (f) of sub-section (9) of section 38"⟩,
  ⟨⟨"consumer-protection-act-2019", "101", "(2)(z)"⟩, ⟨"consumer-protection-act-2019", "54", "(b)"⟩, "clause (b) of section 54"⟩,
  ⟨⟨"consumer-protection-act-2019", "102", "(2)(e)"⟩, ⟨"consumer-protection-act-2019", "8", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 8"⟩,
  ⟨⟨"consumer-protection-act-2019", "102", "(2)(g)"⟩, ⟨"consumer-protection-act-2019", "28", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 28"⟩,
  ⟨⟨"consumer-protection-act-2019", "103", "(2)(g)"⟩, ⟨"consumer-protection-act-2019", "77", "(c)"⟩, "clause (c) of section 77"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ConsumerProtectionAct2019
