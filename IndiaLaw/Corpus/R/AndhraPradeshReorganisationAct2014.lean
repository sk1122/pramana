import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AndhraPradeshReorganisationAct2014
import IndiaLaw.Corpus.A.MotorVehiclesAct1988
import IndiaLaw.Corpus.A.PublicDebtAct1944
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951
import IndiaLaw.Corpus.A.StatesReorganisationAct1956

namespace IndiaLaw.Corpus.R.AndhraPradeshReorganisationAct2014
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AndhraPradeshReorganisationAct2014.index, IndiaLaw.Corpus.A.MotorVehiclesAct1988.index, IndiaLaw.Corpus.A.PublicDebtAct1944.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951.index, IndiaLaw.Corpus.A.StatesReorganisationAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "26", "(2)"⟩, ⟨"andhra-pradesh-reorganisation-act-2014", "26", "(1)(c)"⟩, "clauses (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "99", ""⟩, ⟨"states-reorganisation-act-1956", "15", ""⟩, "section 15 of the States Reorganisation Act,1956"⟩,
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "161", "(2)(i)"⟩, ⟨"andhra-pradesh-reorganisation-act-2014", "93", ""⟩, "section 93"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.AndhraPradeshReorganisationAct2014
