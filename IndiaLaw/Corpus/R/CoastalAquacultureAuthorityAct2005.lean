import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CoastalAquacultureAuthorityAct2005

namespace IndiaLaw.Corpus.R.CoastalAquacultureAuthorityAct2005
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CoastalAquacultureAuthorityAct2005.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"coastal-aquaculture-authority-act-2005", "24", "(2)(f)"⟩, ⟨"coastal-aquaculture-authority-act-2005", "12", "(c)"⟩, "clause (c) of section 12"⟩,
  ⟨⟨"coastal-aquaculture-authority-act-2005", "25", "(2)(e)"⟩, ⟨"coastal-aquaculture-authority-act-2005", "13", "(3)(c)"⟩, "clause (c) of sub-section (3) of section 13"⟩,
  ⟨⟨"coastal-aquaculture-authority-act-2005", "28", "(2)(ii)"⟩, ⟨"coastal-aquaculture-authority-act-2005", "28", "(d)"⟩, "clause (d)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CoastalAquacultureAuthorityAct2005
