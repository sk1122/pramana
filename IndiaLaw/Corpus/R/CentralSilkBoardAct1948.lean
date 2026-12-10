import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralSilkBoardAct1948

namespace IndiaLaw.Corpus.R.CentralSilkBoardAct1948
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralSilkBoardAct1948.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-silk-board-act-1948", "4", "(3)(i)"⟩, ⟨"central-silk-board-act-1948", "4", "(d)"⟩, "clauses (d) to (g)"⟩,
  ⟨⟨"central-silk-board-act-1948", "4", "(3)(i)"⟩, ⟨"central-silk-board-act-1948", "4", "(e)"⟩, "clauses (d) to (g)"⟩,
  ⟨⟨"central-silk-board-act-1948", "13", "(2)(xvb)"⟩, ⟨"central-silk-board-act-1948", "8B", "(2)(x)"⟩, "clause (x) of sub-section (2) of section 8B"⟩,
  ⟨⟨"central-silk-board-act-1948", "13A", "(2)(i)"⟩, ⟨"central-silk-board-act-1948", "8A", "(6)(a)"⟩, "clause (a) of sub-section (6) of section 8A"⟩,
  ⟨⟨"central-silk-board-act-1948", "14B", "(1)"⟩, ⟨"central-silk-board-act-1948", "14", "(1)(c)"⟩, "clauses (a) and (c) of sub-section (1) of section 14"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CentralSilkBoardAct1948
