import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.HaryanaAndUttarPradeshAlterationOfBoundariesAct1979
import IndiaLaw.Corpus.A.PunjabReorganisationAct1966

namespace IndiaLaw.Corpus.R.HaryanaAndUttarPradeshAlterationOfBoundariesAct1979
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.HaryanaAndUttarPradeshAlterationOfBoundariesAct1979.index, IndiaLaw.Corpus.A.PunjabReorganisationAct1966.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"haryana-and-uttar-pradesh-alteration-of-boundaries-act-1979", "6", "(a)(i)"⟩, ⟨"haryana-and-uttar-pradesh-alteration-of-boundaries-act-1979", "4", "(1)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"haryana-and-uttar-pradesh-alteration-of-boundaries-act-1979", "6", "(b)(i)"⟩, ⟨"haryana-and-uttar-pradesh-alteration-of-boundaries-act-1979", "4", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 4"⟩,
  ⟨⟨"haryana-and-uttar-pradesh-alteration-of-boundaries-act-1979", "19", "(1)(a)"⟩, ⟨"haryana-and-uttar-pradesh-alteration-of-boundaries-act-1979", "19", "(b)"⟩, "clause (a) or clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.HaryanaAndUttarPradeshAlterationOfBoundariesAct1979
