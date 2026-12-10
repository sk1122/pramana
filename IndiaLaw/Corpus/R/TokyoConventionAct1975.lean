import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.TokyoConventionAct1975

namespace IndiaLaw.Corpus.R.TokyoConventionAct1975
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.TokyoConventionAct1975.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"tokyo-convention-act-1975", "2", "(1)(e)(i)"⟩, ⟨"tokyo-convention-act-1975", "2", "(B)"⟩, "sub-clause (B)"⟩,
  ⟨⟨"tokyo-convention-act-1975", "5", "(5)(a)(i)"⟩, ⟨"tokyo-convention-act-1975", "5", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"tokyo-convention-act-1975", "5", "(6)(b)"⟩, ⟨"tokyo-convention-act-1975", "5", "(5)(b)"⟩, "clause (b) of sub-section (5)"⟩,
  ⟨⟨"tokyo-convention-act-1975", "9", ""⟩, ⟨"tokyo-convention-act-1975", "2", "(1)(e)(B)"⟩, "sub-clause (B) of clause (e) of sub-section (1) of section 2"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TokyoConventionAct1975
