import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.LifeInsuranceCorporationAct1956
import IndiaLaw.Corpus.A.LifeInsuranceCorporationModificationOfSettlementsAct1976

namespace IndiaLaw.Corpus.R.LifeInsuranceCorporationModificationOfSettlementsAct1976
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.LifeInsuranceCorporationAct1956.index, IndiaLaw.Corpus.A.LifeInsuranceCorporationModificationOfSettlementsAct1976.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"life-insurance-corporation-modification-of-settlements-act-1976", "2", "(c)(i)"⟩, ⟨"life-insurance-corporation-modification-of-settlements-act-1976", "2", "(p)"⟩, "clause (p) of section 2"⟩,
  ⟨⟨"life-insurance-corporation-modification-of-settlements-act-1976", "2", "(c)(i)"⟩, ⟨"life-insurance-corporation-modification-of-settlements-act-1976", "2", "(12)(2)"⟩, "sub-clause (2) of clause 12 thereof"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.LifeInsuranceCorporationModificationOfSettlementsAct1976
