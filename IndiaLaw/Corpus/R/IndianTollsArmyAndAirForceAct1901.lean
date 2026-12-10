import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AirForceAct1950
import IndiaLaw.Corpus.A.ArmyAct1950
import IndiaLaw.Corpus.A.IndianTollsArmyAndAirForceAct1901

namespace IndiaLaw.Corpus.R.IndianTollsArmyAndAirForceAct1901
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AirForceAct1950.index, IndiaLaw.Corpus.A.ArmyAct1950.index, IndiaLaw.Corpus.A.IndianTollsArmyAndAirForceAct1901.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-tolls-army-and-air-force-act-1901", "3", "(a)(i)"⟩, ⟨"indian-tolls-army-and-air-force-act-1901", "3", "(d)"⟩, "clauses (d), (e)"⟩,
  ⟨⟨"indian-tolls-army-and-air-force-act-1901", "3", "(a)(i)"⟩, ⟨"indian-tolls-army-and-air-force-act-1901", "3", "(e)"⟩, "clauses (d), (e)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndianTollsArmyAndAirForceAct1901
