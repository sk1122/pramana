import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PoliceAct1861
import IndiaLaw.Corpus.A.PublicGamblingAct1867

namespace IndiaLaw.Corpus.R.PublicGamblingAct1867
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PoliceAct1861.index, IndiaLaw.Corpus.A.PublicGamblingAct1867.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"public-gambling-act-1867", "15", ""⟩, ⟨"public-gambling-act-1867", "4", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"public-gambling-act-1867", "16", ""⟩, ⟨"public-gambling-act-1867", "4", ""⟩, "sections 3 and 4"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.PublicGamblingAct1867
