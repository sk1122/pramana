import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AdvocatesAct1961
import IndiaLaw.Corpus.A.MetroRailwaysConstructionOfWorksAct1978
import IndiaLaw.Corpus.A.NationalCapitalRegionPlanningBoardAct1985
import IndiaLaw.Corpus.A.RequisitioningAndAcquisitionOfImmovablePropertyAct1952

namespace IndiaLaw.Corpus.R.MetroRailwaysConstructionOfWorksAct1978
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AdvocatesAct1961.index, IndiaLaw.Corpus.A.MetroRailwaysConstructionOfWorksAct1978.index, IndiaLaw.Corpus.A.NationalCapitalRegionPlanningBoardAct1985.index, IndiaLaw.Corpus.A.RequisitioningAndAcquisitionOfImmovablePropertyAct1952.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"metro-railways-construction-of-works-act-1978", "9", "(2)"⟩, ⟨"advocates-act-1961", "2", ""⟩, "clause (i) of sub-section (1) of section 2 of the Advocates Act, 1961"⟩,
  ⟨⟨"metro-railways-construction-of-works-act-1978", "23", "(3)(a)(i)"⟩, ⟨"metro-railways-construction-of-works-act-1978", "23", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.MetroRailwaysConstructionOfWorksAct1978
