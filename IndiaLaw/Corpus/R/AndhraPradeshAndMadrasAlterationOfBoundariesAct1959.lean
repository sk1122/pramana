import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AndhraPradeshAndMadrasAlterationOfBoundariesAct1959
import IndiaLaw.Corpus.A.AndhraStateAct1953
import IndiaLaw.Corpus.A.StatesReorganisationAct1956

namespace IndiaLaw.Corpus.R.AndhraPradeshAndMadrasAlterationOfBoundariesAct1959
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AndhraPradeshAndMadrasAlterationOfBoundariesAct1959.index, IndiaLaw.Corpus.A.AndhraStateAct1953.index, IndiaLaw.Corpus.A.StatesReorganisationAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"andhra-pradesh-and-madras-alteration-of-boundaries-act-1959", "6", "(a)"⟩, ⟨"states-reorganisation-act-1956", "3", "(1)"⟩, "sub-section (1) of section 3 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"andhra-pradesh-and-madras-alteration-of-boundaries-act-1959", "6", "(a)(i)"⟩, ⟨"states-reorganisation-act-1956", "5", ""⟩, "clause (b) of sub-section (1) of section 5"⟩,
  ⟨⟨"andhra-pradesh-and-madras-alteration-of-boundaries-act-1959", "6", "(a)(i)"⟩, ⟨"states-reorganisation-act-1956", "6", ""⟩, "section 6"⟩,
  ⟨⟨"andhra-pradesh-and-madras-alteration-of-boundaries-act-1959", "6", "(a)(i)"⟩, ⟨"states-reorganisation-act-1956", "7", ""⟩, "clause (d) of sub-section (1) of section 7 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"andhra-pradesh-and-madras-alteration-of-boundaries-act-1959", "32", "(1)(a)"⟩, ⟨"andhra-pradesh-and-madras-alteration-of-boundaries-act-1959", "32", "(b)"⟩, "clause (a) or clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.AndhraPradeshAndMadrasAlterationOfBoundariesAct1959
