import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AgriculturalProduceGradingAndMarkingAct1937

namespace IndiaLaw.Corpus.R.AgriculturalProduceGradingAndMarkingAct1937
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AgriculturalProduceGradingAndMarkingAct1937.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"agricultural-produce-grading-and-marking-act-1937", "4", "(1)"⟩, ⟨"agricultural-produce-grading-and-marking-act-1937", "3A", ""⟩, "sub-section (1) of Section 3A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.AgriculturalProduceGradingAndMarkingAct1937
