import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.RecyclingOfShipsAct2019

namespace IndiaLaw.Corpus.R.RecyclingOfShipsAct2019
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.RecyclingOfShipsAct2019.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"recycling-of-ships-act-2019", "42", "(2)(d)"⟩, ⟨"recycling-of-ships-act-2019", "7", "(1)(e)"⟩, "clause (e) of sub-section (1) of section 7"⟩,
  ⟨⟨"recycling-of-ships-act-2019", "43", "(2)(n)"⟩, ⟨"recycling-of-ships-act-2019", "21", "(b)"⟩, "clause (b) of section 21"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.RecyclingOfShipsAct2019
