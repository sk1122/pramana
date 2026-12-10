import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BiharAndUttarPradeshAlterationOfBoundariesAct1968

namespace IndiaLaw.Corpus.R.BiharAndUttarPradeshAlterationOfBoundariesAct1968
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BiharAndUttarPradeshAlterationOfBoundariesAct1968.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"bihar-and-uttar-pradesh-alteration-of-boundaries-act-1968", "5", "(a)(i)"⟩, ⟨"bihar-and-uttar-pradesh-alteration-of-boundaries-act-1968", "3", "(1)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"bihar-and-uttar-pradesh-alteration-of-boundaries-act-1968", "5", "(b)(i)"⟩, ⟨"bihar-and-uttar-pradesh-alteration-of-boundaries-act-1968", "3", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 3"⟩,
  ⟨⟨"bihar-and-uttar-pradesh-alteration-of-boundaries-act-1968", "18", "(1)(a)"⟩, ⟨"bihar-and-uttar-pradesh-alteration-of-boundaries-act-1968", "18", "(b)"⟩, "clause (a) or clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.BiharAndUttarPradeshAlterationOfBoundariesAct1968
