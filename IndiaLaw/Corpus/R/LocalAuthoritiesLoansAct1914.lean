import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.LocalAuthoritiesLoansAct1914

namespace IndiaLaw.Corpus.R.LocalAuthoritiesLoansAct1914
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.LocalAuthoritiesLoansAct1914.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"local-authorities-loans-act-1914", "3", "(1)(i)"⟩, ⟨"local-authorities-loans-act-1914", "3", "(ii)"⟩, "clauses (ii) and (iii), (v)"⟩,
  ⟨⟨"local-authorities-loans-act-1914", "3", "(1)(i)"⟩, ⟨"local-authorities-loans-act-1914", "3", "(iii)"⟩, "clauses (ii) and (iii), (v)"⟩,
  ⟨⟨"local-authorities-loans-act-1914", "3", "(1)(i)"⟩, ⟨"local-authorities-loans-act-1914", "3", "(v)"⟩, "clauses (ii) and (iii), (v)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.LocalAuthoritiesLoansAct1914
