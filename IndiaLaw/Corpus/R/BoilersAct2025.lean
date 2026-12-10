import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.BoilersAct2025
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.BoilersAct2025
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.BoilersAct2025.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"boilers-act-2025", "13", "(2)"⟩, ⟨"boilers-act-2025", "13", "(1)(f)"⟩, "clause (f) of sub-section (1)"⟩,
  ⟨⟨"boilers-act-2025", "14", "(1)"⟩, ⟨"boilers-act-2025", "13", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 13"⟩,
  ⟨⟨"boilers-act-2025", "14", "(2)(i)"⟩, ⟨"boilers-act-2025", "13", "(1)(b)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (1) of section 13"⟩,
  ⟨⟨"boilers-act-2025", "14", "(2)(i)"⟩, ⟨"boilers-act-2025", "13", "(1)(c)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (1) of section 13"⟩,
  ⟨⟨"boilers-act-2025", "14", "(2)(i)"⟩, ⟨"boilers-act-2025", "13", "(1)(d)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (1) of section 13"⟩,
  ⟨⟨"boilers-act-2025", "14", "(2)(i)"⟩, ⟨"boilers-act-2025", "13", "(1)(e)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (1) of section 13"⟩,
  ⟨⟨"boilers-act-2025", "14", "(2)(i)"⟩, ⟨"boilers-act-2025", "13", "(1)(f)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (1) of section 13"⟩,
  ⟨⟨"boilers-act-2025", "40", "(2)(ze)"⟩, ⟨"boilers-act-2025", "19", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 19"⟩,
  ⟨⟨"boilers-act-2025", "40", "(2)(zf)"⟩, ⟨"boilers-act-2025", "29", "(c)"⟩, "clause (c) of section 29"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.BoilersAct2025
