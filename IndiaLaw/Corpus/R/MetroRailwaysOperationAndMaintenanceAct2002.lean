import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.IndianTelegraphAct1885
import IndiaLaw.Corpus.A.MetroRailwaysOperationAndMaintenanceAct2002
import IndiaLaw.Corpus.A.NationalCapitalRegionPlanningBoardAct1985
import IndiaLaw.Corpus.A.RailwaysAct1989

namespace IndiaLaw.Corpus.R.MetroRailwaysOperationAndMaintenanceAct2002
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.IndianTelegraphAct1885.index, IndiaLaw.Corpus.A.MetroRailwaysOperationAndMaintenanceAct2002.index, IndiaLaw.Corpus.A.NationalCapitalRegionPlanningBoardAct1985.index, IndiaLaw.Corpus.A.RailwaysAct1989.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"metro-railways-operation-and-maintenance-act-2002", "47", "(2)(d)"⟩, ⟨"metro-railways-operation-and-maintenance-act-2002", "41", "(1)(e)"⟩, "clause (e) of sub-section (1) of section 41"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MetroRailwaysOperationAndMaintenanceAct2002
