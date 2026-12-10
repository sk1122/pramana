import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndiaInternationalArbitrationCentreAct2019

namespace IndiaLaw.Corpus.R.IndiaInternationalArbitrationCentreAct2019
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndiaInternationalArbitrationCentreAct2019.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"india-international-arbitration-centre-act-2019", "18", "(2)"⟩, ⟨"india-international-arbitration-centre-act-2019", "18", "(1)(d)"⟩, "clauses (d) and (e) of that sub-section"⟩,
  ⟨⟨"india-international-arbitration-centre-act-2019", "18", "(2)"⟩, ⟨"india-international-arbitration-centre-act-2019", "18", "(1)(e)"⟩, "clauses (d) and (e) of that sub-section"⟩,
  ⟨⟨"india-international-arbitration-centre-act-2019", "30", "(2)(d)"⟩, ⟨"india-international-arbitration-centre-act-2019", "23", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 23"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndiaInternationalArbitrationCentreAct2019
