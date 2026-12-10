import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.LifeInsuranceCorporationAct1956
import IndiaLaw.Corpus.A.RoadTransportCorporationsAct1950
import IndiaLaw.Corpus.A.StateFinancialCorporationsAct1951
import IndiaLaw.Corpus.A.StatesReorganisationAct1956

namespace IndiaLaw.Corpus.R.RoadTransportCorporationsAct1950
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.LifeInsuranceCorporationAct1956.index, IndiaLaw.Corpus.A.RoadTransportCorporationsAct1950.index, IndiaLaw.Corpus.A.StateFinancialCorporationsAct1951.index, IndiaLaw.Corpus.A.StatesReorganisationAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"road-transport-corporations-act-1950", "6", "(1)(a)"⟩, ⟨"road-transport-corporations-act-1950", "6", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"road-transport-corporations-act-1950", "6", "(3)"⟩, ⟨"road-transport-corporations-act-1950", "6", "(1)(e)"⟩, "clause (e) of sub-section (1)"⟩,
  ⟨⟨"road-transport-corporations-act-1950", "47A", "(3)(f)"⟩, ⟨"states-reorganisation-act-1956", "111", ""⟩, "section 111 of the States Reorganisation Act, 1956"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.RoadTransportCorporationsAct1950
