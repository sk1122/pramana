import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AirForceAct1950
import IndiaLaw.Corpus.A.ArmedForcesTribunalAct2007
import IndiaLaw.Corpus.A.ArmyAct1950
import IndiaLaw.Corpus.A.ContemptOfCourtsAct1971
import IndiaLaw.Corpus.A.NavyAct1957

namespace IndiaLaw.Corpus.R.ArmedForcesTribunalAct2007
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AirForceAct1950.index, IndiaLaw.Corpus.A.ArmedForcesTribunalAct2007.index, IndiaLaw.Corpus.A.ArmyAct1950.index, IndiaLaw.Corpus.A.ContemptOfCourtsAct1971.index, IndiaLaw.Corpus.A.NavyAct1957.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"armed-forces-tribunal-act-2007", "22", "(2)"⟩, ⟨"armed-forces-tribunal-act-2007", "21", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"armed-forces-tribunal-act-2007", "30", "(3)(a)"⟩, ⟨"armed-forces-tribunal-act-2007", "19", "(2)(b)"⟩, "clause (a) or clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"armed-forces-tribunal-act-2007", "22", "(2)"⟩, ⟨"armed-forces-tribunal-act-2007", "22", "(1)(a)"⟩, "clause (a) or clause (b) of sub-section (1)"⟩,
  ⟨⟨"armed-forces-tribunal-act-2007", "22", "(2)"⟩, ⟨"armed-forces-tribunal-act-2007", "22", "(1)(b)"⟩, "clause (a) or clause (b) of sub-section (1)"⟩,
  ⟨⟨"armed-forces-tribunal-act-2007", "26", "(1)(a)"⟩, ⟨"armed-forces-tribunal-act-2007", "26", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"armed-forces-tribunal-act-2007", "41", "(2)(g)"⟩, ⟨"armed-forces-tribunal-act-2007", "14", "(4)(i)"⟩, "clause (i) of sub-section (4) of section 14"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ArmedForcesTribunalAct2007
