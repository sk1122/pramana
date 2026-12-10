import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ProvidentFundsAct1925

namespace IndiaLaw.Corpus.R.ProvidentFundsAct1925
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ProvidentFundsAct1925.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"provident-funds-act-1925", "2", "(f)(i)"⟩, ⟨"provident-funds-act-1925", "2", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"provident-funds-act-1925", "4", "(1)"⟩, ⟨"provident-funds-act-1925", "4", "(a)"⟩, "clause (a)or clause (b)"⟩,
  ⟨⟨"provident-funds-act-1925", "4", "(1)"⟩, ⟨"provident-funds-act-1925", "4", "(b)"⟩, "clause (a)or clause (b)"⟩,
  ⟨⟨"provident-funds-act-1925", "6A", "(1)(d)"⟩, ⟨"provident-funds-act-1925", "6A", "(7)"⟩, "sub-section (7)"⟩,
  ⟨⟨"provident-funds-act-1925", "6A", "(3)"⟩, ⟨"provident-funds-act-1925", "6A", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"provident-funds-act-1925", "9", ""⟩, ⟨"provident-funds-act-1925", "8", "(2)"⟩, "sub-section (2) of section 8 1"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ProvidentFundsAct1925
