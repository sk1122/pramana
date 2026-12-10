import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PetroleumAct1934

namespace IndiaLaw.Corpus.R.PetroleumAct1934
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PetroleumAct1934.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"petroleum-act-1934", "9", "(1)(a)"⟩, ⟨"petroleum-act-1934", "9", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"petroleum-act-1934", "9", "(1)(a)"⟩, ⟨"petroleum-act-1934", "9", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"petroleum-act-1934", "9", "(1)(a)"⟩, ⟨"petroleum-act-1934", "8", "(2)"⟩, "sub-section (2) of section 8"⟩,
  ⟨⟨"petroleum-act-1934", "24", "(1)"⟩, ⟨"petroleum-act-1934", "23", "(1)(b)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (1) of section 23"⟩,
  ⟨⟨"petroleum-act-1934", "24", "(1)"⟩, ⟨"petroleum-act-1934", "23", "(1)(c)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (1) of section 23"⟩,
  ⟨⟨"petroleum-act-1934", "28", "(1)"⟩, ⟨"petroleum-act-1934", "28", "(2)"⟩, "sub-section (2)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PetroleumAct1934
