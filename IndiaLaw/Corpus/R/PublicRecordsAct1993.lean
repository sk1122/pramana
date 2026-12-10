import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PublicRecordsAct1993

namespace IndiaLaw.Corpus.R.PublicRecordsAct1993
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PublicRecordsAct1993.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"public-records-act-1993", "3", "(2)"⟩, ⟨"public-records-act-1993", "3", "(iii)"⟩, "sub-clauses (iii) and (iv)"⟩,
  ⟨⟨"public-records-act-1993", "3", "(2)"⟩, ⟨"public-records-act-1993", "3", "(iv)"⟩, "sub-clauses (iii) and (iv)"⟩,
  ⟨⟨"public-records-act-1993", "13", "(3)"⟩, ⟨"public-records-act-1993", "13", "(2)(d)"⟩, "clause (d) of sub-section (2)"⟩,
  ⟨⟨"public-records-act-1993", "17", "(2)(a)"⟩, ⟨"public-records-act-1993", "3", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 3"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PublicRecordsAct1993
