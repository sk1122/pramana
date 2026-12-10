import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelimitationAct2002
import IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963

namespace IndiaLaw.Corpus.R.DelimitationAct2002
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelimitationAct2002.index, IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"delimitation-act-2002", "3", "(b)"⟩, ⟨"delimitation-act-2002", "3", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"delimitation-act-2002", "7", "(3)"⟩, ⟨"delimitation-act-2002", "7", "(1)(c)"⟩, "clauses (a) to (c) of sub-section (1)"⟩,
  ⟨⟨"delimitation-act-2002", "8", ""⟩, ⟨"government-of-union-territories-act-1963", "3", ""⟩, "sections 3 and 39 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"delimitation-act-2002", "8", ""⟩, ⟨"government-of-union-territories-act-1963", "39", ""⟩, "sections 3 and 39 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"delimitation-act-2002", "8", "(a)"⟩, ⟨"delimitation-act-2002", "8", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.DelimitationAct2002
