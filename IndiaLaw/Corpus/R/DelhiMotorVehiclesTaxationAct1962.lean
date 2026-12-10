import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelhiMotorVehiclesTaxationAct1962
import IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957

namespace IndiaLaw.Corpus.R.DelhiMotorVehiclesTaxationAct1962
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelhiMotorVehiclesTaxationAct1962.index, IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"delhi-motor-vehicles-taxation-act-1962", "10", "(1)(a)"⟩, ⟨"delhi-motor-vehicles-taxation-act-1962", "4", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 4"⟩,
  ⟨⟨"delhi-motor-vehicles-taxation-act-1962", "10", "(2)(a)"⟩, ⟨"delhi-motor-vehicles-taxation-act-1962", "4", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 4"⟩,
  ⟨⟨"delhi-motor-vehicles-taxation-act-1962", "18", "(a)"⟩, ⟨"delhi-motor-vehicles-taxation-act-1962", "17", "(b)"⟩, "clause (b) of that section"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.DelhiMotorVehiclesTaxationAct1962
