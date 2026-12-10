import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianTrustsAct1882
import IndiaLaw.Corpus.A.SpecificReliefAct1963

namespace IndiaLaw.Corpus.R.SpecificReliefAct1963
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianTrustsAct1882.index, IndiaLaw.Corpus.A.SpecificReliefAct1963.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"specific-relief-act-1963", "12", "(3)(a)(i)"⟩, ⟨"specific-relief-act-1963", "12", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"specific-relief-act-1963", "16", "(a)"⟩, ⟨"specific-relief-act-1963", "16", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"specific-relief-act-1963", "22", "(2)"⟩, ⟨"specific-relief-act-1963", "22", "(1)(b)"⟩, "clause (a) or clause (b) of sub-section (1)"⟩,
  ⟨⟨"specific-relief-act-1963", "22", "(3)"⟩, ⟨"specific-relief-act-1963", "22", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"specific-relief-act-1963", "26", "(1)(a)"⟩, ⟨"specific-relief-act-1963", "26", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.SpecificReliefAct1963
