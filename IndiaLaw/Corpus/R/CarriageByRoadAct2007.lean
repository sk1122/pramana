import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CarriageByRoadAct2007
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.MotorVehiclesAct1988

namespace IndiaLaw.Corpus.R.CarriageByRoadAct2007
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CarriageByRoadAct2007.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.MotorVehiclesAct1988.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"carriage-by-road-act-2007", "20", "(2)(b)"⟩, ⟨"carriage-by-road-act-2007", "4", "(4)(d)"⟩, "clause (d) of sub-section (4) of section 4"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CarriageByRoadAct2007
