import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.WarehousingCorporationsAct1962

namespace IndiaLaw.Corpus.R.WarehousingCorporationsAct1962
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.WarehousingCorporationsAct1962.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"warehousing-corporations-act-1962", "8", "(i)"⟩, ⟨"warehousing-corporations-act-1962", "7", ""⟩, "clause (ff) of sub-section (1) of section 7"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "14", "(2)"⟩, ⟨"warehousing-corporations-act-1962", "14", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "17", "(a)"⟩, ⟨"warehousing-corporations-act-1962", "16", "(1)"⟩, "sub-section (1) of section 16"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(b)"⟩, ⟨"warehousing-corporations-act-1962", "20", ""⟩, "clause (a) of sub-section (1) of section 20"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(3)"⟩, ⟨"warehousing-corporations-act-1962", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(2)"⟩, ⟨"warehousing-corporations-act-1962", "5", ""⟩, "sub-section (1) of section 5"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(2)"⟩, ⟨"warehousing-corporations-act-1962", "1", ""⟩, "section (1) of section 5"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(8)"⟩, ⟨"warehousing-corporations-act-1962", "5", ""⟩, "sub-section (1) of section 5"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(2)(e)"⟩, ⟨"warehousing-corporations-act-1962", "19", ""⟩, "sub-section (1) of section 19"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(1)"⟩, ⟨"warehousing-corporations-act-1962", "3", ""⟩, "section 3"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(2)(a)"⟩, ⟨"warehousing-corporations-act-1962", "3", ""⟩, "section 3"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(2)(b)"⟩, ⟨"warehousing-corporations-act-1962", "3", ""⟩, "section 3"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(2)(c)"⟩, ⟨"warehousing-corporations-act-1962", "3", ""⟩, "section 3"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(2)(e)"⟩, ⟨"warehousing-corporations-act-1962", "3", ""⟩, "section 3"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(2)(f)"⟩, ⟨"warehousing-corporations-act-1962", "3", ""⟩, "section 3"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 13 := by decide +kernel

end IndiaLaw.Corpus.R.WarehousingCorporationsAct1962
