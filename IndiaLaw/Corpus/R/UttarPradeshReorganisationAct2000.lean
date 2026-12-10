import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.MotorVehiclesAct1988
import IndiaLaw.Corpus.A.PublicDebtAct1944
import IndiaLaw.Corpus.A.StatesReorganisationAct1956
import IndiaLaw.Corpus.A.UttarPradeshReorganisationAct2000

namespace IndiaLaw.Corpus.R.UttarPradeshReorganisationAct2000
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.MotorVehiclesAct1988.index, IndiaLaw.Corpus.A.PublicDebtAct1944.index, IndiaLaw.Corpus.A.StatesReorganisationAct1956.index, IndiaLaw.Corpus.A.UttarPradeshReorganisationAct2000.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"uttar-pradesh-reorganisation-act-2000", "22", "(2)"⟩, ⟨"uttar-pradesh-reorganisation-act-2000", "22", "(1)(c)"⟩, "clauses (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"uttar-pradesh-reorganisation-act-2000", "55", "(1)(a)"⟩, ⟨"uttar-pradesh-reorganisation-act-2000", "55", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"uttar-pradesh-reorganisation-act-2000", "85", ""⟩, ⟨"states-reorganisation-act-1956", "15", ""⟩, "section 15 of the States Reorganisation Act, 1956"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.UttarPradeshReorganisationAct2000
