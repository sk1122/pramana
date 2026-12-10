import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963
import IndiaLaw.Corpus.A.StateOfArunachalPradeshAct1986

namespace IndiaLaw.Corpus.R.StateOfArunachalPradeshAct1986
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963.index, IndiaLaw.Corpus.A.StateOfArunachalPradeshAct1986.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "11", "(2)"⟩, ⟨"government-of-union-territories-act-1963", "5", ""⟩, "section 5 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"state-of-arunachal-pradesh-act-1986", "31", "(1)"⟩, ⟨"government-of-union-territories-act-1963", "49", ""⟩, "section 49 of the Government of Union Territories Act, 1963"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.StateOfArunachalPradeshAct1986
