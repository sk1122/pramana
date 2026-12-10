import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.InterStateCorporationsAct1957
import IndiaLaw.Corpus.A.StatesReorganisationAct1956

namespace IndiaLaw.Corpus.R.InterStateCorporationsAct1957
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.InterStateCorporationsAct1957.index, IndiaLaw.Corpus.A.StatesReorganisationAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"inter-state-corporations-act-1957", "2", ""⟩, ⟨"states-reorganisation-act-1956", "109", ""⟩, "section 109 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"inter-state-corporations-act-1957", "4", "(2)(f)"⟩, ⟨"states-reorganisation-act-1956", "111", ""⟩, "section 111 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"inter-state-corporations-act-1957", "5", ""⟩, ⟨"states-reorganisation-act-1956", "109", ""⟩, "section 109 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"inter-state-corporations-act-1957", "5", ""⟩, ⟨"inter-state-corporations-act-1957", "5", "(5)"⟩, "clause 5"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.InterStateCorporationsAct1957
